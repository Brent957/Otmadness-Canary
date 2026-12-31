-- OtMadness Uncapped Virtual HP/Mana & DBZ Stacked Bars System (Pure Lua RevScriptSys)
-- Works on stock prebuilt Canary v3.6.1 (no C++ rebuild required) + Otclient2026 ExtendedOpcode 106.
-- Features:
--   * Virtual Lua-double HP & Mana pools breaking Canary's 32-bit int32_t (2.14B) ceiling up to 1e306 (aa/ab/ac...)
--   * DBZ-style layered colored HP & Mana bars (Red -> Orange -> Yellow -> Green -> Cyan -> Blue -> Purple -> Pink -> Gold -> White)
--   * Boss/Target DBZ stacked bar synced live to attackers via ExtendedOpcode 106
--   * Uncapped BigNum damage delivery & formatted floating damage popups (-12.5aa, +4.2B)
--   * Player command: !bars  |  GOD commands: /sethp, /setmana, /bosshp, /barsize

OtMadness = OtMadness or {}
OtMadness.StackedBars = OtMadness.StackedBars or {}

local SB = OtMadness.StackedBars
local BN = OtMadness.BigNum

local function readConfigBarSize(fallback)
	local f = io.open("config.lua", "r")
	if not f then
		return fallback
	end
	local content = f:read("*a")
	f:close()
	if not content then
		return fallback
	end
	for line in content:gmatch("[^\r\n]+") do
		local stripped = line:gsub("%-%-.*$", "")
		local raw = stripped:match("^%s*stackedBarSize%s*=%s*(.-)%s*$")
		if raw and raw ~= "" then
			raw = raw:gsub('^["\']', ''):gsub('["\']$', '')
			local val = BN.parse(raw)
			if val and val >= 100 then
				return val
			end
		end
	end
	return fallback
end

SB.Config = {
	OPCODE = 106,
	DEFAULT_BAR_SIZE = readConfigBarSize(10000000), -- 10M HP/Mana per DBZ bar layer (configurable via config.lua `stackedBarSize`)
	ENGINE_SAFE_CAP = 1000000000,   -- Keep real engine HP/Mana safely <= 1B (under 2.14B int32_t cap)
	KV_SCOPE = "otm_stacked_bars",
	SYNC_THROTTLE_MS = 150,         -- Coalesce rapid AoE / multi-hit HUD updates to <= ~6.6/sec per player
	POPUP_THROTTLE_MS = 150,        -- Rate-limit BigNum spectator popups per target
}

-- Runtime virtual pools for monsters (keyed by creatureId) and players (keyed by guid)
local monsterPools = {}       -- [cid] = { hp, maxHp, barSize }
local playerPools = {}        -- [guid] = { hp, maxHp, mp, maxMp, barSize, virtualHp, virtualMp }
local lastSelfPayload = {}    -- [pid] = last sent JSON string (dirty-check: 0 packets when idle)
local lastTargetPayload = {}  -- [pid] = last sent JSON string (dirty-check)
local lastCreaturePayloads = {} -- [pid] = { [cid] = lastEntryStr }
local lastSelfSyncMs = {}     -- [pid] = systemTime()
local lastTargetSyncMs = {}   -- [pid] = systemTime()
local lastCreatureSyncMs = {} -- [cid] = systemTime()
local pendingSelfSync = {}    -- [pid] = scheduledAt ms when an addEvent is already queued
local pendingTargetSync = {}  -- [pid] = target creatureId when an addEvent is already queued
local pendingCreatureSync = {} -- [cid] = scheduledAt ms when an addEvent is already queued
local lastPopupMs = {}        -- [targetCid] = systemTime()

local schedulePlayerSync
local scheduleCreatureSpectatorSync

local function nowMs()
	if systemTime then
		return systemTime()
	end
	return math.floor(os.clock() * 1000)
end

local function getBarSize(override)
	return override or SB.Config.DEFAULT_BAR_SIZE
end

-- Sync engine creature HP smoothly to overall virtual ratio (1..ENGINE_SAFE_CAP) so engine HP never
-- violently drops (e.g. 1B -> 40M) on single-bar transitions; OTClient DBZ bars read exact hpPct via opcode 106.
local function syncEngineHealth(creature, vHp, vMaxHp, barSize)
	if not creature or creature:isRemoved() then
		return
	end
	local realMax = creature:getMaxHealth()
	if realMax <= 0 then
		return
	end
	local targetReal
	if vHp <= 0 then
		targetReal = 1 -- caller will pass lethal damage through engine
	else
		local ratio = math.max(0, math.min(1, vHp / math.max(1, vMaxHp)))
		targetReal = math.max(1, math.min(realMax, math.floor(realMax * ratio + 0.5)))
	end
	local diff = targetReal - creature:getHealth()
	if diff ~= 0 then
		creature:addHealth(diff)
	end
end

local function syncEngineMana(player, vMp, vMaxMp, barSize)
	if not player or player:isRemoved() then
		return
	end
	local realMax = player:getMaxMana()
	if realMax <= 0 then
		return
	end
	local ratio = math.max(0, math.min(1, vMp / math.max(1, vMaxMp)))
	local targetReal = math.max(0, math.min(realMax, math.floor(realMax * ratio + 0.5)))
	local diff = targetReal - player:getMana()
	if diff ~= 0 then
		player:addMana(diff)
	end
end

local function savePlayerPool(player, pool)
	local kv = player:kv():scoped(SB.Config.KV_SCOPE)
	if pool.virtualHp then
		kv:set("vhp", 1)
		kv:set("hp", tostring(pool.hp))
		kv:set("maxhp", tostring(pool.maxHp))
	else
		kv:remove("vhp")
		kv:remove("hp")
		kv:remove("maxhp")
	end
	if pool.virtualMp then
		kv:set("vmp", 1)
		kv:set("mp", tostring(pool.mp))
		kv:set("maxmp", tostring(pool.maxMp))
	else
		kv:remove("vmp")
		kv:remove("mp")
		kv:remove("maxmp")
	end
	if pool.barSize and pool.barSize ~= SB.Config.DEFAULT_BAR_SIZE then
		kv:set("barsize", tostring(pool.barSize))
	else
		kv:remove("barsize")
	end
end

local function loadPlayerPool(player)
	local guid = player:getGuid()
	local pool = playerPools[guid]
	if pool then
		return pool
	end
	local kv = player:kv():scoped(SB.Config.KV_SCOPE)
	local vhpFlag = kv:get("vhp")
	local vmpFlag = kv:get("vmp")
	local savedBarSize = tonumber(kv:get("barsize"))

	pool = {
		virtualHp = (vhpFlag == 1),
		hp = tonumber(kv:get("hp")) or player:getHealth(),
		maxHp = tonumber(kv:get("maxhp")) or player:getMaxHealth(),
		virtualMp = (vmpFlag == 1),
		mp = tonumber(kv:get("mp")) or player:getMana(),
		maxMp = tonumber(kv:get("maxmp")) or player:getMaxMana(),
		barSize = savedBarSize or SB.Config.DEFAULT_BAR_SIZE,
	}
	if pool.virtualHp then
		if pool.maxHp < 1 then pool.maxHp = player:getMaxHealth() end
		if pool.hp <= 0 or pool.hp > pool.maxHp then pool.hp = pool.maxHp end
	end
	if pool.virtualMp then
		if pool.maxMp < 1 then pool.maxMp = player:getMaxMana() end
		if pool.mp < 0 or pool.mp > pool.maxMp then pool.mp = pool.maxMp end
	end
	playerPools[guid] = pool
	return pool
end

function SB.getPlayerHP(player)
	local pool = loadPlayerPool(player)
	if pool.virtualHp then
		return pool.hp, pool.maxHp, pool.barSize, true
	end
	return player:getHealth(), player:getMaxHealth(), pool.barSize, false
end

function SB.getPlayerMana(player)
	local pool = loadPlayerPool(player)
	if pool.virtualMp then
		return pool.mp, pool.maxMp, pool.barSize, true
	end
	return player:getMana(), player:getMaxMana(), pool.barSize, false
end

function SB.getMonsterHP(monster)
	if not monster then
		return 0, 1, SB.Config.DEFAULT_BAR_SIZE, false
	end
	local cid = monster:getId()
	local pool = monsterPools[cid]
	if pool then
		return pool.hp, pool.maxHp, pool.barSize, true
	end
	return monster:getHealth(), monster:getMaxHealth(), SB.Config.DEFAULT_BAR_SIZE, false
end

function SB.setPlayerMaxHealth(player, newMaxHp)
	local pool = loadPlayerPool(player)
	if not newMaxHp then
		pool.virtualHp = false
		pool.maxHp = player:getMaxHealth()
		pool.hp = player:getHealth()
		savePlayerPool(player, pool)
		SB.sendPlayerState(player)
		return
	end
	newMaxHp = math.max(1, newMaxHp)
	if newMaxHp <= SB.Config.ENGINE_SAFE_CAP then
		pool.virtualHp = false
		player:setMaxHealth(math.floor(newMaxHp))
		player:addHealth(math.floor(newMaxHp))
		pool.maxHp = player:getMaxHealth()
		pool.hp = player:getHealth()
	else
		pool.virtualHp = true
		pool.maxHp = newMaxHp
		pool.hp = newMaxHp
		if player:getMaxHealth() ~= SB.Config.ENGINE_SAFE_CAP then
			player:setMaxHealth(SB.Config.ENGINE_SAFE_CAP)
		end
		syncEngineHealth(player, pool.hp, pool.maxHp, pool.barSize)
	end
	savePlayerPool(player, pool)
	SB.sendPlayerState(player)
end

function SB.setPlayerMaxMana(player, newMaxMp)
	local pool = loadPlayerPool(player)
	if not newMaxMp then
		pool.virtualMp = false
		pool.maxMp = player:getMaxMana()
		pool.mp = player:getMana()
		savePlayerPool(player, pool)
		SB.sendPlayerState(player)
		return
	end
	newMaxMp = math.max(1, newMaxMp)
	if newMaxMp <= SB.Config.ENGINE_SAFE_CAP then
		pool.virtualMp = false
		player:setMaxMana(math.floor(newMaxMp))
		player:addMana(math.floor(newMaxMp))
		pool.maxMp = player:getMaxMana()
		pool.mp = player:getMana()
	else
		pool.virtualMp = true
		pool.maxMp = newMaxMp
		pool.mp = newMaxMp
		if player:getMaxMana() ~= SB.Config.ENGINE_SAFE_CAP then
			player:setMaxMana(SB.Config.ENGINE_SAFE_CAP)
		end
		syncEngineMana(player, pool.mp, pool.maxMp, pool.barSize)
	end
	savePlayerPool(player, pool)
	SB.sendPlayerState(player)
end

-- Add HP/Mana gains from virtual level-ups, automatically promoting to virtual pools past ENGINE_SAFE_CAP
function SB.addPlayerMaxStats(player, hpGain, mpGain, healToFull)
	if not player or not player:isPlayer() then
		return
	end
	hpGain = math.max(0, tonumber(hpGain) or 0)
	mpGain = math.max(0, tonumber(mpGain) or 0)
	if hpGain <= 0 and mpGain <= 0 then
		return
	end

	local pool = loadPlayerPool(player)
	local dirtyKv = false

	if hpGain > 0 then
		local curMaxHp = pool.virtualHp and pool.maxHp or player:getMaxHealth()
		local newMaxHp = curMaxHp + hpGain
		if pool.virtualHp or newMaxHp >= SB.Config.ENGINE_SAFE_CAP then
			pool.virtualHp = true
			pool.maxHp = newMaxHp
			pool.hp = healToFull and newMaxHp or math.min(newMaxHp, (pool.hp or player:getHealth()) + hpGain)
			if player:getMaxHealth() ~= SB.Config.ENGINE_SAFE_CAP then
				player:setMaxHealth(SB.Config.ENGINE_SAFE_CAP)
			end
			syncEngineHealth(player, pool.hp, pool.maxHp, pool.barSize)
			dirtyKv = true
		else
			local floored = math.floor(newMaxHp)
			player:setMaxHealth(floored)
			if healToFull then
				player:addHealth(floored)
			else
				player:addHealth(math.floor(hpGain))
			end
			pool.maxHp = player:getMaxHealth()
			pool.hp = player:getHealth()
		end
	end

	if mpGain > 0 then
		local curMaxMp = pool.virtualMp and pool.maxMp or player:getMaxMana()
		local newMaxMp = curMaxMp + mpGain
		if pool.virtualMp or newMaxMp >= SB.Config.ENGINE_SAFE_CAP then
			pool.virtualMp = true
			pool.maxMp = newMaxMp
			pool.mp = healToFull and newMaxMp or math.min(newMaxMp, (pool.mp or player:getMana()) + mpGain)
			if player:getMaxMana() ~= SB.Config.ENGINE_SAFE_CAP then
				player:setMaxMana(SB.Config.ENGINE_SAFE_CAP)
			end
			syncEngineMana(player, pool.mp, pool.maxMp, pool.barSize)
			dirtyKv = true
		else
			local floored = math.floor(newMaxMp)
			player:setMaxMana(floored)
			if healToFull then
				player:addMana(floored)
			else
				player:addMana(math.floor(mpGain))
			end
			pool.maxMp = player:getMaxMana()
			pool.mp = player:getMana()
		end
	end

	if dirtyKv then
		savePlayerPool(player, pool)
	end
	schedulePlayerSync(player)
	scheduleCreatureSpectatorSync(player)
end

function SB.setMonsterMaxHealth(monster, newMaxHp, barSize)
	if not monster or not monster:isMonster() then
		return false
	end
	newMaxHp = math.max(1, newMaxHp)
	local cid = monster:getId()
	local bs = barSize or SB.Config.DEFAULT_BAR_SIZE
	if newMaxHp <= SB.Config.ENGINE_SAFE_CAP then
		monsterPools[cid] = nil
		monster:setMaxHealth(math.floor(newMaxHp))
		monster:addHealth(math.floor(newMaxHp))
	else
		monsterPools[cid] = {
			hp = newMaxHp,
			maxHp = newMaxHp,
			barSize = bs,
		}
		if monster:getMaxHealth() ~= SB.Config.ENGINE_SAFE_CAP then
			monster:setMaxHealth(SB.Config.ENGINE_SAFE_CAP)
		end
		syncEngineHealth(monster, newMaxHp, newMaxHp, bs)
	end
	return true
end

local function jsonEscape(str)
	return tostring(str or ""):gsub("\\", "\\\\"):gsub('"', '\\"'):gsub("\n", "\\n"):gsub("\r", "")
end

-- Send compact HUD update to OTClient (ExtendedOpcode 106) with dirty-checking
function SB.sendPlayerState(player, force)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	local pid = player:getId()
	local hp, maxHp, barSize, vHp = SB.getPlayerHP(player)
	local mp, maxMp, _, vMp = SB.getPlayerMana(player)
	local hpBar = BN.computeBarState(hp, maxHp, barSize, BN.HP_BAR_COLORS)
	local mpBar = BN.computeBarState(mp, maxMp, barSize, BN.MANA_BAR_COLORS)

	local encoded = string.format(
		'{"t":"self","hp":"%s","mhp":"%s","hpBars":%.0f,"hpTotal":%.0f,"hpPct":%d,"hpCol":"%s","hpNext":"%s","vhp":%d,"mp":"%s","mmp":"%s","mpBars":%.0f,"mpTotal":%.0f,"mpPct":%d,"mpCol":"%s","mpNext":"%s","vmp":%d,"bs":"%s"}',
		jsonEscape(BN.format(hp)),
		jsonEscape(BN.format(maxHp)),
		hpBar.bars,
		hpBar.totalBars,
		math.floor(hpBar.pct + 0.5),
		jsonEscape(hpBar.color),
		jsonEscape(hpBar.nextColor),
		vHp and 1 or 0,
		jsonEscape(BN.format(mp)),
		jsonEscape(BN.format(maxMp)),
		mpBar.bars,
		mpBar.totalBars,
		math.floor(mpBar.pct + 0.5),
		jsonEscape(mpBar.color),
		jsonEscape(mpBar.nextColor),
		vMp and 1 or 0,
		jsonEscape(BN.format(barSize))
	)
	if not force and lastSelfPayload[pid] == encoded then
		return
	end
	lastSelfPayload[pid] = encoded
	lastSelfSyncMs[pid] = nowMs()
	player:sendExtendedOpcode(SB.Config.OPCODE, encoded)
end

function schedulePlayerSync(player)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	local pid = player:getId()
	local now = nowMs()
	if pendingSelfSync[pid] and (now - pendingSelfSync[pid]) < 1000 then
		return
	end
	local elapsed = now - (lastSelfSyncMs[pid] or 0)
	local delay = elapsed >= SB.Config.SYNC_THROTTLE_MS and 0 or (SB.Config.SYNC_THROTTLE_MS - elapsed)
	pendingSelfSync[pid] = now
	addEvent(function(id)
		pendingSelfSync[id] = nil
		local p = Player(id)
		if p then
			SB.sendPlayerState(p)
		end
	end, delay, pid)
end

local TARGET_CLEAR_JSON = '{"t":"target_clear"}'

function SB.sendTargetState(player, target, force)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	local pid = player:getId()
	if not target or target:isRemoved() or target:getHealth() <= 0 then
		if force or (lastTargetPayload[pid] and lastTargetPayload[pid] ~= TARGET_CLEAR_JSON) then
			lastTargetPayload[pid] = TARGET_CLEAR_JSON
			lastTargetSyncMs[pid] = nowMs()
			player:sendExtendedOpcode(SB.Config.OPCODE, TARGET_CLEAR_JSON)
		end
		return
	end

	local hp, maxHp, barSize
	if target:isPlayer() then
		hp, maxHp, barSize = SB.getPlayerHP(target)
	else
		hp, maxHp, barSize = SB.getMonsterHP(target)
	end

	local playerPool = loadPlayerPool(player)
	local useBarSize = math.min(barSize, playerPool.barSize or SB.Config.DEFAULT_BAR_SIZE)
	local bar = BN.computeBarState(hp, maxHp, useBarSize, BN.HP_BAR_COLORS)

	-- Show DBZ Boss bar when target has >1 stacked bar OR >= DEFAULT_BAR_SIZE HP
	if bar.totalBars <= 1 and maxHp < SB.Config.DEFAULT_BAR_SIZE then
		if force or (lastTargetPayload[pid] and lastTargetPayload[pid] ~= TARGET_CLEAR_JSON) then
			lastTargetPayload[pid] = TARGET_CLEAR_JSON
			lastTargetSyncMs[pid] = nowMs()
			player:sendExtendedOpcode(SB.Config.OPCODE, TARGET_CLEAR_JSON)
		end
		return
	end

	local encoded = string.format(
		'{"t":"target","id":%d,"name":"%s","hp":"%s","mhp":"%s","bars":%.0f,"total":%.0f,"pct":%d,"col":"%s","next":"%s"}',
		target:getId(),
		jsonEscape(target:getName()),
		jsonEscape(BN.format(hp)),
		jsonEscape(BN.format(maxHp)),
		bar.bars,
		bar.totalBars,
		math.floor(bar.pct + 0.5),
		jsonEscape(bar.color),
		jsonEscape(bar.nextColor)
	)
	if not force and lastTargetPayload[pid] == encoded then
		return
	end
	lastTargetPayload[pid] = encoded
	lastTargetSyncMs[pid] = nowMs()
	player:sendExtendedOpcode(SB.Config.OPCODE, encoded)
end

local function scheduleTargetSync(player, target)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	local pid = player:getId()
	local tid = target and target:getId() or 0
	if pendingTargetSync[pid] then
		pendingTargetSync[pid] = tid
		return
	end
	local elapsed = nowMs() - (lastTargetSyncMs[pid] or 0)
	local delay = elapsed >= SB.Config.SYNC_THROTTLE_MS and 0 or (SB.Config.SYNC_THROTTLE_MS - elapsed)
	pendingTargetSync[pid] = tid
	addEvent(function(pId)
		local targetId = pendingTargetSync[pId]
		pendingTargetSync[pId] = nil
		local p = Player(pId)
		if p then
			local t = (targetId and targetId > 0) and Creature(targetId) or nil
			SB.sendTargetState(p, t)
		end
	end, delay, pid)
end

local function buildCreatureBarEntry(creature, viewerBarSize)
	if not creature or creature:isRemoved() or creature:isNpc() or creature:getHealth() <= 0 then
		return nil
	end
	local hp, maxHp, cBarSize
	if creature:isPlayer() then
		hp, maxHp, cBarSize = SB.getPlayerHP(creature)
	else
		hp, maxHp, cBarSize = SB.getMonsterHP(creature)
	end
	local useBarSize = math.min(cBarSize, viewerBarSize or SB.Config.DEFAULT_BAR_SIZE)
	if maxHp <= useBarSize then
		return nil
	end
	local bar = BN.computeBarState(hp, maxHp, useBarSize, BN.HP_BAR_COLORS)
	if bar.totalBars <= 1 then
		return nil
	end
	return string.format(
		'[%d,%.0f,%.0f,%d,"%s","%s"]',
		creature:getId(),
		bar.bars,
		bar.totalBars,
		math.floor(bar.pct + 0.5),
		bar.color,
		bar.nextColor
	)
end

-- Batched, per-player dirty-checked overhead stacked bars for all nearby visible creatures (>1 bar)
function SB.sendNearbyCreatureBars(player, force)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	local pid = player:getId()
	local cache = lastCreaturePayloads[pid]
	if not cache or force then
		cache = {}
		lastCreaturePayloads[pid] = cache
	end
	local viewerPool = loadPlayerPool(player)
	local viewerBarSize = viewerPool.barSize or SB.Config.DEFAULT_BAR_SIZE

	local spectators = Game.getSpectators(player:getPosition(), false, false, 9, 9, 7, 7)
	local visible = {}
	local dirty = {}

	for i = 1, #spectators do
		local c = spectators[i]
		local cid = c:getId()
		if cid ~= pid and not c:isNpc() then
			local entry = buildCreatureBarEntry(c, viewerBarSize)
			if entry then
				visible[cid] = true
				if force or cache[cid] ~= entry then
					cache[cid] = entry
					dirty[#dirty + 1] = entry
				end
			end
		end
	end

	-- Prune out-of-viewport creatures so returning re-syncs fresh
	for cid in pairs(cache) do
		if not visible[cid] then
			cache[cid] = nil
		end
	end

	if #dirty > 0 then
		player:sendExtendedOpcode(SB.Config.OPCODE, '{"t":"cbars","d":[' .. table.concat(dirty, ",") .. ']}')
	end
end

local function broadcastCreatureBarNow(creature)
	if not creature or creature:isRemoved() or creature:isNpc() then
		return
	end
	local cid = creature:getId()
	lastCreatureSyncMs[cid] = nowMs()
	local spectators = Game.getSpectators(creature:getPosition(), false, true, 9, 9, 7, 7)
	for i = 1, #spectators do
		local spec = spectators[i]
		local pid = spec:getId()
		if pid ~= cid and spec:isUsingOtClient() then
			local viewerPool = loadPlayerPool(spec)
			local entry = buildCreatureBarEntry(creature, viewerPool.barSize)
			if entry then
				local cache = lastCreaturePayloads[pid]
				if not cache then
					cache = {}
					lastCreaturePayloads[pid] = cache
				end
				if cache[cid] ~= entry then
					cache[cid] = entry
					spec:sendExtendedOpcode(SB.Config.OPCODE, '{"t":"cbars","d":[' .. entry .. ']}')
				end
			end
		end
	end
end

function scheduleCreatureSpectatorSync(creature)
	if not creature or creature:isRemoved() or creature:isNpc() then
		return
	end
	local cid = creature:getId()
	local now = nowMs()
	if pendingCreatureSync[cid] and (now - pendingCreatureSync[cid]) < 1000 then
		return
	end
	-- Skip low-HP creatures that don't have stacked bars
	if not monsterPools[cid] and creature:getMaxHealth() <= SB.Config.DEFAULT_BAR_SIZE then
		if not creature:isPlayer() then
			return
		end
		local pPool = playerPools[creature:getGuid()]
		if not (pPool and pPool.virtualHp) then
			return
		end
	end
	local elapsed = now - (lastCreatureSyncMs[cid] or 0)
	local delay = elapsed >= SB.Config.SYNC_THROTTLE_MS and 0 or (SB.Config.SYNC_THROTTLE_MS - elapsed)
	pendingCreatureSync[cid] = now
	addEvent(function(cId)
		pendingCreatureSync[cId] = nil
		local c = Creature(cId)
		if c then
			broadcastCreatureBarNow(c)
		end
	end, delay, cid)
end

local COMBAT_TEXT_COLORS = {
	[COMBAT_PHYSICALDAMAGE] = "#e03131",
	[COMBAT_FIREDAMAGE]     = "#ff6b35",
	[COMBAT_ENERGYDAMAGE]   = "#be4bdb",
	[COMBAT_EARTHDAMAGE]    = "#40c057",
	[COMBAT_ICEDAMAGE]      = "#339af0",
	[COMBAT_HOLYDAMAGE]     = "#ffd43b",
	[COMBAT_DEATHDAMAGE]    = "#9c36b5",
	[COMBAT_LIFEDRAIN]      = "#c92a2a",
	[COMBAT_MANADRAIN]      = "#228be6",
	[COMBAT_HEALING]        = "#51cf66",
}

function SB.sendDamagePopup(target, amount, combatType)
	if not target or target:isRemoved() or amount == 0 then
		return
	end
	local tid = target:getId()
	local now = nowMs()
	if (now - (lastPopupMs[tid] or 0)) < SB.Config.POPUP_THROTTLE_MS then
		return
	end
	lastPopupMs[tid] = now

	local pos = target:getPosition()
	local prefix = (combatType == COMBAT_HEALING or amount > 0) and "+" or "-"
	local text = prefix .. BN.format(math.abs(amount))
	local color = COMBAT_TEXT_COLORS[combatType] or "#ffffff"
	local msg = string.format(
		'{"t":"dmg","x":%d,"y":%d,"z":%d,"txt":"%s","col":"%s"}',
		pos.x,
		pos.y,
		pos.z,
		jsonEscape(text),
		jsonEscape(color)
	)
	local spectators = Game.getSpectators(pos, false, true, 9, 9, 7, 7)
	for i = 1, #spectators do
		local spec = spectators[i]
		if spec:isUsingOtClient() then
			spec:sendExtendedOpcode(SB.Config.OPCODE, msg)
		end
	end
end

-- Called by damage_boosts.lua (or any custom combat script) with UNCAPPED Lua double damage.
-- Returns (engineDamageToApply, handledVirtual):
--   * If target has a virtual pool OR abs(rawDamage) > int32_t max, applies full BigNum damage
--     to the virtual pool, syncs DBZ bars (throttled + dirty-checked), pops up formatted text
--     for >2.14B/virtual hits, and passes lethal engine damage when virtual HP hits 0.
--   * On non-lethal virtual boss hits, lets -1 engine damage tick through (when HP > 2) so
--     Canary's C++ damageMap still tracks multi-player shared EXP & boss loot credit.
function SB.processHealthDelta(creature, attacker, rawDelta, combatType)
	if not creature or rawDelta == 0 then
		return 0, false
	end

	local isHealing = (combatType == COMBAT_HEALING)
	local delta = isHealing and math.abs(rawDelta) or -math.abs(rawDelta)

	-- 1. Player with virtual HP pool
	if creature:isPlayer() then
		local pool = loadPlayerPool(creature)
		if pool.virtualHp then
			pool.hp = math.max(0, math.min(pool.maxHp, pool.hp + delta))
			if pool.hp <= 0 then
				pool.hp = 0
				savePlayerPool(creature, pool)
				SB.sendPlayerState(creature, true)
				if math.abs(delta) > 2147483647 then
					SB.sendDamagePopup(creature, delta, combatType)
				end
				return -creature:getHealth(), true
			end
			syncEngineHealth(creature, pool.hp, pool.maxHp, pool.barSize)
			schedulePlayerSync(creature)
			if math.abs(delta) > 2147483647 then
				SB.sendDamagePopup(creature, delta, combatType)
			end
			return 0, true
		end

		-- Regular engine HP player: coalesced HUD refresh after damage lands
		schedulePlayerSync(creature)
		scheduleCreatureSpectatorSync(creature)
		if math.abs(delta) > 2147483647 then
			SB.sendDamagePopup(creature, delta, combatType)
			return isHealing and 2147483647 or -2147483647, false
		end
		return delta > 0 and math.floor(delta) or math.ceil(delta), false
	end

	-- 2. Monster with virtual HP pool (e.g. >1B / aa / ab boss)
	if creature:isMonster() then
		local cid = creature:getId()
		local pool = monsterPools[cid]
		local attackerPlayer = attacker and (attacker:isPlayer() and attacker or (attacker:getMaster() and attacker:getMaster():isPlayer() and attacker:getMaster())) or nil

		if pool then
			pool.hp = math.max(0, math.min(pool.maxHp, pool.hp + delta))
			if math.abs(delta) > 2147483647 then
				SB.sendDamagePopup(creature, delta, combatType)
			end
			if pool.hp <= 0 then
				monsterPools[cid] = nil
				lastPopupMs[cid] = nil
				lastCreatureSyncMs[cid] = nil
				if attackerPlayer then
					SB.sendTargetState(attackerPlayer, nil, true)
				end
				return -creature:getHealth(), true
			end
			syncEngineHealth(creature, pool.hp, pool.maxHp, pool.barSize)
			if attackerPlayer then
				scheduleTargetSync(attackerPlayer, creature)
			end
			scheduleCreatureSpectatorSync(creature)
			-- Pass -1 engine damage when safe so Canary's C++ damageMap credits all attackers for EXP/loot
			if not isHealing and creature:getHealth() > 2 then
				return -1, true
			end
			return 0, true
		end

		-- Regular engine HP monster: coalesced DBZ Boss Bar & overhead bar update
		if attackerPlayer then
			local curTarget = attackerPlayer:getTarget()
			if curTarget and curTarget:getId() == cid then
				scheduleTargetSync(attackerPlayer, creature)
			end
		end
		scheduleCreatureSpectatorSync(creature)

		if math.abs(delta) > 1000000000 then
			SB.sendDamagePopup(creature, delta, combatType)
			if isHealing then
				return math.min(1000000000, math.max(1, creature:getMaxHealth() - creature:getHealth())), false
			end
			return -math.min(1000000000, math.max(1, creature:getHealth())), false
		end
		return delta > 0 and math.floor(delta) or math.ceil(delta), false
	end

	return delta > 0 and math.floor(delta) or math.ceil(delta), false
end

function SB.processManaDelta(player, rawDelta, combatType)
	if not player or not player:isPlayer() or rawDelta == 0 then
		return rawDelta, false
	end
	local pool = loadPlayerPool(player)
	if pool.virtualMp then
		local delta = (combatType == COMBAT_MANADRAIN) and -math.abs(rawDelta) or rawDelta
		pool.mp = math.max(0, math.min(pool.maxMp, pool.mp + delta))
		syncEngineMana(player, pool.mp, pool.maxMp, pool.barSize)
		schedulePlayerSync(player)
		return 0, true
	end

	schedulePlayerSync(player)
	if math.abs(rawDelta) > 2147483647 then
		return rawDelta > 0 and 2147483647 or -2147483647, false
	end
	return rawDelta > 0 and math.floor(rawDelta) or math.ceil(rawDelta), false
end

-- ============================================================================
-- CreatureEvents: Login, Logout, Death, Advance, Monster Death Cleanup
-- ============================================================================
local loginEv = CreatureEvent("OtMadnessStackedBarsLogin")
function loginEv.onLogin(player)
	player:registerEvent("OtMadnessStackedBarsDeath")
	player:registerEvent("OtMadnessStackedBarsAdvance")
	local pool = loadPlayerPool(player)
	if pool.virtualHp then
		if player:getMaxHealth() ~= SB.Config.ENGINE_SAFE_CAP then
			player:setMaxHealth(SB.Config.ENGINE_SAFE_CAP)
		end
		syncEngineHealth(player, pool.hp, pool.maxHp, pool.barSize)
	end
	if pool.virtualMp then
		if player:getMaxMana() ~= SB.Config.ENGINE_SAFE_CAP then
			player:setMaxMana(SB.Config.ENGINE_SAFE_CAP)
		end
		syncEngineMana(player, pool.mp, pool.maxMp, pool.barSize)
	end
	local pid = player:getId()
	lastSelfPayload[pid] = nil
	lastTargetPayload[pid] = nil
	lastCreaturePayloads[pid] = nil
	addEvent(function(id)
		local p = Player(id)
		if p then
			SB.sendPlayerState(p, true)
			SB.sendNearbyCreatureBars(p, true)
		end
	end, 200, pid)
	return true
end
loginEv:register()

local logoutEv = CreatureEvent("OtMadnessStackedBarsLogout")
function logoutEv.onLogout(player)
	local pool = playerPools[player:getGuid()]
	if pool then
		savePlayerPool(player, pool)
		playerPools[player:getGuid()] = nil
	end
	local pid = player:getId()
	lastSelfPayload[pid] = nil
	lastTargetPayload[pid] = nil
	lastCreaturePayloads[pid] = nil
	lastSelfSyncMs[pid] = nil
	lastTargetSyncMs[pid] = nil
	lastCreatureSyncMs[pid] = nil
	pendingSelfSync[pid] = nil
	pendingTargetSync[pid] = nil
	pendingCreatureSync[pid] = nil
	lastPopupMs[pid] = nil
	return true
end
logoutEv:register()

local deathEv = CreatureEvent("OtMadnessStackedBarsDeath")
function deathEv.onDeath(player)
	local pool = playerPools[player:getGuid()]
	if pool then
		if pool.virtualHp then pool.hp = pool.maxHp end
		if pool.virtualMp then pool.mp = pool.maxMp end
		savePlayerPool(player, pool)
	end
	return true
end
deathEv:register()

-- Automatically transition players cleanly into virtual pools if leveling pushes HP/Mana past ENGINE_SAFE_CAP
local advanceEv = CreatureEvent("OtMadnessStackedBarsAdvance")
function advanceEv.onAdvance(player, skill, oldLevel, newLevel)
	if skill ~= SKILL_LEVEL or newLevel <= oldLevel then
		return true
	end
	local pool = loadPlayerPool(player)
	local voc = player:getVocation()
	local gained = newLevel - oldLevel
	local hpGain = (voc and voc:getHealthGain() or 20) * gained
	local mpGain = (voc and voc:getManaGain() or 20) * gained

	if pool.virtualHp or (player:getMaxHealth() >= SB.Config.ENGINE_SAFE_CAP) then
		if not pool.virtualHp then
			pool.virtualHp = true
			pool.maxHp = player:getMaxHealth()
			pool.hp = player:getHealth()
		end
		pool.maxHp = pool.maxHp + hpGain
		pool.hp = pool.maxHp
		player:setMaxHealth(SB.Config.ENGINE_SAFE_CAP)
		syncEngineHealth(player, pool.hp, pool.maxHp, pool.barSize)
		savePlayerPool(player, pool)
	end

	if pool.virtualMp or (player:getMaxMana() >= SB.Config.ENGINE_SAFE_CAP) then
		if not pool.virtualMp then
			pool.virtualMp = true
			pool.maxMp = player:getMaxMana()
			pool.mp = player:getMana()
		end
		pool.maxMp = pool.maxMp + mpGain
		pool.mp = pool.maxMp
		player:setMaxMana(SB.Config.ENGINE_SAFE_CAP)
		syncEngineMana(player, pool.mp, pool.maxMp, pool.barSize)
		savePlayerPool(player, pool)
	end

	schedulePlayerSync(player)
	scheduleCreatureSpectatorSync(player)
	return true
end
advanceEv:register()

-- Periodic lightweight sync (dirty-checked: 0 packets sent for idle players)
local syncEvent = GlobalEvent("OtMadnessStackedBarsSync")
function syncEvent.onThink(interval)
	local players = Game.getPlayers()
	for i = 1, #players do
		local p = players[i]
		if p:isUsingOtClient() then
			SB.sendPlayerState(p)
			SB.sendNearbyCreatureBars(p)
			local target = p:getTarget()
			if target then
				SB.sendTargetState(p, target)
			elseif lastTargetPayload[p:getId()] and lastTargetPayload[p:getId()] ~= TARGET_CLEAR_JSON then
				SB.sendTargetState(p, nil)
			end
		end
	end
	-- Garbage-collect dead/removed monster pools & timestamps
	for cid in pairs(monsterPools) do
		if not Creature(cid) then
			monsterPools[cid] = nil
		end
	end
	for cid in pairs(lastPopupMs) do
		if not Creature(cid) then
			lastPopupMs[cid] = nil
		end
	end
	for cid in pairs(lastCreatureSyncMs) do
		if not Creature(cid) then
			lastCreatureSyncMs[cid] = nil
		end
	end
	return true
end
syncEvent:interval(1000)
syncEvent:register()

-- ============================================================================
-- TalkActions: !bars (player) + /sethp, /setmana, /bosshp, /barsize (GOD)
-- ============================================================================
local barsCmd = TalkAction("!bars", "!stats")
function barsCmd.onSay(player, words, param)
	local hp, maxHp, barSize, vHp = SB.getPlayerHP(player)
	local mp, maxMp, _, vMp = SB.getPlayerMana(player)
	local hpBar = BN.computeBarState(hp, maxHp, barSize, BN.HP_BAR_COLORS)
	local mpBar = BN.computeBarState(mp, maxMp, barSize, BN.MANA_BAR_COLORS)
	local msg = string.format(
		"[OtMadness Bars] HP: %s / %s (x%d/%d)%s | Mana: %s / %s (x%d/%d)%s | Bar Size: %s",
		BN.format(hp), BN.format(maxHp), hpBar.bars, hpBar.totalBars, vHp and " [Uncapped]" or "",
		BN.format(mp), BN.format(maxMp), mpBar.bars, mpBar.totalBars, vMp and " [Uncapped]" or "",
		BN.format(barSize)
	)
	local target = player:getTarget()
	if target then
		local thp, tmhp = target:isPlayer() and SB.getPlayerHP(target) or SB.getMonsterHP(target)
		local tb = BN.computeBarState(thp, tmhp, barSize, BN.HP_BAR_COLORS)
		msg = msg .. string.format(" | Target (%s): %s / %s (x%d/%d)", target:getName(), BN.format(thp), BN.format(tmhp), tb.bars, tb.totalBars)
	end
	player:sendTextMessage(MESSAGE_STATUS, msg)
	SB.sendPlayerState(player, true)
	if target then SB.sendTargetState(player, target, true) end
	return true
end
barsCmd:groupType("normal")
barsCmd:register()

local setHpCmd = TalkAction("/sethp")
function setHpCmd.onSay(player, words, param)
	local parts = param:split(",")
	local valStr = (parts[1] or ""):trim()
	local targetName = parts[2] and parts[2]:trim() or nil
	local target = targetName and Player(targetName) or player
	if not target then
		player:sendCancelMessage("Player not found.")
		return true
	end
	if valStr == "" then
		player:sendTextMessage(MESSAGE_STATUS, "Usage: /sethp <amount|reset>[, playerName]  (e.g. /sethp 500M, /sethp 50aa, /sethp 10ab)")
		return true
	end
	if valStr:lower() == "reset" then
		SB.setPlayerMaxHealth(target, nil)
		player:sendTextMessage(MESSAGE_STATUS, "Reset virtual HP for " .. target:getName() .. ".")
		return true
	end
	local val = BN.parse(valStr)
	if not val or val < 1 then
		player:sendCancelMessage("Invalid amount. Examples: 500M, 5B, 100T, 50aa, 10ab")
		return true
	end
	SB.setPlayerMaxHealth(target, val)
	player:sendTextMessage(MESSAGE_STATUS, string.format("Set %s max HP to %s.", target:getName(), BN.format(val)))
	return true
end
setHpCmd:separator(" ")
setHpCmd:groupType("god")
setHpCmd:register()

local setManaCmd = TalkAction("/setmana")
function setManaCmd.onSay(player, words, param)
	local parts = param:split(",")
	local valStr = (parts[1] or ""):trim()
	local targetName = parts[2] and parts[2]:trim() or nil
	local target = targetName and Player(targetName) or player
	if not target then
		player:sendCancelMessage("Player not found.")
		return true
	end
	if valStr == "" then
		player:sendTextMessage(MESSAGE_STATUS, "Usage: /setmana <amount|reset>[, playerName]  (e.g. /setmana 5B, /setmana 25aa)")
		return true
	end
	if valStr:lower() == "reset" then
		SB.setPlayerMaxMana(target, nil)
		player:sendTextMessage(MESSAGE_STATUS, "Reset virtual Mana for " .. target:getName() .. ".")
		return true
	end
	local val = BN.parse(valStr)
	if not val or val < 1 then
		player:sendCancelMessage("Invalid amount. Examples: 500M, 5B, 100T, 50aa, 10ab")
		return true
	end
	SB.setPlayerMaxMana(target, val)
	player:sendTextMessage(MESSAGE_STATUS, string.format("Set %s max Mana to %s.", target:getName(), BN.format(val)))
	return true
end
setManaCmd:separator(" ")
setManaCmd:groupType("god")
setManaCmd:register()

local bossHpCmd = TalkAction("/bosshp")
function bossHpCmd.onSay(player, words, param)
	local target = player:getTarget()
	if not target or not target:isMonster() then
		player:sendCancelMessage("Target a monster first, then run /bosshp <amount> (e.g. /bosshp 50aa).")
		return true
	end
	local val = BN.parse(param:trim())
	if not val or val < 1 then
		player:sendCancelMessage("Invalid amount. Examples: 500M, 10B, 50aa, 10ab")
		return true
	end
	local pool = loadPlayerPool(player)
	SB.setMonsterMaxHealth(target, val, pool.barSize)
	SB.sendTargetState(player, target, true)
	broadcastCreatureBarNow(target)
	player:sendTextMessage(MESSAGE_STATUS, string.format("Set %s max HP to %s.", target:getName(), BN.format(val)))
	return true
end
bossHpCmd:separator(" ")
bossHpCmd:groupType("god")
bossHpCmd:register()

local barSizeCmd = TalkAction("/barsize")
function barSizeCmd.onSay(player, words, param)
	local valStr = param:trim()
	if valStr == "" then
		local pool = loadPlayerPool(player)
		player:sendTextMessage(MESSAGE_STATUS, string.format(
			"Current bar size: %s (server default: %s). Usage: /barsize <amount|default> or /barsize global <amount>",
			BN.format(pool.barSize), BN.format(SB.Config.DEFAULT_BAR_SIZE)
		))
		return true
	end

	local globalArg = valStr:match("^[Gg][Ll][Oo][Bb][Aa][Ll]%s+(.+)$")
	if globalArg then
		local val = BN.parse(globalArg:trim())
		if not val or val < 100 then
			player:sendCancelMessage("Invalid bar size (min 100). Examples: /barsize global 10M, /barsize global 50M")
			return true
		end
		SB.Config.DEFAULT_BAR_SIZE = val
		for _, p in ipairs(Game.getPlayers()) do
			local pPool = loadPlayerPool(p)
			local kv = p:kv():scoped(SB.Config.KV_SCOPE)
			if not kv:get("barsize") then
				pPool.barSize = val
				SB.sendPlayerState(p, true)
				SB.sendNearbyCreatureBars(p, true)
				local t = p:getTarget()
				if t then SB.sendTargetState(p, t, true) end
			end
		end
		player:sendTextMessage(MESSAGE_STATUS, "Updated server default DBZ bar size to " .. BN.format(val) .. " (edit `stackedBarSize` in config.lua to persist across restarts).")
		return true
	end

	local pool = loadPlayerPool(player)
	if valStr:lower() == "default" then
		pool.barSize = SB.Config.DEFAULT_BAR_SIZE
	else
		local val = BN.parse(valStr)
		if not val or val < 100 then
			player:sendCancelMessage("Invalid bar size (min 100). Examples: 10000, 10M, 100M, 1B")
			return true
		end
		pool.barSize = val
	end
	savePlayerPool(player, pool)
	SB.sendPlayerState(player, true)
	SB.sendNearbyCreatureBars(player, true)
	local target = player:getTarget()
	if target then SB.sendTargetState(player, target, true) end
	player:sendTextMessage(MESSAGE_STATUS, "Updated your DBZ bar chunk size to " .. BN.format(pool.barSize) .. ".")
	return true
end
barSizeCmd:separator(" ")
barSizeCmd:groupType("god")
barSizeCmd:register()
