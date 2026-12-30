local mType = Game.createMonsterType("ancient dragon")
local monster = {}
monster.description = "an ancient dragon"
monster.experience = 150400
monster.outfit = {
	lookType = 231,
}

monster.health = 200000
monster.maxHealth = 200000
monster.race = "undead"
monster.corpse = 6305
monster.speed = 300

monster.raceId = 50001
monster.Bestiary = {
	class = "Dragon",
	race = BESTY_RACE_DRAGON,
	toKill = 500,
	FirstUnlock = 25,
	SecondUnlock = 250,
	CharmsPoints = 25,
	Stars = 2,
	Occurrence = 0,
	Locations = "OtMadness Dragon Lairs.",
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
	{ id = 3043, chance = 100000, maxCount = 50 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 25 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, skill = 160, attack = 250 },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 1000, chance = 10, minDamage = -2000, maxDamage = -6000, range = 7, radius = 4, target = true, effect = CONST_ME_DRAWBLOOD, shootEffect = CONST_ANI_FIRE },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 3000, chance = 17, minDamage = -8000, maxDamage = -15000, length = 8, spread = 3, effect = CONST_ME_FIREAREA },
	{ name = "combat", type = COMBAT_EARTHDAMAGE, interval = 2000, chance = 12, minDamage = -1000, maxDamage = -4000, length = 8, spread = 3, effect = CONST_ME_POISONAREA },
	{ name = "combat", type = COMBAT_LIFEDRAIN, interval = 2000, chance = 10, minDamage = -8000, maxDamage = -10000, radius = 6, effect = CONST_ME_POFF },
	{ name = "combat", type = COMBAT_LIFEDRAIN, interval = 3000, chance = 25, minDamage = -800, maxDamage = -1500, range = 7, effect = CONST_ME_MAGIC_RED },
}

monster.defenses = {
	defense = 15,
	armor = 15,
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
	{ type = "earth", combat = true, condition = true },
}

mType:register(monster)
