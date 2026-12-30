local mType = Game.createMonsterType("black ranger")
local monster = {}
monster.description = "a black ranger"
monster.experience = 3008580000
monster.outfit = {
	lookType = 152,
	lookHead = 114,
	lookBody = 114,
	lookLegs = 114,
	lookFeet = 114,
	lookAddons = 1,
}

monster.health = 8000000
monster.maxHealth = 8000000
monster.race = "blood"
monster.corpse = 4311
monster.speed = 800

monster.raceId = 50046
monster.Bestiary = {
	class = "Human",
	race = BESTY_RACE_HUMAN,
	toKill = 1000,
	FirstUnlock = 50,
	SecondUnlock = 500,
	CharmsPoints = 50,
	Stars = 3,
	Occurrence = 0,
	Locations = "OtMadness Power Rangers Grounds.",
}

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 40,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "You are on my deathlist!", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 100 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -500000, maxDamage = -1000000 },
	{ name = "throwing star", interval = 1000, chance = 100, minDamage = -200000, maxDamage = -400000 },
}

monster.defenses = {
	defense = 23,
	armor = 21,
	{ name = "haste", interval = 3000, chance = 10 },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
