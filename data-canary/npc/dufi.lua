-- OtMadness NPC: Dufi (Canary NpcType)
local internalNpcName = "Dufi"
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
	lookHead = 130,
	lookBody = 112,
	lookLegs = 112,
	lookFeet = 76,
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

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I buy and sell amulets, AOLs, and scarfs. Say {trade} to see my offers.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "amulet of loss", clientId = 3021, buy = 10000, sell = 5000 },
	{ itemName = "amulet of loss", clientId = 3057, buy = 10000, sell = 5000 },
	{ itemName = "scarf", clientId = 3572, buy = 1000 },
	{ itemName = "mad amulet", clientId = 3012, sell = 500000 },
	{ itemName = "kings amulet", clientId = 3024, sell = 2500000 },
	{ itemName = "dragon slayers amulet", clientId = 3085, sell = 5000000 },
	{ itemName = "bling bling amulet", clientId = 3013, sell = 15000000 },
	{ itemName = "gladiators amulet", clientId = 3014, sell = 20000000 },
	{ itemName = "demon slayers amulet", clientId = 3081, sell = 30000000 },
	{ itemName = "lightning lords amulet", clientId = 816, sell = 35000000 },
	{ itemName = "assassins amulet", clientId = 814, sell = 40000000 },
	{ itemName = "ice kings amulet", clientId = 815, sell = 45000000 },
	{ itemName = "inferno amulet", clientId = 817, sell = 50000000 },
	{ itemName = "archmages amulet", clientId = 3082, sell = 250000000 },
	{ itemName = "dont fuck with this amulet", clientId = 3055, sell = 50000000 },
	{ itemName = "broken amulet", clientId = 3080, sell = 100000000 },
	{ itemName = "Tina's Ruby Necklace", clientId = 3016, sell = 100000000 },
	{ itemName = "Legendary Chain-Link Necklace of ZOMGNAOWAI", clientId = 3019, sell = 100000000 },
	{ itemName = "The Great Mootoo's Medal Of Honor", clientId = 11468, sell = 100000000 },
}

npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_TRADE, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
