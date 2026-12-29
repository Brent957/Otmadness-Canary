-- OtMadness NPC: Bar Dude (Canary NpcType)
local internalNpcName = "Bar Dude"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 128,
	lookHead = 20,
	lookBody = 100,
	lookLegs = 50,
	lookFeet = 99,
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

local drinks = {
	{ words = { "lemonade", "lemondrink" }, fluid = 5,  label = "lemonade" },
	{ words = { "juice", "fruit juice" },   fluid = 21, label = "fruit juice" },
	{ words = { "beer" },                   fluid = 3,  label = "beer" },
	{ words = { "milk" },                   fluid = 6,  label = "milk" },
	{ words = { "coconut" },                fluid = 14, label = "coconut milk" },
	{ words = { "wine" },                   fluid = 15, label = "wine" },
	{ words = { "rum" },                    fluid = 27, label = "rum" },
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	for _, d in ipairs(drinks) do
		for _, w in ipairs(d.words) do
			if MsgContains(message, w) then
				if player:removeMoneyBank(10) then
					player:addItem(110, d.fluid)
					npcHandler:say("Here is your " .. d.label .. "!", npc, creature)
				else
					npcHandler:say("You do not have enough money.", npc, creature)
				end
				return true
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|. I'm the bar guy! Ask me for {beer}, {wine}, {rum}, {lemonade}, {milk}, {coconut}, or {juice} (10gp each).")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "vial", clientId = 110, buy = 10 },
}

npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_TRADE, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
