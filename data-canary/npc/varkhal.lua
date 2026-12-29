-- OtMadness NPC: Varkhal (Canary NpcType)
local internalNpcName = "Varkhal"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 134,
	lookHead = 78,
	lookBody = 88,
	lookLegs = 0,
	lookFeet = 88,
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

local CLASSIC_MALE_OUTFITS = { 128, 129, 130, 131, 132, 133, 134, 143, 144, 145, 146, 151, 152, 153, 154, 251, 268, 273, 278, 289 }
local CLASSIC_FEMALE_OUTFITS = { 136, 137, 138, 139, 140, 141, 142, 147, 148, 149, 150, 155, 156, 157, 158, 252, 269, 270, 279, 288 }

local function grantClassicAddon(player, addonFlag)
	local list = (player:getSex() == PLAYERSEX_FEMALE) and CLASSIC_FEMALE_OUTFITS or CLASSIC_MALE_OUTFITS
	for _, lookType in ipairs(list) do
		player:addOutfitAddon(lookType, addonFlag)
	end
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	if MsgContains(message, "first addon") then
		npcHandler:setTopic(playerId, 1)
		npcHandler:say("Do you want to buy the first addon for 5,000 gold coins?", npc, creature)
	elseif MsgContains(message, "second addon") then
		npcHandler:setTopic(playerId, 2)
		npcHandler:say("Do you want to buy the second addon for 10,000 gold coins?", npc, creature)
	elseif MsgContains(message, "yes") then
		local topic = npcHandler:getTopic(playerId)
		if topic == 1 then
			npcHandler:setTopic(playerId, 0)
			if player:removeMoneyBank(5000) then
				grantClassicAddon(player, 1)
				npcHandler:say("Here is your first addon!", npc, creature)
			else
				npcHandler:say("Sorry, you don't have enough money.", npc, creature)
			end
		elseif topic == 2 then
			npcHandler:setTopic(playerId, 0)
			if player:removeMoneyBank(10000) then
				grantClassicAddon(player, 2)
				npcHandler:say("Here is your second addon!", npc, creature)
			else
				npcHandler:say("Sorry, you don't have enough money.", npc, creature)
			end
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) ~= 0 then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say("Okay then.", npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I sell the {first addon} for 5k and the {second addon} for 10k.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
