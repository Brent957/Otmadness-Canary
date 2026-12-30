local mType = Game.createMonsterType("Fluffy")
local monster = {}
monster.description = "Fluffy"
monster.experience = 12550
monster.outfit = {
	lookType = 240,
}

monster.health = 25500
monster.maxHealth = 25500
monster.race = "blood"
monster.corpse = 6331
monster.speed = 390

monster.raceId = 50019
monster.Bestiary = {
	class = "Magical",
	race = BESTY_RACE_MAGICAL,
	toKill = 250,
	FirstUnlock = 10,
	SecondUnlock = 100,
	CharmsPoints = 15,
	Stars = 1,
	Occurrence = 0,
	Locations = "OtMadness Custom Spawns.",
}

monster.changeTarget = { interval = 60000, chance = 0 }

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
	staticAttackChance = 90,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "GROOOWL!", yell = false },
	{ text = "GRRRRR!", yell = false },
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 100 },
	{ id = 5944, chance = 5555 },
	{ id = 3582, chance = 50000, maxCount = 5 },
	{ id = 3115, chance = 25000 },
	{ id = 6499, chance = 7200, maxCount = 1 },
	{ id = 3116, chance = 30000 },
	{ id = 3027, chance = 9999, maxCount = 3 },
	{ id = 2853, chance = 100000, child = { { id = 3318, chance = 2857 }, { id = 3271, chance = 2500 }, { id = 3298, chance = 15000, maxCount = 7 }, { id = 6558, chance = 8888, maxCount = 2 }, { id = 3331, chance = 1100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, skill = 108, attack = 140 },
	{ name = "combat", type = COMBAT_ENERGYDAMAGE, interval = 3000, chance = 30, minDamage = -100, maxDamage = -200, length = 8, spread = 3, effect = CONST_ME_LOSEENERGY },
	{ name = "combat", type = COMBAT_EARTHDAMAGE, interval = 3000, chance = 40, minDamage = -120, maxDamage = -300, length = 8, spread = 3, effect = CONST_ME_POISONAREA },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 2000, chance = 25, minDamage = -105, maxDamage = -235, range = 7, target = true, shootEffect = CONST_ANI_SUDDENDEATH },
	{ name = "combat", type = COMBAT_EARTHDAMAGE, interval = 2000, chance = 20, minDamage = -135, maxDamage = -255, range = 7, radius = 6, effect = CONST_ME_LOSEENERGY },
}

monster.defenses = {
	defense = 35,
	armor = 25,
	{ name = "ultimate healing", interval = 1200, chance = 35, minDamage = 100, maxDamage = 650 },
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "lifedrain", combat = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
