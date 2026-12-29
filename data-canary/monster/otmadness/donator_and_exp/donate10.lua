local mType = Game.createMonsterType("donate10")
local monster = {}
monster.description = "a Really Mean Fucking Squirrel"
monster.experience = 0
monster.outfit = {
	lookType = 274,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "blood"
monster.corpse = 276
monster.speed = 2000
monster.manaCost = 200
monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 25,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
	runHealth = 15,
}

monster.voices = {
	interval = 60000,
	chance = 0,
	{ text = "ChChCh", yell = false },
}

monster.loot = {
	{ id = 836, chance = 100000, maxCount = 100 },
}

monster.attacks = {
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
}

monster.defenses = {
	defense = 45,
	armor = 40,
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
