-- OtMadness Uncapped Virtual Levels & Flattened Post-Cap BigNum XP System (Pure Lua RevScriptSys)
-- Works on stock prebuilt Canary v3.6.1 (no C++ rebuild required) + Otclient2026 ExtendedOpcode 106.
--
-- Solves all 4 stock engine level/XP ceilings:
--   1. Client 16-bit level wrap at 65,535 (pins engine level safely at engineLevelCap = 50,000)
--   2. MySQL signed BIGINT experience cap at level 821,010 (persists virtual level/XP in player KV)
--   3. C++ uint64_t getExpForLevel overflow at level 1,034,407 (uses Lua double BigNum up to 1e306)
--   4. O(N) level-up loop lag on huge kills (O(1) closed-form math advances millions of levels instantly)
--
-- Stores per-level progress (currentXp / xpForNextLevel) instead of cumulative lifetime XP so
-- floating-point precision never degrades at massive levels, and wraps Player.getLevel so all
-- quests, promotions, spells, and weapons automatically see the true uncapped level.

OtMadness = OtMadness or {}
OtMadness.Levels = OtMadness.Levels or {}

local LVL = OtMadness.Levels
local BN = OtMadness.BigNum

local function readConfigRaw(key)
	local f = io.open("config.lua", "r")
	if not f then
		return nil
	end
	local content = f:read("*a")
	f:close()
	if not content then
		return nil
	end
	for line in content:gmatch("[^\r\n]+") do
		local stripped = line:gsub("%-%-.*$", "")
		local raw = stripped:match("^%s*" .. key .. "%s*=%s*(.-)%s*$")
		if raw and raw ~= "" then
			return raw:gsub('^["\']', ''):gsub('["\']$', '')
		end
	end
	return nil
end

local function readConfigBigNum(key, fallback, minVal)
	local raw = readConfigRaw(key)
	if not raw then
		return fallback
	end
	local val = BN.parse(raw)
	if val and val >= (minVal or 0) then
		return val
	end
	return fallback
end

local function readConfigMode(key, fallback)
	local raw = readConfigRaw(key)
	if not raw then
		return fallback
	end
	local lo = raw:lower()
	if lo == "linear" or lo == "flat" or lo == "cubic" then
		return lo
	end
	return fallback
end

local function tibiaExpForLevel(level)
	if level <= 1 then
		return 0
	end
	return ((((level - 6) * level + 17) * level - 12) / 6) * 100
end

local ENGINE_CAP = math.max(100, math.min(60000, math.floor(readConfigBigNum("engineLevelCap", 50000, 100))))
local MAX_LEVEL = math.max(ENGINE_CAP, math.min(1e15, math.floor(readConfigBigNum("maxPlayerLevel", 5000000, ENGINE_CAP))))

LVL.Config = {
	OPCODE = 106,
	KV_SCOPE = "otm_virtual_level",
	ENGINE_LEVEL_CAP = ENGINE_CAP,
	EXP_AT_ENGINE_CAP = tibiaExpForLevel(ENGINE_CAP),
	MAX_VIRTUAL_LEVEL = MAX_LEVEL, -- Hard max player level (default 5,000,000; configurable via maxPlayerLevel)
	CURVE_MODE = readConfigMode("postCapExpMode", "cubic"), -- "cubic" (OG Tibia L^3) | "linear" | "flat"
	POST_CAP_BASE_EXP = readConfigBigNum("postCapBaseExp", 125000000000, 1000), -- 125B (used by "linear"/"flat")
	POST_CAP_EXP_SLOPE = readConfigBigNum("postCapExpSlope", 2500000, 0),       -- +2.5M XP/lvl (used by "linear")
	SYNC_THROTTLE_MS = 150,
	POPUP_THROTTLE_MS = 250,
}

-- Optional per-monster BigNum XP overrides (lowercase monster name -> number or BigNum string, e.g. "50aa")
LVL.MonsterVirtualExp = LVL.MonsterVirtualExp or {}

-- Runtime caches (cleaned on logout)
local levelCache = {}       -- [guid] = { active, level, curXp }
local xpRateTrack = {}      -- [guid] = { startMs, gained }
local lastLvlPayload = {}   -- [pid] = last JSON string sent
local lastLvlSyncMs = {}    -- [pid] = systemTime()
local pendingLvlSync = {}   -- [pid] = true
local lastXpPopupMs = {}    -- [pid] = systemTime()
local internalEngineSync = {} -- [guid] = true while synchronizing C++ engine XP

local MAX_SAFE_INT64_STEP = 4000000000000000000 -- 4e18 (safely under int64_t max 9.22e18)

local function nowMs()
	if systemTime then
		return systemTime()
	end
	return math.floor(os.clock() * 1000)
end

local function jsonEscape(str)
	return tostring(str or ""):gsub("\\", "\\\\"):gsub('"', '\\"'):gsub("\n", "\\n"):gsub("\r", "")
end

local function formatCommas(n)
	local s = string.format("%.0f", math.floor(n + 0.5))
	local k
	while true do
		s, k = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then
			break
		end
	end
	return s
end

function LVL.formatLevel(level)
	level = tonumber(level) or 1
	if level < 1000000000 then
		return formatCommas(level)
	end
	return BN.format(level, 3)
end

-- Wrap Player.getLevel once so all quests, promotions, spells, and weapons see the true uncapped level
if not Player.getEngineLevel then
	Player.getEngineLevel = Player.getLevel
	function Player.getLevel(self)
		local engineLvl = Player.getEngineLevel(self)
		local guid = self:getGuid()
		local st = levelCache[guid]
		if st and st.active and st.level > engineLvl then
			return st.level
		end
		return engineLvl
	end
end

-- XP required to advance from `level` to `level + 1` once at/above ENGINE_LEVEL_CAP
function LVL.xpForNextLevel(level)
	local cfg = LVL.Config
	if level < cfg.ENGINE_LEVEL_CAP then
		return math.max(1, tibiaExpForLevel(level + 1) - tibiaExpForLevel(level))
	end
	local mode = cfg.CURVE_MODE
	if mode == "flat" then
		return math.max(1, cfg.POST_CAP_BASE_EXP)
	elseif mode == "cubic" then
		return math.max(1, 50 * level * level - 150 * level + 200)
	end
	-- Default "linear": smooth flattened curve starting at POST_CAP_BASE_EXP
	local delta = math.max(0, level - cfg.ENGINE_LEVEL_CAP)
	return math.max(1, cfg.POST_CAP_BASE_EXP + cfg.POST_CAP_EXP_SLOPE * delta)
end

-- Cumulative total XP at the start of `level` (so Skills window shows real BigNum XP, never bare 0)
function LVL.totalExpForLevel(level)
	local cfg = LVL.Config
	if level <= cfg.ENGINE_LEVEL_CAP then
		return tibiaExpForLevel(level)
	end
	local n = level - cfg.ENGINE_LEVEL_CAP
	local mode = cfg.CURVE_MODE
	if mode == "flat" then
		return cfg.EXP_AT_ENGINE_CAP + n * cfg.POST_CAP_BASE_EXP
	elseif mode == "cubic" then
		return tibiaExpForLevel(level)
	end
	return cfg.EXP_AT_ENGINE_CAP + n * cfg.POST_CAP_BASE_EXP + 0.5 * cfg.POST_CAP_EXP_SLOPE * n * (n - 1)
end

local function saveState(player, state)
	local kv = player:kv():scoped(LVL.Config.KV_SCOPE)
	if state.active then
		kv:set("active", 1)
		kv:set("level", string.format("%.0f", state.level))
		kv:set("curxp", tostring(state.curXp))
	else
		kv:remove("active")
		kv:remove("level")
		kv:remove("curxp")
	end
end

local function loadState(player)
	local guid = player:getGuid()
	local state = levelCache[guid]
	if state then
		return state
	end

	local kv = player:kv():scoped(LVL.Config.KV_SCOPE)
	local engineLvl = player:getEngineLevel()
	local activeFlag = kv:get("active")
	local savedLevel = tonumber(kv:get("level"))
	local savedCurXp = tonumber(kv:get("curxp")) or 0

	if activeFlag == 1 and savedLevel and savedLevel >= LVL.Config.ENGINE_LEVEL_CAP then
		local clamped = savedLevel > LVL.Config.MAX_VIRTUAL_LEVEL
		state = {
			active = true,
			level = math.min(LVL.Config.MAX_VIRTUAL_LEVEL, math.max(savedLevel, engineLvl)),
			curXp = clamped and 0 or math.max(0, savedCurXp),
			clampedFromMax = clamped or nil,
		}
		if clamped then
			saveState(player, state)
		end
	elseif engineLvl >= LVL.Config.ENGINE_LEVEL_CAP then
		-- Existing character already at or past ENGINE_LEVEL_CAP: promote seamlessly into virtual tracking
		local curExp = player:getExperience()
		local baseExp = tibiaExpForLevel(engineLvl)
		local remXp = math.max(0, curExp - baseExp)
		state = {
			active = true,
			level = engineLvl,
			curXp = remXp,
		}
		saveState(player, state)
	else
		state = {
			active = false,
			level = engineLvl,
			curXp = 0,
		}
	end

	levelCache[guid] = state
	return state
end

function LVL.getState(player)
	return loadState(player)
end

function LVL.isVirtualActive(player)
	if not player then
		return false
	end
	local state = loadState(player)
	return state.active or player:getEngineLevel() >= LVL.Config.ENGINE_LEVEL_CAP
end

function LVL.isInternalEngineSync(player)
	if not player then
		return false
	end
	return internalEngineSync[player:getGuid()] == true
end

-- Safely adjust C++ engine experience in <= 4e18 chunks so int64_t luaPlayerAdd/RemoveExperience never overflows
local function syncEngineExpSafely(player, targetEngineLevel)
	local targetExp = tibiaExpForLevel(targetEngineLevel)
	local guid = player:getGuid()
	internalEngineSync[guid] = true
	local guard = 0
	while guard < 16 do
		guard = guard + 1
		local curExp = player:getExperience()
		local curEngLvl = player:getEngineLevel()
		if curEngLvl == targetEngineLevel and math.abs(curExp - targetExp) < 100000 then
			break
		end
		if targetExp > curExp then
			local step = math.min(MAX_SAFE_INT64_STEP, math.floor(targetExp - curExp))
			if step <= 0 then
				break
			end
			player:addExperience(step, false)
		elseif curExp > targetExp then
			local step = math.min(MAX_SAFE_INT64_STEP, math.floor(curExp - targetExp))
			if step <= 0 then
				break
			end
			player:removeExperience(step, false)
		else
			break
		end
	end
	internalEngineSync[guid] = nil
end

-- O(1) multi-level advance math for flat, linear, and cubic curves
local function advanceVirtualState(state, deltaXp)
	if deltaXp <= 0 or deltaXp ~= deltaXp or deltaXp == math.huge then
		return 0
	end

	local cfg = LVL.Config
	local maxLvl = cfg.MAX_VIRTUAL_LEVEL
	if state.level >= maxLvl then
		state.level = maxLvl
		state.curXp = 0
		return 0
	end

	local total = state.curXp + deltaXp
	local mode = cfg.CURVE_MODE
	local oldLevel = state.level
	local gained = 0

	if mode == "flat" or (mode == "linear" and cfg.POST_CAP_EXP_SLOPE <= 0) then
		local step = math.max(1, LVL.xpForNextLevel(state.level))
		gained = math.floor(total / step)
		if state.level + gained > maxLvl then
			gained = maxLvl - state.level
			state.level = maxLvl
			state.curXp = 0
		else
			state.level = state.level + gained
			state.curXp = math.max(0, total - gained * step)
		end
	elseif mode == "linear" then
		local a = LVL.xpForNextLevel(state.level)
		local s = cfg.POST_CAP_EXP_SLOPE
		local b = a - 0.5 * s
		local disc = b * b + 2 * s * total
		local k = math.floor((2 * total) / (b + math.sqrt(disc)))
		if k < 0 then
			k = 0
		end
		local function seriesCost(n)
			return n * a + 0.5 * s * n * (n - 1)
		end
		-- Correct for IEEE-754 rounding by at most 1-2 steps
		local guard = 0
		while k > 0 and seriesCost(k) > total and guard < 8 do
			k = k - 1
			guard = guard + 1
		end
		guard = 0
		while seriesCost(k + 1) <= total and (state.level + k) < maxLvl and guard < 8 do
			k = k + 1
			guard = guard + 1
		end
		if state.level + k >= maxLvl then
			gained = maxLvl - state.level
			state.level = maxLvl
			state.curXp = 0
		else
			gained = k
			state.curXp = math.max(0, total - seriesCost(k))
			state.level = state.level + k
		end
	else
		-- "cubic" (OG Tibia L^3): exact algebraic difference E(L+k) - E(L) avoids float cancellation at huge levels
		local L = state.level
		local step1 = 50 * L * L - 150 * L + 200
		if total < step1 then
			gained = 0
			state.curXp = total
		else
			local function cubicCost(k)
				return k * step1 + (50 * L - 50) * k * (k - 1) + (50 / 3) * k * (k - 1) * (k - 2)
			end
			local maxGain = maxLvl - L
			local lo = 1
			local hi = math.min(maxGain, math.max(1, math.floor(((total * 0.06) ^ (1 / 3)) + 16)))
			while hi < maxGain and cubicCost(hi) <= total do
				hi = math.min(maxGain, hi * 2)
			end
			while lo < hi do
				local mid = math.floor((lo + hi + 1) / 2)
				if cubicCost(mid) <= total then
					lo = mid
				else
					hi = mid - 1
				end
			end
			gained = lo
			state.level = L + lo
			if state.level >= maxLvl then
				state.curXp = 0
			else
				state.curXp = math.max(0, total - cubicCost(lo))
			end
		end
	end

	-- Clamp curXp safely below next level cost
	local nextCost = LVL.xpForNextLevel(state.level)
	if state.curXp >= nextCost then
		state.curXp = math.max(0, nextCost - 1)
	end

	return gained
end

local function recordXpForRate(player, deltaXp)
	local guid = player:getGuid()
	local now = nowMs()
	local tr = xpRateTrack[guid]
	if not tr or (now - tr.startMs) > 3600000 then
		tr = { startMs = now, gained = 0 }
		xpRateTrack[guid] = tr
	end
	tr.gained = tr.gained + deltaXp
end

local function getXpPerHour(player)
	local tr = xpRateTrack[player:getGuid()]
	if not tr or tr.gained <= 0 then
		return 0
	end
	local elapsedSec = math.max(1, (nowMs() - tr.startMs) / 1000)
	return (tr.gained / elapsedSec) * 3600
end

local function sendXpPopup(player, deltaXp)
	if not player or player:isRemoved() or not player:isUsingOtClient() or deltaXp <= 0 then
		return
	end
	local pid = player:getId()
	local now = nowMs()
	if (now - (lastXpPopupMs[pid] or 0)) < LVL.Config.POPUP_THROTTLE_MS then
		return
	end
	lastXpPopupMs[pid] = now

	local pos = player:getPosition()
	local txt = "+" .. BN.format(deltaXp) .. " XP"
	local msg = string.format(
		'{"t":"dmg","x":%d,"y":%d,"z":%d,"txt":"%s","col":"#ffffff"}',
		pos.x,
		pos.y,
		pos.z,
		jsonEscape(txt)
	)
	player:sendExtendedOpcode(LVL.Config.OPCODE, msg)
end

-- Sync virtual level & BigNum XP HUD to OTClient (ExtendedOpcode 106, type "lvl")
function LVL.sendState(player, force)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	local pid = player:getId()
	local state = loadState(player)

	local encoded
	if not state.active then
		encoded = '{"t":"lvl","v":0}'
	elseif state.level >= LVL.Config.MAX_VIRTUAL_LEVEL then
		local totalXp = LVL.totalExpForLevel(LVL.Config.MAX_VIRTUAL_LEVEL)
		encoded = string.format(
			'{"t":"lvl","v":1,"lvl":"%s","tot":"%s","xp":"MAX","nxt":"MAX","rem":"0","pct":100,"xph":"0","mode":"%s"}',
			jsonEscape(LVL.formatLevel(LVL.Config.MAX_VIRTUAL_LEVEL)),
			jsonEscape(BN.format(totalXp)),
			jsonEscape(LVL.Config.CURVE_MODE)
		)
	else
		local nextCost = LVL.xpForNextLevel(state.level)
		local totalXp = LVL.totalExpForLevel(state.level) + state.curXp
		local rem = math.max(0, nextCost - state.curXp)
		local pct = math.max(0, math.min(99, math.floor((state.curXp / nextCost) * 100)))
		local xph = getXpPerHour(player)
		encoded = string.format(
			'{"t":"lvl","v":1,"lvl":"%s","tot":"%s","xp":"%s","nxt":"%s","rem":"%s","pct":%d,"xph":"%s","mode":"%s"}',
			jsonEscape(LVL.formatLevel(state.level)),
			jsonEscape(BN.format(totalXp, 3)),
			jsonEscape(BN.format(state.curXp)),
			jsonEscape(BN.format(nextCost)),
			jsonEscape(BN.format(rem)),
			pct,
			jsonEscape(xph > 0 and BN.format(xph) or "0"),
			jsonEscape(LVL.Config.CURVE_MODE)
		)
	end

	if not force and lastLvlPayload[pid] == encoded then
		return
	end
	lastLvlPayload[pid] = encoded
	lastLvlSyncMs[pid] = nowMs()
	pendingLvlSync[pid] = nil
	player:sendExtendedOpcode(LVL.Config.OPCODE, encoded)
end

local function scheduleStateSync(player, immediate)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	local pid = player:getId()
	local now = nowMs()
	local elapsed = now - (lastLvlSyncMs[pid] or 0)

	-- Send immediately on level-ups or whenever the throttle window has elapsed
	if immediate or elapsed >= LVL.Config.SYNC_THROTTLE_MS or elapsed < 0 then
		LVL.sendState(player, immediate == true)
		return
	end

	-- Coalesce rapid sub-150ms XP bursts, with a 1s expiry guard so pendingLvlSync can never stall
	local pendingAt = pendingLvlSync[pid]
	if pendingAt and (now - pendingAt) < 1000 then
		return
	end
	local delay = math.max(100, LVL.Config.SYNC_THROTTLE_MS - elapsed)
	pendingLvlSync[pid] = now
	addEvent(function(id)
		pendingLvlSync[id] = nil
		local p = Player(id)
		if p then
			LVL.sendState(p)
		end
	end, delay, pid)
end

-- Grant BigNum XP directly to a player's virtual pool, scaling HP/Mana via stacked_bars.lua
function LVL.addVirtualExperience(player, deltaXp, sendMessages)
	if not player or not deltaXp or deltaXp <= 0 or deltaXp ~= deltaXp then
		return 0
	end

	local state = loadState(player)
	if not state.active then
		state.active = true
		state.level = math.max(LVL.Config.ENGINE_LEVEL_CAP, player:getEngineLevel())
		state.curXp = 0
	end

	-- Already at hard max level: do not grant additional XP or spam popups
	if state.level >= LVL.Config.MAX_VIRTUAL_LEVEL then
		state.level = LVL.Config.MAX_VIRTUAL_LEVEL
		state.curXp = 0
		return 0
	end

	local oldLevel = state.level
	local gainedLevels = advanceVirtualState(state, deltaXp)
	saveState(player, state)
	recordXpForRate(player, deltaXp)

	if sendMessages ~= false then
		player:sendTextMessage(MESSAGE_EXPERIENCE, string.format("You gained %s experience points.", BN.format(deltaXp)))
		sendXpPopup(player, deltaXp)
	end

	if gainedLevels > 0 then
		local voc = player:getVocation()
		local hpGain = (voc and voc:getHealthGain() or 20) * gainedLevels
		local mpGain = (voc and voc:getManaGain() or 20) * gainedLevels

		local sb = OtMadness and OtMadness.StackedBars
		if sb and sb.addPlayerMaxStats then
			sb.addPlayerMaxStats(player, hpGain, mpGain, true)
		end

		local oldFmt = LVL.formatLevel(oldLevel)
		local newFmt = LVL.formatLevel(state.level)
		local maxSuffix = (state.level >= LVL.Config.MAX_VIRTUAL_LEVEL) and " (MAX LEVEL!)" or ""
		if oldFmt == newFmt then
			player:sendTextMessage(
				MESSAGE_EVENT_ADVANCE,
				string.format("You advanced +%s levels to Level %s%s.", LVL.formatLevel(gainedLevels), newFmt, maxSuffix)
			)
		else
			player:sendTextMessage(
				MESSAGE_EVENT_ADVANCE,
				string.format("You advanced from Level %s to Level %s%s.", oldFmt, newFmt, maxSuffix)
			)
		end
	end

	scheduleStateSync(player, gainedLevels > 0)
	return gainedLevels
end

-- Resolve optional BigNum monster XP override before multipliers are applied
function LVL.getMonsterBaseExp(target, fallbackExp)
	if not target or not target:isMonster() then
		return fallbackExp
	end
	local key = target:getName():lower()
	local override = LVL.MonsterVirtualExp[key]
	if override then
		local parsed = type(override) == "number" and override or BN.parse(override)
		if parsed and parsed > 0 then
			return parsed
		end
	end
	return fallbackExp
end

-- Main hook called at the end of Player:onGainExperience in data/events/scripts/player.lua
-- Returns the integer XP to hand back to Canary's C++ addExperience (0 when handled virtually).
function LVL.handleGainExperience(player, target, finalExp)
	if not player or not finalExp or finalExp <= 0 or finalExp ~= finalExp then
		return 0
	end
	if internalEngineSync[player:getGuid()] then
		return math.floor(finalExp)
	end

	local cfg = LVL.Config
	local engineLvl = player:getEngineLevel()
	local state = loadState(player)

	-- Already in uncapped virtual mode: NEVER pass XP back to C++ addExperience
	if state.active or engineLvl >= cfg.ENGINE_LEVEL_CAP then
		LVL.addVirtualExperience(player, finalExp, true)
		return 0
	end

	local curEngineExp = player:getExperience()
	local capExp = cfg.EXP_AT_ENGINE_CAP

	-- Still strictly below engine cap: let Canary handle leveling natively
	if (curEngineExp + finalExp) < capExp then
		return math.floor(finalExp)
	end

	-- Crossing ENGINE_LEVEL_CAP on this kill:
	-- 1. Hand C++ the exact XP needed to reach ENGINE_LEVEL_CAP cleanly
	-- 2. Roll all overflow XP straight into O(1) virtual leveling
	local toCap = math.max(0, math.floor(capExp - curEngineExp))
	local overflow = (curEngineExp + finalExp) - capExp

	state.active = true
	state.level = cfg.ENGINE_LEVEL_CAP
	state.curXp = 0
	saveState(player, state)

	-- Defer virtual overflow & forced HUD sync so C++ finishes applying the engine cap level-up first
	local pid = player:getId()
	addEvent(function(id, extraXp, showMsg)
		local p = Player(id)
		if not p then
			return
		end
		if extraXp and extraXp > 0 then
			LVL.addVirtualExperience(p, extraXp, showMsg)
		end
		LVL.sendState(p, true)
	end, 100, pid, overflow, toCap == 0)

	return toCap
end

-- Hook called by Player:onLoseExperience in data/events/scripts/player.lua
-- Prevents C++ death loss from downgrading engine level below ENGINE_LEVEL_CAP.
function LVL.handleLoseExperience(player, expLoss)
	if not player or not expLoss or expLoss <= 0 then
		return expLoss
	end
	if internalEngineSync[player:getGuid()] then
		return expLoss
	end
	local state = loadState(player)
	if not state.active then
		return expLoss
	end

	-- Deduct a gentle percentage of current-level progress without dropping below current virtual level
	local lossPct = math.min(0.5, math.max(0, (player:getExperience() > 0) and (expLoss / player:getExperience()) or 0.05))
	local virtualLoss = math.floor(state.curXp * lossPct)
	if virtualLoss > 0 then
		state.curXp = math.max(0, state.curXp - virtualLoss)
		saveState(player, state)
		player:sendTextMessage(MESSAGE_EXPERIENCE, string.format("You lost %s experience points.", BN.format(virtualLoss)))
		scheduleStateSync(player)
	end
	return 0
end

-- Replace "(Level 50000)" in player look descriptions with the true uncapped virtual level
function LVL.formatLookDescription(inspectedThing, descriptionText)
	if not inspectedThing or not inspectedThing:isPlayer() or not descriptionText then
		return descriptionText
	end
	local state = loadState(inspectedThing)
	if not state.active or state.level <= inspectedThing:getEngineLevel() then
		return descriptionText
	end
	local formatted = LVL.formatLevel(state.level)
	return (descriptionText:gsub("%(Level %d+%)", "(Level " .. formatted .. ")", 1))
end

-- Set any player's true level cleanly (supports plain numbers and BigNum strings like "250k", "5M", "1B")
function LVL.setPlayerLevel(player, targetLevel)
	targetLevel = math.max(1, math.min(LVL.Config.MAX_VIRTUAL_LEVEL, math.floor(targetLevel)))
	local cfg = LVL.Config
	local engineTarget = math.min(targetLevel, cfg.ENGINE_LEVEL_CAP)

	-- Sync C++ engine level safely (chunked to prevent int64_t overflow on >821k characters)
	if player:getEngineLevel() ~= engineTarget then
		syncEngineExpSafely(player, engineTarget)
	end

	local state = loadState(player)
	if targetLevel >= cfg.ENGINE_LEVEL_CAP then
		state.active = true
		state.level = targetLevel
		state.curXp = 0
	else
		state.active = false
		state.level = targetLevel
		state.curXp = 0
	end
	saveState(player, state)

	-- Recalculate clean expected Max HP & Mana for targetLevel (avoids removeExperience HP wipe / drift)
	local voc = player:getVocation()
	local hpPerLvl = voc and voc:getHealthGain() or 20
	local mpPerLvl = voc and voc:getManaGain() or 20
	local expectedMaxHp = math.max(150, 150 + hpPerLvl * math.max(0, targetLevel - 8))
	local expectedMaxMp = math.max(55, 55 + mpPerLvl * math.max(0, targetLevel - 8))

	local sb = OtMadness and OtMadness.StackedBars
	if sb and sb.setPlayerMaxHealth and sb.setPlayerMaxMana then
		sb.setPlayerMaxHealth(player, expectedMaxHp)
		sb.setPlayerMaxMana(player, expectedMaxMp)
	end

	LVL.sendState(player, true)
	return state.level
end

-- ============================================================================
-- CreatureEvents: Login & Logout
-- ============================================================================
local lvlLogin = CreatureEvent("OtMadnessVirtualLevelsLogin")
function lvlLogin.onLogin(player)
	local state = loadState(player)
	local pid = player:getId()
	lastLvlPayload[pid] = nil
	lastLvlSyncMs[pid] = nil
	pendingLvlSync[pid] = nil
	lastXpPopupMs[pid] = nil

	-- If an existing character logged in with engine level > ENGINE_LEVEL_CAP (e.g. 853k),
	-- safely pin their C++ engine level back to ENGINE_LEVEL_CAP while keeping their full true level & HP/Mana!
	if state.active and (player:getEngineLevel() > LVL.Config.ENGINE_LEVEL_CAP or state.clampedFromMax) then
		local trueLevel = state.level
		local voc = player:getVocation()
		local hpPerLvl = voc and voc:getHealthGain() or 20
		local mpPerLvl = voc and voc:getManaGain() or 20
		local expectedMaxHp = math.max(150, 150 + hpPerLvl * math.max(0, trueLevel - 8))
		local expectedMaxMp = math.max(55, 55 + mpPerLvl * math.max(0, trueLevel - 8))
		if player:getEngineLevel() > LVL.Config.ENGINE_LEVEL_CAP then
			syncEngineExpSafely(player, LVL.Config.ENGINE_LEVEL_CAP)
		end
		local sb = OtMadness and OtMadness.StackedBars
		if sb and sb.setPlayerMaxHealth and sb.setPlayerMaxMana then
			if state.clampedFromMax then
				sb.setPlayerMaxHealth(player, expectedMaxHp)
				sb.setPlayerMaxMana(player, expectedMaxMp)
			else
				local curHp, curMaxHp = sb.getPlayerHP(player)
				local curMp, curMaxMp = sb.getPlayerMana(player)
				sb.setPlayerMaxHealth(player, math.max(curMaxHp or 0, expectedMaxHp))
				sb.setPlayerMaxMana(player, math.max(curMaxMp or 0, expectedMaxMp))
			end
		end
		state.clampedFromMax = nil
	end

	if state.active then
		addEvent(function(id)
			local p = Player(id)
			if p then
				LVL.sendState(p, true)
			end
		end, 250, pid)
	end
	return true
end
lvlLogin:register()

local lvlLogout = CreatureEvent("OtMadnessVirtualLevelsLogout")
function lvlLogout.onLogout(player)
	local guid = player:getGuid()
	local state = levelCache[guid]
	if state then
		saveState(player, state)
		levelCache[guid] = nil
	end
	xpRateTrack[guid] = nil
	local pid = player:getId()
	lastLvlPayload[pid] = nil
	lastLvlSyncMs[pid] = nil
	pendingLvlSync[pid] = nil
	lastXpPopupMs[pid] = nil
	return true
end
lvlLogout:register()

-- Periodic lightweight sync (dirty-checked: 0 packets sent for idle players, guarantees HUD never drifts)
local lvlSyncEvent = GlobalEvent("OtMadnessVirtualLevelsSync")
function lvlSyncEvent.onThink(interval)
	local players = Game.getPlayers()
	for i = 1, #players do
		local p = players[i]
		local st = levelCache[p:getGuid()]
		if st and st.active then
			LVL.sendState(p)
		end
	end
	return true
end
lvlSyncEvent:interval(1000)
lvlSyncEvent:register()

-- ============================================================================
-- TalkActions: !level / !xp (player) + /setlevel, /addxp, /xpcurve (GOD)
-- ============================================================================
local function formatCurveSummary()
	local mode = LVL.Config.CURVE_MODE
	if mode == "cubic" then
		return "cubic (OG Tibia L^3)"
	elseif mode == "flat" then
		return string.format("flat (base %s/lvl)", BN.format(LVL.Config.POST_CAP_BASE_EXP))
	end
	return string.format("linear (base %s, +%s/lvl)", BN.format(LVL.Config.POST_CAP_BASE_EXP), BN.format(LVL.Config.POST_CAP_EXP_SLOPE))
end

local levelInfoCmd = TalkAction("!level", "!xp", "!exp")
function levelInfoCmd.onSay(player, words, param)
	local state = loadState(player)
	if not state.active then
		local lvl = player:getEngineLevel()
		local curExp = player:getExperience()
		local curFloor = tibiaExpForLevel(lvl)
		local nextCeil = tibiaExpForLevel(lvl + 1)
		local needed = math.max(1, nextCeil - curFloor)
		local prog = math.max(0, curExp - curFloor)
		local pct = math.max(0, math.min(99, math.floor((prog / needed) * 100)))
		player:sendTextMessage(MESSAGE_STATUS, string.format(
			"[Level] %s / %s | XP: %s / %s (%d%%) | BigNum leveling activates at Level %s (%s).",
			LVL.formatLevel(lvl), LVL.formatLevel(LVL.Config.MAX_VIRTUAL_LEVEL),
			BN.format(prog), BN.format(needed), pct,
			LVL.formatLevel(LVL.Config.ENGINE_LEVEL_CAP), formatCurveSummary()
		))
		return true
	end

	if state.level >= LVL.Config.MAX_VIRTUAL_LEVEL then
		player:sendTextMessage(MESSAGE_STATUS, string.format(
			"[Level] %s [MAX LEVEL] | Total XP: %s | Curve: %s",
			LVL.formatLevel(LVL.Config.MAX_VIRTUAL_LEVEL),
			BN.format(LVL.totalExpForLevel(LVL.Config.MAX_VIRTUAL_LEVEL)),
			formatCurveSummary()
		))
		LVL.sendState(player, true)
		return true
	end

	local nextCost = LVL.xpForNextLevel(state.level)
	local pct = math.max(0, math.min(99, math.floor((state.curXp / nextCost) * 100)))
	local xph = getXpPerHour(player)
	player:sendTextMessage(MESSAGE_STATUS, string.format(
		"[Level] %s / %s | Progress: %s / %s (%d%%) | XP/h: %s | Curve: %s",
		LVL.formatLevel(state.level),
		LVL.formatLevel(LVL.Config.MAX_VIRTUAL_LEVEL),
		BN.format(state.curXp),
		BN.format(nextCost),
		pct,
		xph > 0 and BN.format(xph) or "0",
		formatCurveSummary()
	))
	LVL.sendState(player, true)
	return true
end
levelInfoCmd:groupType("normal")
levelInfoCmd:register()

local setLevelCmd = TalkAction("/setlevel")
function setLevelCmd.onSay(player, words, param)
	local parts = param:split(",")
	local valStr = (parts[1] or ""):trim()
	local targetName = parts[2] and parts[2]:trim() or nil
	local target = targetName and Player(targetName) or player
	if not target then
		player:sendCancelMessage("Player not found.")
		return true
	end
	if valStr == "" then
		player:sendTextMessage(MESSAGE_STATUS, string.format(
			"Usage: /setlevel <level>[, playerName]  (e.g. /setlevel 250000, /setlevel 1M, /setlevel 5M; max %s)",
			LVL.formatLevel(LVL.Config.MAX_VIRTUAL_LEVEL)
		))
		return true
	end
	local val = BN.parse(valStr)
	if not val or val < 1 then
		player:sendCancelMessage("Invalid level. Examples: 50000, 250K, 1M, 5M")
		return true
	end
	local finalLvl = LVL.setPlayerLevel(target, val)
	local capNote = (val > LVL.Config.MAX_VIRTUAL_LEVEL) and " (capped at max level)" or ""
	player:sendTextMessage(MESSAGE_STATUS, string.format("Set %s to Level %s%s.", target:getName(), LVL.formatLevel(finalLvl), capNote))
	return true
end
setLevelCmd:separator(" ")
setLevelCmd:groupType("god")
setLevelCmd:register()

local addXpCmd = TalkAction("/addxp")
function addXpCmd.onSay(player, words, param)
	local parts = param:split(",")
	local valStr = (parts[1] or ""):trim()
	local targetName = parts[2] and parts[2]:trim() or nil
	local target = targetName and Player(targetName) or player
	if not target then
		player:sendCancelMessage("Player not found.")
		return true
	end
	if valStr == "" then
		player:sendTextMessage(MESSAGE_STATUS, "Usage: /addxp <amount>[, playerName]  (e.g. /addxp 500T, /addxp 10aa, /addxp 5az)")
		return true
	end
	local val = BN.parse(valStr)
	if not val or val <= 0 then
		player:sendCancelMessage("Invalid XP amount. Examples: 500B, 100T, 50aa, 1az")
		return true
	end
	local remEngine = LVL.handleGainExperience(target, nil, val)
	if remEngine and remEngine > 0 then
		local tGuid = target:getGuid()
		internalEngineSync[tGuid] = true
		target:addExperience(remEngine, true)
		internalEngineSync[tGuid] = nil
	end
	player:sendTextMessage(MESSAGE_STATUS, string.format("Granted %s XP to %s (now Level %s).", BN.format(val), target:getName(), LVL.formatLevel(target:getLevel())))
	return true
end
addXpCmd:separator(" ")
addXpCmd:groupType("god")
addXpCmd:register()

local xpCurveCmd = TalkAction("/xpcurve")
function xpCurveCmd.onSay(player, words, param)
	local raw = param:trim()
	if raw == "" then
		player:sendTextMessage(MESSAGE_STATUS, string.format(
			"[XP Curve] EngineCap: %s | MaxLevel: %s | Curve: %s. Usage: /xpcurve mode <cubic|linear|flat> | max <level> | base <amt> | slope <amt>",
			LVL.formatLevel(LVL.Config.ENGINE_LEVEL_CAP),
			LVL.formatLevel(LVL.Config.MAX_VIRTUAL_LEVEL),
			formatCurveSummary()
		))
		return true
	end

	local key, valStr = raw:match("^(%S+)%s+(.+)$")
	if not key or not valStr then
		player:sendCancelMessage("Usage: /xpcurve mode <cubic|linear|flat> | max <level> | base <amount> | slope <amount>")
		return true
	end
	key = key:lower()
	valStr = valStr:trim()

	if key == "mode" then
		local lo = valStr:lower()
		if lo ~= "linear" and lo ~= "flat" and lo ~= "cubic" then
			player:sendCancelMessage("Invalid mode. Choose: cubic, linear, or flat.")
			return true
		end
		LVL.Config.CURVE_MODE = lo
	elseif key == "max" then
		local val = BN.parse(valStr)
		if not val or val < LVL.Config.ENGINE_LEVEL_CAP or val > 1e15 then
			player:sendCancelMessage(string.format("Invalid max level (min %s). Examples: 1M, 5M, 10M", LVL.formatLevel(LVL.Config.ENGINE_LEVEL_CAP)))
			return true
		end
		LVL.Config.MAX_VIRTUAL_LEVEL = math.floor(val)
	elseif key == "base" then
		local val = BN.parse(valStr)
		if not val or val < 1000 then
			player:sendCancelMessage("Invalid base XP (min 1000). Examples: 100B, 125B, 1T")
			return true
		end
		LVL.Config.POST_CAP_BASE_EXP = val
	elseif key == "slope" then
		local val = BN.parse(valStr)
		if not val or val < 0 then
			player:sendCancelMessage("Invalid slope XP (min 0). Examples: 0, 1M, 2.5M, 10M")
			return true
		end
		LVL.Config.POST_CAP_EXP_SLOPE = val
	else
		player:sendCancelMessage("Unknown option '" .. key .. "'. Use mode, max, base, or slope.")
		return true
	end

	for _, p in ipairs(Game.getPlayers()) do
		LVL.sendState(p, true)
	end
	player:sendTextMessage(MESSAGE_STATUS, string.format(
		"Updated XP curve -> MaxLevel: %s | %s (edit config.lua to persist).",
		LVL.formatLevel(LVL.Config.MAX_VIRTUAL_LEVEL),
		formatCurveSummary()
	))
	return true
end
xpCurveCmd:separator(" ")
xpCurveCmd:groupType("god")
xpCurveCmd:register()
