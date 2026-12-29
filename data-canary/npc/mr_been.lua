-- OtMadness NPC: Mr Been (Canary NpcType)
local internalNpcName = "Mr Been"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 267,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

local LIFEGUARDS = {
	["Mr Been"] = { swim = Position(1260, 942, 7), exit = Position(1252, 942, 7) },
	["Albert"]  = { swim = Position(1262, 956, 7), exit = Position(1255, 956, 7) },
	["Could"]   = { swim = Position(1263, 972, 7), exit = Position(1256, 972, 7) },
	["Dimitri"] = { swim = Position(1257, 989, 7), exit = Position(1250, 989, 7) },
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local cfg = LIFEGUARDS[npc:getName()]
	if not cfg then
		return true
	end
	if MsgContains(message, "swim") then
		player:teleportTo(cfg.swim)
		cfg.swim:sendMagicEffect(CONST_ME_TELEPORT)
		npcHandler:removeInteraction(npc, creature)
	elseif MsgContains(message, "exit") then
		player:teleportTo(cfg.exit)
		cfg.exit:sendMagicEffect(CONST_ME_TELEPORT)
		npcHandler:removeInteraction(npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I am the lake lifeguard. Say {swim} to enter the lake or {exit} to leave.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
