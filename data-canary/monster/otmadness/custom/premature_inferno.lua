local mType = Game.createMonsterType("premature inferno")
local monster = {}
monster.description = "a Premature Inferno"
monster.experience = 500
monster.outfit = {
	lookType = 49,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 1375000000
monster.maxHealth = 1375000000
monster.race = "fire"
monster.corpse = 6323
monster.speed = 10000

monster.raceId = 50036
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 2500,
	FirstUnlock = 100,
	SecondUnlock = 1000,
	CharmsPoints = 100,
	Stars = 5,
	Occurrence = 1,
	Locations = "OtMadness Inferno Quest.",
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
	staticAttackChance = 100,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "Come Play!!!", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 100 },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -12000000, maxDamage = -13100000 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 700, chance = 100, minDamage = -12000000, maxDamage = -13000000, radius = 1, range = 7, target = true, effect = CONST_ME_EXPLOSIONAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 2500, chance = 100, minDamage = -8000000, maxDamage = -9000000, radius = 1, range = 7, target = true, effect = CONST_ME_EXPLOSIONAREA, shootEffect = CONST_ANI_FIRE },
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 50000000, maxDamage = 50000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 50000000, maxDamage = 50000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 50000000, maxDamage = 50000000 },
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
