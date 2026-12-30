local mType = Game.createMonsterType("Bone Beast")
local monster = {}
monster.description = "a bone beast"
monster.experience = 580
monster.outfit = {
	lookType = 101,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 515
monster.maxHealth = 515
monster.race = "undead"
monster.corpse = 4212
monster.speed = 220

monster.raceId = 50003
monster.Bestiary = {
	class = "Undead",
	race = BESTY_RACE_UNDEAD,
	toKill = 250,
	FirstUnlock = 10,
	SecondUnlock = 100,
	CharmsPoints = 15,
	Stars = 1,
	Occurrence = 0,
	Locations = "OtMadness Crypts.",
}

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Knooorrr!", yell = false },
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 20 },
	{ id = 3114, chance = 20000, maxCount = 2 },
	{ id = 3116, chance = 33333 },
	{ id = 3357, chance = 2500 },
	{ id = 5925, chance = 8000 },
	{ id = 2853, chance = 100000, child = { { id = 3441, chance = 2000 }, { id = 3031, chance = 50000, maxCount = 10 }, { id = 3338, chance = 1666 }, { id = 3337, chance = 10000 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = 0, maxDamage = -160 },
	{ name = "berserk", interval = 3049, chance = 45, minDamage = -100, maxDamage = -200 },
}

monster.defenses = {
	defense = 36,
	armor = 34,
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
