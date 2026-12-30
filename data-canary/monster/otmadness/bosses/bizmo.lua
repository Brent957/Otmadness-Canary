local mType = Game.createMonsterType("bizmo")
local monster = {}
monster.description = "bizmo"
monster.experience = 3080000
monster.outfit = {
	lookType = 231,
}

monster.health = 250000
monster.maxHealth = 250000
monster.race = "undead"
monster.corpse = 6305
monster.speed = 300

monster.bosstiary = {
	bossRaceId = 50103,
	bossRace = RARITY_BANE,
}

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
	targetDistance = 1,
	staticAttackChance = 90,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "FEEEED MY ETERNAL HUNGER!", yell = false },
}

monster.loot = {
	{ id = 3419, chance = 20000 },
	{ id = 3385, chance = 20000 },
	{ id = 3381, chance = 20000 },
	{ id = 3382, chance = 20000 },
	{ id = 3550, chance = 20000 },
	{ id = 3091, chance = 20000 },
	{ id = 3024, chance = 20000 },
	{ id = 7429, chance = 20000 },
	{ id = 7431, chance = 20000 },
	{ id = 3280, chance = 20000 },
	{ id = 7456, chance = 20000 },
	{ id = 7363, chance = 15000 },
	{ id = 7343, chance = 100000, child = { { id = 3043, chance = 75000, maxCount = 50 } } },
}

monster.attacks = {
	{ name = "melee", interval = 1000, minDamage = -8000, maxDamage = -11000 },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 1000, chance = 10, minDamage = -2000, maxDamage = -6000, range = 7, radius = 4, target = true, effect = CONST_ME_DRAWBLOOD, shootEffect = CONST_ANI_FIRE },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 3000, chance = 100, minDamage = -8000, maxDamage = -15000, length = 8, spread = 3, effect = CONST_ME_FIREAREA },
	{ name = "combat", type = COMBAT_EARTHDAMAGE, interval = 2000, chance = 12, minDamage = -1000, maxDamage = -4000, length = 8, spread = 3, effect = CONST_ME_POISONAREA },
	{ name = "combat", type = COMBAT_LIFEDRAIN, interval = 2000, chance = 10, minDamage = -8000, maxDamage = -10000, radius = 6, effect = CONST_ME_POFF },
	{ name = "combat", type = COMBAT_LIFEDRAIN, interval = 3000, chance = 25, minDamage = -800, maxDamage = -1500, range = 7, effect = CONST_ME_MAGIC_RED },
}

monster.defenses = {
	defense = 15,
	armor = 15,
	{ name = "combat", type = COMBAT_HEALING, interval = 3000, chance = 100, minDamage = 50000, maxDamage = 100000, effect = CONST_ME_MAGIC_BLUE },
}

monster.immunities = {
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
