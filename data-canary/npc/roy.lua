-- OtMadness NPC: Roy (Canary NpcType)
local internalNpcName = "Roy"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 151,
	lookHead = 114,
	lookBody = 1,
	lookLegs = 1,
	lookFeet = 76,
	lookAddons = 1,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	if MsgContains(message, "soft boot") or MsgContains(message, "repair") then
		npcHandler:setTopic(playerId, 1)
		npcHandler:say("Would you like me to fix your worn soft boots? It will cost 10,000 gold (100 platinum coins). Say {yes} or {no}.", npc, creature)
	elseif MsgContains(message, "specialised") or MsgContains(message, "boot") then
		npcHandler:say("My father was a great blacksmith and taught me how to fix {soft boots}. Would you like me to repair your worn soft boots?", npc, creature)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		if player:getItemCount(3123) < 1 then
			npcHandler:say("Sorry, you don't have worn soft boots.", npc, creature)
		elseif not player:removeMoneyBank(10000) then
			npcHandler:say("Sorry, you don't have enough money (10,000 gold).", npc, creature)
		else
			player:removeItem(3123, 1)
			player:addItem(3549, 1)
			npcHandler:say("Here you are! Your soft boots are as good as new.", npc, creature)
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say("Ok then.", npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I am specialised in boots. Ask me about {soft boots} if you need them repaired.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
