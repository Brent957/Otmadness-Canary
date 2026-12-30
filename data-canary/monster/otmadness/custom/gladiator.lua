local mType = Game.createMonsterType("Gladiator")
local monster = {}
monster.description = "a gladiator"
monster.experience = 4580000
monster.outfit = {
	lookType = 59,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 550000
monster.maxHealth = 550000
monster.race = "blood"
monster.corpse = 4119
monster.speed = 230

monster.raceId = 50022
monster.Bestiary = {
	class = "Human",
	race = BESTY_RACE_HUMAN,
	toKill = 500,
	FirstUnlock = 25,
	SecondUnlock = 250,
	CharmsPoints = 25,
	Stars = 2,
	Occurrence = 0,
	Locations = "OtMadness Arena & Hunting Grounds.",
}
monster.manaCost = 640

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = true,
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
	{ text = "Ulderek Futgyr Human!", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 20 },
	{ id = 2853, chance = 100000, child = {
		{ id = 3043, chance = 100000, maxCount = 25 },
	} },
}

monster.attacks = {
	{ name = "melee", interval = 500, chance = 100, minDamage = -40500, maxDamage = -50500 },
	{ name = "combat", interval = 1000, chance = 100, type = COMBAT_PHYSICALDAMAGE, minDamage = -20500, maxDamage = -25500, range = 7, shootEffect = CONST_ANI_THROWINGKNIFE, target = true },
}

monster.defenses = {
	defense = 38,
	armor = 37,
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
