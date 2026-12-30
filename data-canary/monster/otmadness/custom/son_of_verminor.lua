local mType = Game.createMonsterType("Son of Verminor")
local monster = {}
monster.description = "a son of verminor"
monster.experience = 2660
monster.outfit = {
	lookType = 19,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 200000000
monster.maxHealth = 200000000
monster.race = "venom"
monster.corpse = 2856
monster.speed = 140

monster.raceId = 50038
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 1500,
	FirstUnlock = 75,
	SecondUnlock = 750,
	CharmsPoints = 75,
	Stars = 4,
	Occurrence = 1,
	Locations = "OtMadness Verminor Lair.",
}
monster.manaCost = 0

monster.changeTarget = { interval = 2000, chance = 5 }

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
	staticAttackChance = 50,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Blubb", yell = false },
}

monster.attacks = {
	{ name = "hell2", interval = 30000, chance = 100, minDamage = -999999999, maxDamage = -999999999, range = 7 },
}

monster.defenses = {
	defense = 5,
	armor = 4,
}

monster.immunities = {
	{ type = "fire", combat = true },
	{ type = "earth", combat = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
