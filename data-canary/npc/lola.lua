-- OtMadness NPC: Lola (Canary NpcType)
local internalNpcName = "Lola"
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
	lookHead = 114,
	lookBody = 0,
	lookLegs = 95,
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

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I sell chairs, tables, plants, containers, pillows, and tapestries for 500gp each. Say {trade}!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "red cushioned chair kit", clientId = 2775, buy = 500 },
	{ itemName = "green cushioned chair kit", clientId = 2776, buy = 500 },
	{ itemName = "wooden chair kit", clientId = 2777, buy = 500 },
	{ itemName = "rocking chair kit", clientId = 2778, buy = 500 },
	{ itemName = "sofa chair kit", clientId = 2779, buy = 500 },
	{ itemName = "tusk chair kit", clientId = 2780, buy = 500 },
	{ itemName = "christmas tree package", clientId = 2783, buy = 500 },
	{ itemName = "snowman package", clientId = 2784, buy = 500 },
	{ itemName = "big table kit", clientId = 2785, buy = 500 },
	{ itemName = "stone table kit", clientId = 2786, buy = 500 },
	{ itemName = "tusk table kit", clientId = 2787, buy = 500 },
	{ itemName = "bamboo table kit", clientId = 2788, buy = 500 },
	{ itemName = "barrel kit", clientId = 2793, buy = 500 },
	{ itemName = "knight statue kit", clientId = 2802, buy = 500 },
	{ itemName = "minotaur statue kit", clientId = 2803, buy = 500 },
	{ itemName = "large amphora kit", clientId = 2805, buy = 500 },
	{ itemName = "unknown kit", clientId = 2812, buy = 500 },
	{ itemName = "bamboo drawer kit", clientId = 2795, buy = 500 },
	{ itemName = "coal basin kit", clientId = 2806, buy = 500 },
	{ itemName = "harp kit", clientId = 2808, buy = 500 },
	{ itemName = "trunk chair kit", clientId = 2809, buy = 500 },
	{ itemName = "drawer kit", clientId = 2789, buy = 500 },
	{ itemName = "small table kit", clientId = 2782, buy = 500 },
	{ itemName = "trough kit", clientId = 2792, buy = 500 },
	{ itemName = "locker kit", clientId = 2791, buy = 500 },
	{ itemName = "rocking horse kit", clientId = 2800, buy = 500 },
	{ itemName = "pendulum clock kit", clientId = 2801, buy = 500 },
	{ itemName = "piano kit", clientId = 2807, buy = 500 },
	{ itemName = "indoor plant kit", clientId = 2811, buy = 500 },
	{ itemName = "blue tapestry", clientId = 2659, buy = 500 },
	{ itemName = "green tapestry", clientId = 2647, buy = 500 },
	{ itemName = "orange tapestry", clientId = 2653, buy = 500 },
	{ itemName = "purple tapestry", clientId = 2644, buy = 500 },
	{ itemName = "red tapestry", clientId = 2656, buy = 500 },
	{ itemName = "white tapestry", clientId = 2667, buy = 500 },
	{ itemName = "yellow tapestry", clientId = 2650, buy = 500 },
	{ itemName = "small purple pillow", clientId = 2386, buy = 500 },
	{ itemName = "small green pillow", clientId = 2387, buy = 500 },
	{ itemName = "small red pillow", clientId = 2388, buy = 500 },
	{ itemName = "small blue pillow", clientId = 2389, buy = 500 },
	{ itemName = "small orange pillow", clientId = 2390, buy = 500 },
	{ itemName = "small turquoise pillow", clientId = 2391, buy = 500 },
	{ itemName = "small white pillow", clientId = 2392, buy = 500 },
	{ itemName = "heart pillow", clientId = 2393, buy = 500 },
	{ itemName = "blue pillow", clientId = 2394, buy = 500 },
	{ itemName = "red pillow", clientId = 2395, buy = 500 },
	{ itemName = "green pillow", clientId = 2396, buy = 500 },
	{ itemName = "yellow pillow", clientId = 900, buy = 500 },
	{ itemName = "round blue pillow", clientId = 2398, buy = 500 },
	{ itemName = "round red pillow", clientId = 2399, buy = 500 },
	{ itemName = "round purple pillow", clientId = 2400, buy = 500 },
	{ itemName = "round turquoise pillow", clientId = 2401, buy = 500 },
}

npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_TRADE, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
