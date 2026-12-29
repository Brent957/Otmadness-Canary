-- OtMadness NPC: Johnny (Canary NpcType)
local internalNpcName = "Johnny"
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
	if MsgContains(message, "promotion") or MsgContains(message, "promote") then
		npcHandler:setTopic(playerId, 1)
		npcHandler:say("Do you want to buy your first promotion for 20,000 gold coins? Say {yes} or {no}.", npc, creature)
	elseif MsgContains(message, "premium") or MsgContains(message, "premmy") then
		npcHandler:setTopic(playerId, 2)
		npcHandler:say("Do you want to buy 7 days of premium for 7,000 gold coins? Say {yes} or {no}.", npc, creature)
	elseif MsgContains(message, "yes") then
		local topic = npcHandler:getTopic(playerId)
		if topic == 1 then
			npcHandler:setTopic(playerId, 0)
			local vocId = player:getVocation():getId()
			if vocId > 4 or vocId < 1 then
				npcHandler:say("Sorry, you are already promoted.", npc, creature)
			elseif player:getLevel() < 20 then
				npcHandler:say("Sorry, you need level 20 to buy promotion.", npc, creature)
			elseif not player:removeMoneyBank(20000) then
				npcHandler:say("Sorry, you do not have enough money.", npc, creature)
			else
				player:setVocation(Vocation(vocId + 4))
				npcHandler:say("You are now promoted!", npc, creature)
			end
		elseif topic == 2 then
			npcHandler:setTopic(playerId, 0)
			if not player:removeMoneyBank(7000) then
				npcHandler:say("Sorry, you do not have enough money.", npc, creature)
			else
				player:addPremiumDays(7)
				npcHandler:say("You have 7 days of premium more!", npc, creature)
			end
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) ~= 0 then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say("Maybe next time.", npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I sell {premium} and {promotion}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
