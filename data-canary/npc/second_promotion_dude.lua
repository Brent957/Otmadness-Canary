-- OtMadness NPC: Second Promotion Dude (Canary NpcType)
local internalNpcName = "Second Promotion Dude"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 133,
	lookHead = 114,
	lookBody = 119,
	lookLegs = 132,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	if MsgContains(message, "second promotion") or MsgContains(message, "second promote") or MsgContains(message, "promotion") then
		npcHandler:setTopic(playerId, 1)
		npcHandler:say("Do you want to receive your second promotion? Say {yes} or {no}.", npc, creature)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		local vocId = player:getVocation():getId()
		if vocId > 8 then
			npcHandler:say("Sorry, you are already promoted a second time.", npc, creature)
		elseif vocId < 5 then
			npcHandler:say("Sorry, you need your first promotion before getting the second promotion.", npc, creature)
		elseif player:getLevel() < 100 then
			npcHandler:say("Sorry, you need level 100 to get the second promotion.", npc, creature)
		elseif not player:isPremium() then
			npcHandler:say("Sorry, you must be premium to get your second promotion.", npc, creature)
		else
			player:setVocation(Vocation(vocId + 4))
			npcHandler:say("You are now promoted a second time!", npc, creature)
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say("Come back when you are ready.", npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I can give you the {second promotion} if you finished the tutorial.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
