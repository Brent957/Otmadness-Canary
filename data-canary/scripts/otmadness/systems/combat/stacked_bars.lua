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

SB.Config = {
	OPCODE = 106,
	DEFAULT_BAR_SIZE = 100000000,   -- 100M HP/Mana per DBZ bar layer
	ENGINE_SAFE_CAP = 1000000000,   -- Keep real engine HP/Mana safely <= 1B (under 2.14B int32_t cap)
	KV_SCOPE = "otm_stacked_bars",
	TARGET_SYNC_MS = 250,
}

-- Runtime virtual pools for monsters (keyed by creatureId) and players (keyed by guid)
local monsterPools = {} -- [cid] = { hp, maxHp, barSize }
local playerPools = {}  -- [guid] = { hp, maxHp, mp, maxMp, barSize, virtualHp, virtualMp }
local lastSyncTime = {} -- [cid] = os.mtime()

local function getBarSize(override)
	return override or SB.Config.DEFAULT_BAR_SIZE
end

-- Sync engine creature HP cleanly inside 1..ENGINE_SAFE_CAP so it never overflows or kills early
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
		local state = BN.computeBarState(vHp, vMaxHp, barSize, BN.HP_BAR_COLORS)
		targetReal = math.max(1, math.min(realMax, math.floor((realMax * state.pct) / 100)))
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
	local state = BN.computeBarState(vMp, vMaxMp, barSize, BN.MANA_BAR_COLORS)
	local targetReal = math.max(0, math.min(realMax, math.floor((realMax * state.pct) / 100)))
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

-- Send compact HUD update to OTClient (ExtendedOpcode 106)
function SB.sendPlayerState(player)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	local hp, maxHp, barSize, vHp = SB.getPlayerHP(player)
	local mp, maxMp, _, vMp = SB.getPlayerMana(player)
	local hpBar = BN.computeBarState(hp, maxHp, barSize, BN.HP_BAR_COLORS)
	local mpBar = BN.computeBarState(mp, maxMp, barSize, BN.MANA_BAR_COLORS)

	local payload = {
		t = "self",
		hp = BN.format(hp),
		mhp = BN.format(maxHp),
		hpBars = hpBar.bars,
		hpTotal = hpBar.totalBars,
		hpPct = math.floor(hpBar.pct + 0.5),
		hpCol = hpBar.color,
		hpNext = hpBar.nextColor,
		vhp = vHp and 1 or 0,
		mp = BN.format(mp),
		mmp = BN.format(maxMp),
		mpBars = mpBar.bars,
		mpTotal = mpBar.totalBars,
		mpPct = math.floor(mpBar.pct + 0.5),
		mpCol = mpBar.color,
		mpNext = mpBar.nextColor,
		vmp = vMp and 1 or 0,
		bs = BN.format(barSize),
	}
	player:sendExtendedOpcode(SB.Config.OPCODE, json.encode(payload))
end

function SB.sendTargetState(player, target)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	if not target or target:isRemoved() or target:getHealth() <= 0 then
		player:sendExtendedOpcode(SB.Config.OPCODE, json.encode({ t = "target_clear" }))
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

	-- Show DBZ Boss bar when target has >1 stacked bar OR >10M HP
	if bar.totalBars <= 1 and maxHp < 10000000 then
		player:sendExtendedOpcode(SB.Config.OPCODE, json.encode({ t = "target_clear" }))
		return
	end

	local payload = {
		t = "target",
		id = target:getId(),
		name = target:getName(),
		hp = BN.format(hp),
		mhp = BN.format(maxHp),
		bars = bar.bars,
		total = bar.totalBars,
		pct = math.floor(bar.pct + 0.5),
		col = bar.color,
		next = bar.nextColor,
	}
	player:sendExtendedOpcode(SB.Config.OPCODE, json.encode(payload))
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
	local pos = target:getPosition()
	local prefix = (combatType == COMBAT_HEALING or amount > 0) and "+" or "-"
	local text = prefix .. BN.format(math.abs(amount))
	local color = COMBAT_TEXT_COLORS[combatType] or "#ffffff"
	local msg = json.encode({
		t = "dmg",
		x = pos.x,
		y = pos.y,
		z = pos.z,
		txt = text,
		col = color,
	})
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
--     to the virtual pool, syncs DBZ bars, pops up formatted text, and returns either 0 (alive)
--     or lethal engine damage (-creature:getHealth()) if virtual HP hit 0.
--   * Otherwise returns clamped int32_t damage and triggers HUD/boss bar refresh.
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
				SB.sendPlayerState(creature)
				SB.sendDamagePopup(creature, delta, combatType)
				return -creature:getHealth(), true
			end
			syncEngineHealth(creature, pool.hp, pool.maxHp, pool.barSize)
			SB.sendPlayerState(creature)
			if math.abs(delta) >= 1000000 then
				SB.sendDamagePopup(creature, delta, combatType)
			end
			return 0, true
		end

		-- Regular engine HP player: schedule lightweight HUD refresh after damage lands
		local pid = creature:getId()
		addEvent(function(id)
			local p = Player(id)
			if p then SB.sendPlayerState(p) end
		end, 0, pid)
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
			if math.abs(delta) >= 1000000 then
				SB.sendDamagePopup(creature, delta, combatType)
			end
			if pool.hp <= 0 then
				monsterPools[cid] = nil
				if attackerPlayer then
					SB.sendTargetState(attackerPlayer, nil)
				end
				return -creature:getHealth(), true
			end
			syncEngineHealth(creature, pool.hp, pool.maxHp, pool.barSize)
			if attackerPlayer then
				SB.sendTargetState(attackerPlayer, creature)
			end
			return 0, true
		end

		-- Regular engine HP monster: still update DBZ Boss Bar for attacker (e.g., Archmage 2B = x20 bars!)
		if attackerPlayer then
			local aid = attackerPlayer:getId()
			addEvent(function(pId, mId)
				local p = Player(pId)
				local m = Monster(mId)
				if p then SB.sendTargetState(p, m) end
			end, 0, aid, cid)
		end

		if math.abs(delta) > 2147483647 then
			SB.sendDamagePopup(creature, delta, combatType)
			return isHealing and 2147483647 or -2147483647, false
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
		SB.sendPlayerState(player)
		return 0, true
	end

	local pid = player:getId()
	addEvent(function(id)
		local p = Player(id)
		if p then SB.sendPlayerState(p) end
	end, 0, pid)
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
	addEvent(function(id)
		local p = Player(id)
		if p then SB.sendPlayerState(p) end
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
	lastSyncTime[player:getId()] = nil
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

	SB.sendPlayerState(player)
	return true
end
advanceEv:register()

-- Periodic lightweight sync (keeps HUD fresh during passive regen / target switching)
local syncEvent = GlobalEvent("OtMadnessStackedBarsSync")
function syncEvent.onThink(interval)
	local players = Game.getPlayers()
	for i = 1, #players do
		local p = players[i]
		if p:isUsingOtClient() then
			SB.sendPlayerState(p)
			local target = p:getTarget()
			if target then
				SB.sendTargetState(p, target)
			end
		end
	end
	-- Garbage-collect dead/removed monster pools
	for cid in pairs(monsterPools) do
		if not Creature(cid) then
			monsterPools[cid] = nil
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
	SB.sendPlayerState(player)
	if target then SB.sendTargetState(player, target) end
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
	SB.sendTargetState(player, target)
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
		player:sendTextMessage(MESSAGE_STATUS, "Current bar size: " .. BN.format(pool.barSize) .. ". Usage: /barsize <amount|default>")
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
	SB.sendPlayerState(player)
	local target = player:getTarget()
	if target then SB.sendTargetState(player, target) end
	player:sendTextMessage(MESSAGE_STATUS, "Updated DBZ bar chunk size to " .. BN.format(pool.barSize) .. ".")
	return true
end
barSizeCmd:separator(" ")
barSizeCmd:groupType("god")
barSizeCmd:register()
