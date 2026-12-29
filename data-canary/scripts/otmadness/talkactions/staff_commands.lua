-- OtMadness Staff TalkActions & GM Utility Tools
-- Ported from Aries 0.4:
--   TalkActions: /jail, /jail1, /makesay, /north, /south, /east, /west,
--                /burn, /poison, /shock, /drown, /chill, /dazzle, /curse, /mute, /freeze,
--                /crystal coin
--   Actions:     clean (2300), destroyrune (2299), botcheck1 (2355), botcheck (4850)

local JAIL_POS = Position(1019, 957, 7)
local UNJAIL_POS = Position(999, 994, 13)

local function isStaff(player, minAccountType)
	return player:getGroup():getAccess() and player:getAccountType() >= (minAccountType or ACCOUNT_TYPE_GAMEMASTER)
end

-- ---------------------------------------------------------------------------
-- /jail & /jail1 <player>, <reason>
-- ---------------------------------------------------------------------------
local function releaseFromJail(playerId)
	local target = Player(playerId)
	if target then
		target:teleportTo(UNJAIL_POS)
		target:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have been set free... enjoy!")
	end
end

local jailTalk = TalkAction("/jail", "/jail1")
jailTalk:separator(" ")

function jailTalk.onSay(player, words, param)
	if not isStaff(player, ACCOUNT_TYPE_GAMEMASTER) then
		return true
	end

	local split = param:split(",")
	local targetName = split[1] and split[1]:trim() or ""
	local reason = split[2] and split[2]:trim() or "Rule violation"
	local target = Player(targetName)
	if not target then
		player:sendCancelMessage("Player not found. Usage: /jail PlayerName, Reason")
		return true
	end

	local jailer = player:getName()
	target:teleportTo(JAIL_POS)
	target:sendTextMessage(
		MESSAGE_EVENT_ADVANCE,
		"You got jailed by " .. jailer .. " for 10 minutes. Reason: " .. reason
	)
	player:sendTextMessage(MESSAGE_LOOK, "You jailed " .. target:getName() .. ".")
	Game.broadcastMessage(
		"----- " .. target:getName() .. " has been jailed by " .. jailer .. "... Reason: " .. reason .. " -----",
		MESSAGE_EVENT_ADVANCE
	)
	addEvent(releaseFromJail, 600 * 1000, target:getId())
	return true
end

jailTalk:groupType("gamemaster")
jailTalk:register()

-- ---------------------------------------------------------------------------
-- /makesay <player>, <text>
-- ---------------------------------------------------------------------------
local makeSayTalk = TalkAction("/makesay")
makeSayTalk:separator(" ")

function makeSayTalk.onSay(player, words, param)
	if not isStaff(player, ACCOUNT_TYPE_GAMEMASTER) then
		return true
	end

	local split = param:split(",")
	local targetName = split[1] and split[1]:trim() or ""
	local text = split[2] and split[2]:trim() or ""
	if targetName == "" or text == "" then
		player:sendCancelMessage("Usage: /makesay PlayerName, text")
		return true
	end

	local target = Player(targetName)
	if not target then
		player:sendCancelMessage("Player not found.")
		return true
	end

	target:say(text, TALKTYPE_SAY)
	return true
end

makeSayTalk:groupType("gamemaster")
makeSayTalk:register()

-- ---------------------------------------------------------------------------
-- Directional Push Commands: /north, /south, /east, /west <player>
-- ---------------------------------------------------------------------------
local directions = {
	["/north"] = DIRECTION_NORTH,
	["/east"]  = DIRECTION_EAST,
	["/south"] = DIRECTION_SOUTH,
	["/west"]  = DIRECTION_WEST,
}

local moveTalk = TalkAction("/north", "/south", "/east", "/west")
moveTalk:separator(" ")

function moveTalk.onSay(player, words, param)
	if not isStaff(player, ACCOUNT_TYPE_GAMEMASTER) then
		player:sendCancelMessage("You cannot execute this command.")
		return true
	end

	local target = Player(param:trim())
	if not target then
		player:sendCancelMessage("Player is not online.")
		return true
	end

	local dir = directions[words:lower()]
	if dir then
		target:move(dir)
	end
	return true
end

moveTalk:groupType("gamemaster")
moveTalk:register()

-- ---------------------------------------------------------------------------
-- GM Punish / Status Effect Commands:
--   /burn, /poison, /shock, /drown, /chill, /dazzle, /curse, /mute, /freeze
-- ---------------------------------------------------------------------------
local dotCommands = {
	["/burn"]   = { cond = CONDITION_FIRE,     effect = CONST_ME_HITBYFIRE,  targetMsg = "%s set you on fire.",                    gmMsg = "You just set %s on fire." },
	["/poison"] = { cond = CONDITION_POISON,   effect = CONST_ME_GREEN_RINGS, targetMsg = "You are being poisoned by %s.",         gmMsg = "You just poisoned %s." },
	["/shock"]  = { cond = CONDITION_ENERGY,   effect = CONST_ME_ENERGYHIT,  targetMsg = "%s is shocking you.",                    gmMsg = "You are shocking %s." },
	["/drown"]  = { cond = CONDITION_DROWN,    effect = CONST_ME_BUBBLES,    targetMsg = "%s is drowning you.",                    gmMsg = "You are drowning %s." },
	["/chill"]  = { cond = CONDITION_FREEZING, effect = CONST_ME_ICETORNADO, targetMsg = "%s has sent a chill down your spine.",   gmMsg = "You just chilled %s." },
	["/dazzle"] = { cond = CONDITION_DAZZLED,  effect = CONST_ME_HOLYDAMAGE, targetMsg = "You are being dazzled by %s.",           gmMsg = "You are dazzling %s." },
	["/curse"]  = { cond = CONDITION_CURSED,   effect = CONST_ME_MORTAREA,   targetMsg = "%s put a curse on you.",                 gmMsg = "You put a curse on %s." },
}

local dotObjects = {}
for cmd, cfg in pairs(dotCommands) do
	local c = Condition(cfg.cond)
	c:setParameter(CONDITION_PARAM_DELAYED, 1)
	c:addDamage(15, 2000, -1000000)
	dotObjects[cmd] = c
end

local muteCond = Condition(CONDITION_MUTED)
muteCond:setParameter(CONDITION_PARAM_TICKS, 20000)

local freezeParalyze = Condition(CONDITION_PARALYZE)
freezeParalyze:setParameter(CONDITION_PARAM_TICKS, 900000)
freezeParalyze:setParameter(CONDITION_PARAM_SPEED, -999999)

local freezeExhaust = Condition(CONDITION_EXHAUST_COMBAT)
freezeExhaust:setParameter(CONDITION_PARAM_TICKS, 900000)

local freezeInfight = Condition(CONDITION_INFIGHT)
freezeInfight:setParameter(CONDITION_PARAM_TICKS, 900000)

local statusTalk = TalkAction("/burn", "/poison", "/shock", "/drown", "/chill", "/dazzle", "/curse", "/mute", "/freeze")
statusTalk:separator(" ")

function statusTalk.onSay(player, words, param)
	if not isStaff(player, ACCOUNT_TYPE_GAMEMASTER) then
		player:sendCancelMessage("You cannot execute this command.")
		return true
	end

	local target = Player(param:trim())
	if not target then
		player:sendCancelMessage("Player is not online.")
		return true
	end

	local cmd = words:lower()
	local gm = player:getName()
	local tname = target:getName()

	local dotCfg = dotCommands[cmd]
	if dotCfg then
		target:addCondition(dotObjects[cmd])
		target:getPosition():sendMagicEffect(dotCfg.effect)
		target:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format(dotCfg.targetMsg, gm))
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format(dotCfg.gmMsg, tname))
	elseif cmd == "/mute" then
		target:addCondition(muteCond)
		target:getPosition():sendMagicEffect(CONST_ME_YELLOW_RINGS)
		target:sendTextMessage(MESSAGE_EVENT_ADVANCE, gm .. " muted you.")
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You just muted " .. tname .. ".")
	elseif cmd == "/freeze" then
		target:addCondition(freezeParalyze)
		target:addCondition(freezeExhaust)
		target:addCondition(freezeInfight)
		target:getPosition():sendMagicEffect(CONST_ME_DRAWBLOOD)
		target:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have been frozen by " .. gm .. ".")
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You just froze " .. tname .. ".")
	end
	return true
end

statusTalk:groupType("gamemaster")
statusTalk:register()

-- ---------------------------------------------------------------------------
-- /crystal coin (GOD-only currency bag - remaps bag 8262 -> 10521)
-- ---------------------------------------------------------------------------
local crystalCoinTalk = TalkAction("/crystal coin")

function crystalCoinTalk.onSay(player, words, param)
	if not isStaff(player, ACCOUNT_TYPE_GOD) then
		player:sendTextMessage(MESSAGE_LOOK, "You do not have the required access.")
		return true
	end

	local bp = player:addItem(9604, 1)
	if bp then
		for _ = 1, 10 do
			bp:addItem(3043, 100)
			bp:addItem(6526, 100)
		end
	end
	player:sendTextMessage(MESSAGE_LOOK, "Here is your bag of Crystal and Madness Coins.")
	return true
end

crystalCoinTalk:separator(" ")
crystalCoinTalk:groupType("god")
crystalCoinTalk:register()

-- ---------------------------------------------------------------------------
-- /pvp <off|on|enforced> (alias: /mode) - GOD-only live world type toggle
-- ---------------------------------------------------------------------------
local WORLD_TYPE_LABELS = {
	[WORLD_TYPE_NO_PVP]       = "No-PvP",
	[WORLD_TYPE_PVP]          = "PvP",
	[WORLD_TYPE_PVP_ENFORCED] = "PvP-Enforced",
}

local WORLD_TYPE_ALIASES = {
	["off"]          = WORLD_TYPE_NO_PVP,
	["nopvp"]        = WORLD_TYPE_NO_PVP,
	["no-pvp"]       = WORLD_TYPE_NO_PVP,
	["optional"]     = WORLD_TYPE_NO_PVP,
	["1"]            = WORLD_TYPE_NO_PVP,
	["on"]           = WORLD_TYPE_PVP,
	["pvp"]          = WORLD_TYPE_PVP,
	["open"]         = WORLD_TYPE_PVP,
	["2"]            = WORLD_TYPE_PVP,
	["enforced"]     = WORLD_TYPE_PVP_ENFORCED,
	["pvp-enforced"] = WORLD_TYPE_PVP_ENFORCED,
	["pvpe"]         = WORLD_TYPE_PVP_ENFORCED,
	["hardcore"]     = WORLD_TYPE_PVP_ENFORCED,
	["3"]            = WORLD_TYPE_PVP_ENFORCED,
}

local pvpTalk = TalkAction("/pvp", "/mode")
pvpTalk:separator(" ")

function pvpTalk.onSay(player, words, param)
	if not isStaff(player, ACCOUNT_TYPE_GOD) then
		return true
	end

	local arg = param:trim():lower()
	if arg == "" then
		local current = WORLD_TYPE_LABELS[Game.getWorldType()] or "Unknown"
		player:sendTextMessage(
			MESSAGE_LOOK,
			"Current world type: " .. current .. ". Usage: /pvp off | on | enforced"
		)
		return true
	end

	local worldType = WORLD_TYPE_ALIASES[arg]
	if not worldType then
		player:sendCancelMessage("Invalid mode. Usage: /pvp off | on | enforced")
		return true
	end

	Game.setWorldType(worldType)
	local label = WORLD_TYPE_LABELS[worldType]
	Game.broadcastMessage("World type has been changed to " .. label .. ".", MESSAGE_EVENT_ADVANCE)
	player:sendTextMessage(MESSAGE_LOOK, "World type set to " .. label .. ".")
	return true
end

pvpTalk:groupType("god")
pvpTalk:register()

-- ---------------------------------------------------------------------------
-- GM Runes & Bot Check Items (2300 clean, 2299 destroy, 2355 & 4850 botcheck)
-- ---------------------------------------------------------------------------
local cleanRune = Action()
cleanRune:allowFarUse(true)

function cleanRune.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not player:getGroup():getAccess() then
		return false
	end
	if toPosition.x == CONTAINER_POSITION then
		player:sendCancelMessage("Sorry, not possible.")
		return true
	end

	local removed = 0
	for dx = -1, 1 do
		for dy = -1, 1 do
			local pos = Position(toPosition.x + dx, toPosition.y + dy, toPosition.z)
			local tile = Tile(pos)
			local tileRemoved = false
			if tile then
				local items = tile:getItems()
				if items then
					for _, tileItem in ipairs(items) do
						if tileItem:getType():isMovable() then
							tileItem:remove()
							removed = removed + 1
							tileRemoved = true
						end
					end
				end
			end
			pos:sendMagicEffect(tileRemoved and 4 or CONST_ME_POFF)
		end
	end

	if removed > 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Amount of removed items: " .. removed)
	end
	return true
end

cleanRune:id(3187)
cleanRune:register()

local destroyRune = Action()
destroyRune:allowFarUse(true)

function destroyRune.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not isStaff(player, ACCOUNT_TYPE_GAMEMASTER) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Only a GM can use this rune.")
		return true
	end
	if toPosition.x == CONTAINER_POSITION then
		player:sendCancelMessage("Sorry, not possible.")
		return true
	end
	local tile = Tile(toPosition)
	if tile then
		local topItem = tile:getTopDownItem() or tile:getTopTopItem()
		if topItem then
			topItem:remove(1)
			toPosition:sendMagicEffect(CONST_ME_POFF)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Removed the item.")
			return true
		end
	end
	player:sendCancelMessage("Nothing to remove there.")
	return true
end

destroyRune:id(3186)
destroyRune:register()

local botCheckMessages = {
	"Stop in the name of the law!!",
	"How are you?",
	"Whats up?",
	"Having fun?",
	"You there?",
	"Botting?",
}

local botCheckAction = Action()

function botCheckAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == 3242 then
		player:say(botCheckMessages[math.random(#botCheckMessages)], TALKTYPE_MONSTER_SAY)
	elseif item:getId() == 4839 then
		player:say("What does " .. math.random(50) .. " + " .. math.random(50) .. " =", TALKTYPE_MONSTER_SAY)
	end
	return true
end

botCheckAction:id(3242, 4839)
botCheckAction:register()
