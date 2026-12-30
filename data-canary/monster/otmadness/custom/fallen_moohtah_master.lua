local mType = Game.createMonsterType("fallen moohtah master")
local monster = {}
monster.description = "Fallen MoohTah Master"
monster.experience = 4400
monster.outfit = {
	lookType = 29,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 8000
monster.maxHealth = 8000
monster.race = "blood"
monster.corpse = 7530
monster.speed = 290

monster.raceId = 50016
monster.Bestiary = {
	class = "Humanoid",
	race = BESTY_RACE_HUMANOID,
	toKill = 250,
	FirstUnlock = 10,
	SecondUnlock = 100,
	CharmsPoints = 15,
	Stars = 1,
	Occurrence = 0,
	Locations = "OtMadness Hunting Grounds.",
}
monster.manaCost = 5550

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
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 20 },
	{ id = 3577, chance = 70000, maxCount = 3 },
	{ id = 3275, chance = 5000 },
	{ id = 3559, chance = 10000 },
	{ id = 2853, chance = 100000, child = { { id = 3274, chance = 6666 }, { id = 3483, chance = 5000 }, { id = 3558, chance = 5000 }, { id = 3352, chance = 10000 }, { id = 3359, chance = 2500 }, { id = 3413, chance = 10000 }, { id = 5878, chance = 8000 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -40, maxDamage = -600 },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 3000, chance = 20, minDamage = -200, maxDamage = -500, length = 8, spread = 3, effect = CONST_ME_FIREAREA },
	{ name = "combat", type = COMBAT_EARTHDAMAGE, interval = 2000, chance = 40, minDamage = -100, maxDamage = -400, length = 8, spread = 3, effect = CONST_ME_POISONAREA },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 3500, chance = 8, minDamage = -100, maxDamage = -350, radius = 3, range = 7, target = true, effect = CONST_ME_FIREAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 6000, chance = 20, minDamage = -100, maxDamage = -350, radius = 3, range = 7, target = true, effect = CONST_ME_FIREAREA, shootEffect = CONST_ANI_FIRE },
}

monster.defenses = {
	defense = 22,
	armor = 15,
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
