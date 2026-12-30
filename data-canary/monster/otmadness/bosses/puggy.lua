local mType = Game.createMonsterType("Puggy")
local monster = {}
monster.description = "um puggy"
monster.experience = 5400
monster.outfit = {
	lookType = 32,
}

monster.health = 150
monster.maxHealth = 150
monster.race = "blood"
monster.corpse = 4020
monster.speed = 300

monster.bosstiary = {
	bossRaceId = 50116,
	bossRace = RARITY_BANE,
}
monster.manaCost = 60

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	canPushCreatures = true,
	targetDistance = 3,
	staticAttackChance = 90,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "Puggy Puggy!", yell = false },
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 100 },
	{ id = 3035, chance = 25000, maxCount = 3 },
	{ id = 3121, chance = 6667 },
	{ id = 3301, chance = 4000 },
	{ id = 2853, chance = 100000, child = { { id = 6499, chance = 1818, maxCount = 1 }, { id = 5944, chance = 1538, maxCount = 1 }, { id = 3450, chance = 500, maxCount = 3 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, skill = 10, attack = 16 },
}

monster.defenses = {
	defense = 15,
	armor = 15,
	{ name = "combat", type = COMBAT_HEALING, interval = 4000, chance = 30, minDamage = 5, maxDamage = 50, effect = CONST_ME_MAGIC_BLUE },
	{ name = "speed", interval = 2000, chance = 20, speed = 400, duration = 5000, effect = CONST_ME_MAGIC_RED },
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "lifedrain", combat = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
