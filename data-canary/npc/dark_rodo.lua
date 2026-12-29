-- OtMadness NPC: Dark Rodo (Canary NpcType)
local internalNpcName = "Dark Rodo"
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
	lookHead = 78,
	lookBody = 71,
	lookLegs = 82,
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

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I sell runes, wands, and rods. Say {trade} to see my offers!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "blank rune", clientId = 3147, buy = 5 },
	{ itemName = "heavy magic missile rune", clientId = 3198, buy = 10 },
	{ itemName = "ultimate healing rune", clientId = 3160, buy = 15 },
	{ itemName = "great fireball rune", clientId = 3191, buy = 20 },
	{ itemName = "explosion rune", clientId = 3200, buy = 12 },
	{ itemName = "sudden death rune", clientId = 3155, buy = 15 },
	{ itemName = "caveman wand", clientId = 3074, buy = 1 },
	{ itemName = "Xen-Staff", clientId = 3075, buy = 1000 },
	{ itemName = "Legendary Oblivion-Wand of ZOMGNAOWAI", clientId = 3072, buy = 5000 },
	{ itemName = "wand of cosmic energy", clientId = 3073, buy = 10000 },
	{ itemName = "wand of inferno", clientId = 3071, buy = 15000 },
	{ itemName = "Xen-Rod", clientId = 3066, buy = 1 },
	{ itemName = "moonlight rod", clientId = 3070, buy = 1000 },
	{ itemName = "necrotic rod", clientId = 3069, buy = 5000 },
	{ itemName = "dragon slayers staff", clientId = 3065, buy = 10000 },
	{ itemName = "ice kings staff", clientId = 3067, buy = 15000 },
	{ itemName = "health potion", clientId = 266, buy = 45 },
	{ itemName = "mana potion", clientId = 268, buy = 50 },
	{ itemName = "strong health potion", clientId = 236, buy = 100 },
	{ itemName = "strong mana potion", clientId = 237, buy = 80 },
	{ itemName = "great health potion", clientId = 239, buy = 190 },
	{ itemName = "great mana potion", clientId = 238, buy = 120 },
	{ itemName = "beastslayer axe", clientId = 3344, buy = 5000000 },
}

npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_TRADE, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
