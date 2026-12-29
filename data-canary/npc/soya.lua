-- OtMadness NPC: Soya (Canary NpcType)
local internalNpcName = "Soya"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 139,
	lookHead = 132,
	lookBody = 79,
	lookLegs = 97,
	lookFeet = 132,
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
	if MsgContains(message, "kings helmet") or MsgContains(message, "kings") then
		if player:removeItem(3385, 1) then
			player:addItem(6526, 5)
			npcHandler:say("Thanks! Here are your 5 madness coins for that Kings Helmet.", npc, creature)
		else
			npcHandler:say("You do not have a Kings Helmet to sell.", npc, creature)
		end
		return true
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "Hello |PLAYERNAME|! I buy {kings helmet} for 5 madness coins, or say {trade} to sell loot, amulets, bolts, and arrows.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye, |PLAYERNAME|.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "kings helmet", clientId = 3385, sell = 5000000 },
	{ itemName = "kings armor", clientId = 3381, sell = 5000000 },
	{ itemName = "kings legs", clientId = 3382, sell = 5000000 },
	{ itemName = "kings shield", clientId = 3419, sell = 5000000 },
	{ itemName = "amulet of loss", clientId = 3057, sell = 5000 },
	{ itemName = "amulet of loss", clientId = 3021, sell = 5000 },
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
	{ itemName = "caveman bolt", clientId = 3446, sell = 1 },
	{ itemName = "bling bling arrow", clientId = 3447, sell = 1 },
	{ itemName = "poison arrow", clientId = 3448, sell = 9 },
	{ itemName = "burst arrow", clientId = 3449, sell = 28 },
	{ itemName = "mad bolt", clientId = 3450, sell = 100 },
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
