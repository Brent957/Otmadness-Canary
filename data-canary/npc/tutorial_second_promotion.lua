-- OtMadness NPC: Tutorial Second Promotion (Canary NpcType)
local internalNpcName = "Tutorial Second Promotion"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 129,
	lookHead = 114,
	lookBody = 119,
	lookLegs = 114,
	lookFeet = 114,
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

local ROUTES = {
	["Timral"] = {
		keyword = "mystic island",
		pos = Position(1447, 1504, 7),
		cost = 50,
		premium = true,
		level = 1,
		prompt = "Do you want to sail to Mystic Island for 50 gold? Say {yes} or {no}.",
	},
	["Nimral"] = {
		keyword = "enigma city",
		pos = Position(942, 978, 6),
		cost = 50,
		premium = true,
		level = 1,
		prompt = "Do you want to sail to Enigma City for 50 gold? Say {yes} or {no}.",
	},
	["Tutorial Second Promotion"] = {
		keyword = "tutorial",
		pos = Position(1380, 1632, 10),
		cost = 1000000,
		premium = true,
		level = 100,
		prompt = "Do you want to enter the tutorial promotion area for 1,000,000 gold? Say {yes} or {no}.",
	},
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	local route = ROUTES[npc:getName()]
	if not route then
		return true
	end
	if MsgContains(message, route.keyword) then
		npcHandler:setTopic(playerId, 1)
		npcHandler:say(route.prompt, npc, creature)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		if route.premium and not player:isPremium() then
			npcHandler:say("Sorry, only premium players can travel there.", npc, creature)
		elseif player:getLevel() < route.level then
			npcHandler:say("Sorry, you need level " .. route.level .. " to travel there.", npc, creature)
		elseif not player:removeMoneyBank(route.cost) then
			npcHandler:say("Sorry, you don't have enough money.", npc, creature)
		else
			player:teleportTo(route.pos)
			route.pos:sendMagicEffect(CONST_ME_TELEPORT)
			npcHandler:say("Have a safe trip!", npc, creature)
			npcHandler:removeInteraction(npc, creature)
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say("Maybe next time.", npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I can take you to the {tutorial} promotion area for 1,000,000 gold coins.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
