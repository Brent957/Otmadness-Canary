-- OtMadness NPC: Maya (Canary NpcType)
local internalNpcName = "Maya"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 142,
	lookHead = 79,
	lookBody = 118,
	lookLegs = 115,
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

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I buy and sell bows, crossbows, arrows, bolts, and spears. Say {trade}!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "crossbow", clientId = 3349, buy = 360, sell = 150 },
	{ itemName = "bow", clientId = 3350, buy = 200, sell = 130 },
	{ itemName = "spear", clientId = 3277, buy = 20 },
	{ itemName = "mad bolt", clientId = 3450, buy = 200, sell = 100 },
	{ itemName = "burst arrow", clientId = 3449, buy = 56, sell = 28 },
	{ itemName = "poison arrow", clientId = 3448, buy = 18, sell = 9 },
	{ itemName = "caveman bolt", clientId = 3446, buy = 3, sell = 1 },
	{ itemName = "bling bling arrow", clientId = 3447, buy = 2, sell = 1 },
	{ itemName = "kings bolt", clientId = 7363, sell = 2500000 },
	{ itemName = "dragon slayers bolt", clientId = 6528, sell = 5000000 },
	{ itemName = "gladiators arrow", clientId = 7364, sell = 15000000 },
	{ itemName = "demon slayers arrow", clientId = 763, sell = 25000000 },
	{ itemName = "lightning lords arrow", clientId = 761, sell = 35000000 },
	{ itemName = "assassins arrow", clientId = 774, sell = 40000000 },
	{ itemName = "ice kings arrow", clientId = 762, sell = 45000000 },
	{ itemName = "inferno arrow", clientId = 7365, sell = 50000000 },
	{ itemName = "archmages arrow", clientId = 3239, sell = 100000000 },
	{ itemName = "artemis arrow", clientId = 8026, sell = 150000000 },
	{ itemName = "Xen-Spear", clientId = 7378, sell = 100000000 },
	{ itemName = "SleepLess Spear", clientId = 7367, sell = 50000000 },
}

npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_TRADE, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
