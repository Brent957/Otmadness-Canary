local mType = Game.createMonsterType("Decaying Abomination")
local monster = {}
monster.description = "a Decaying Abomination"
monster.experience = 27008580000
monster.outfit = {
	lookType = 256,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
}

monster.health = 150000000
monster.maxHealth = 150000000
monster.race = "blood"
monster.corpse = 7256
monster.speed = 1070

monster.raceId = 50008
monster.Bestiary = {
	class = "Undead",
	race = BESTY_RACE_UNDEAD,
	toKill = 1500,
	FirstUnlock = 75,
	SecondUnlock = 750,
	CharmsPoints = 75,
	Stars = 4,
	Occurrence = 1,
	Locations = "OtMadness Endgame Crypts.",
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
	{ text = "GROOOUUURRRR!", yell = false },
	{ text = "AARRRHHHHG.. YOU WILL MINE!", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 100 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -4700000, maxDamage = -4900000 },
	{ name = "large rock", interval = 1000, chance = 90, minDamage = -3600000, maxDamage = -4600000 },
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{ name = "light healing", interval = 5000, chance = 80, minDamage = 40, maxDamage = 85 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
