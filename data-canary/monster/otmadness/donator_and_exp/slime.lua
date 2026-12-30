local mType = Game.createMonsterType("Slime")
local monster = {}
monster.description = "a slime"
monster.experience = 160
monster.outfit = {
	lookType = 19,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 2000000
monster.maxHealth = 2000000
monster.race = "venom"
monster.corpse = 6552
monster.speed = 120

monster.raceId = 50045
monster.Bestiary = {
	class = "Slime",
	race = BESTY_RACE_SLIME,
	toKill = 500,
	FirstUnlock = 25,
	SecondUnlock = 250,
	CharmsPoints = 25,
	Stars = 2,
	Occurrence = 0,
	Locations = "OtMadness Custom Spawns.",
}

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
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
	{ text = "Blubb", yell = false },
}

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "slime", chance = 50, interval = 3000 },
	},
}

monster.loot = {
	{ id = 6549, chance = 50000 },
	{ id = 6087, chance = 5839 },
	{ id = 3282, chance = 8367 },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -27000000, maxDamage = -75000000 },
}

monster.defenses = {
	defense = 5,
	armor = 4,
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
