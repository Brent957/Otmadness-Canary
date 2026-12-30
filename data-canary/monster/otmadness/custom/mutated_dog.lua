local mType = Game.createMonsterType("Mutated Dog")
local monster = {}
monster.description = "a Mutated Dog"
monster.experience = 27008580000
monster.outfit = {
	lookType = 245,
}

monster.health = 90000000
monster.maxHealth = 90000000
monster.race = "blood"
monster.corpse = 6339
monster.speed = 1070

monster.raceId = 50033
monster.Bestiary = {
	class = "Mammal",
	race = BESTY_RACE_MAMMAL,
	toKill = 1000,
	FirstUnlock = 50,
	SecondUnlock = 500,
	CharmsPoints = 50,
	Stars = 3,
	Occurrence = 0,
	Locations = "OtMadness Hunting Grounds.",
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
	{ text = "Close your eyes... I want to show you something!", yell = false },
	{ text = "I will haunt you forever!", yell = false },
	{ text = "I will make you scream!", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 100 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -2700000, maxDamage = -2900000 },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 1000, chance = 34, minDamage = -3400000, maxDamage = -3600000, range = 7, target = true, shootEffect = CONST_ANI_FIRE },
	{ name = "drunk", interval = 1000, chance = 20, range = 7, duration = 10000, drunkenness = 25, shootEffect = CONST_ANI_ENERGY },
}

monster.defenses = {
	defense = 20,
	armor = 25,
	{ name = "combat", type = COMBAT_HEALING, interval = 1000, chance = 50, minDamage = 75, maxDamage = 125, effect = CONST_ME_MAGIC_BLUE },
	{ name = "speed", interval = 10000, chance = 1, speed = 310, duration = 20000, effect = CONST_ME_MAGIC_RED },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
