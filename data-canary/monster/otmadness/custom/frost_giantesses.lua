local mType = Game.createMonsterType("Frost Giantesses")
local monster = {}
monster.description = "a frost giantess"
monster.experience = 150
monster.outfit = {
	lookType = 265,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 275
monster.maxHealth = 275
monster.race = "blood"
monster.corpse = 7330
monster.speed = 195

monster.raceId = 50020
monster.Bestiary = {
	class = "Giant",
	race = BESTY_RACE_GIANT,
	toKill = 250,
	FirstUnlock = 10,
	SecondUnlock = 100,
	CharmsPoints = 15,
	Stars = 1,
	Occurrence = 0,
	Locations = "OtMadness Ice Quest & Frost Grounds.",
}
monster.manaCost = 490

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = true,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 50,
	targetDistance = 7,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Ymirs Mjalle!", yell = false },
	{ text = "No run so much, must stay fat!", yell = false },
	{ text = "Horre, Sjan Flan!", yell = false },
	{ text = "Damned fast food.", yell = false },
	{ text = "Come kiss the cook!", yell = false },
}

monster.loot = {
	{ id = 819, chance = 3333 },
	{ id = 3031, chance = 100000, maxCount = 10 },
	{ id = 3294, chance = 25000 },
	{ id = 3269, chance = 1955 },
	{ id = 3093, chance = 2055 },
	{ id = 3410, chance = 5333 },
	{ id = 7290, chance = 4444 },
	{ id = 3384, chance = 2777 },
	{ id = 3577, chance = 33333, maxCount = 2 },
	{ id = 2853, chance = 100000, child = { { id = 3413, chance = 2500 }, { id = 7441, chance = 3444 }, { id = 3582, chance = 33333, maxCount = 2 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -14, maxDamage = -100 },
}

monster.defenses = {
	defense = 23,
	armor = 22,
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
