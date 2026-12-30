local mType = Game.createMonsterType("wizard of the light")
local monster = {}
monster.description = "a wizard of the light"
monster.experience = 1008580000
monster.outfit = {
	lookType = 80,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 3500000
monster.maxHealth = 3500000
monster.race = "blood"
monster.corpse = 4182
monster.speed = 300

monster.raceId = 50041
monster.Bestiary = {
	class = "Human",
	race = BESTY_RACE_HUMAN,
	toKill = 500,
	FirstUnlock = 25,
	SecondUnlock = 250,
	CharmsPoints = 25,
	Stars = 2,
	Occurrence = 0,
	Locations = "OtMadness Temple of Light.",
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

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 100 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -200000, maxDamage = -300000 },
	{ name = "berserk2", interval = 5000, chance = 100, minDamage = -150000, maxDamage = -250000 },
	{ name = "drunk", interval = 2000, chance = 100, range = 7, duration = 10000, drunkenness = 25, effect = CONST_ME_SOUND_RED, shootEffect = CONST_ANI_ENERGY },
	{ name = "combat", type = COMBAT_ENERGYDAMAGE, interval = 1000, chance = 60, minDamage = -100000, maxDamage = -150000, target = true, effect = CONST_ME_ENERGYHIT, shootEffect = CONST_ANI_ENERGY },
}

monster.defenses = {
	defense = 30,
	armor = 25,
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
