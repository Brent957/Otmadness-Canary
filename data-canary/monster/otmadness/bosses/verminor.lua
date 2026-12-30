local mType = Game.createMonsterType("Verminor")
local monster = {}
monster.description = "Verminor"
monster.experience = 30000
monster.outfit = {
	lookType = 35,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "fire"
monster.corpse = 5995
monster.speed = 340

monster.bosstiary = {
	bossRaceId = 50120,
	bossRace = RARITY_ARCHFOE,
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
	canPushCreatures = true,
	targetDistance = 1,
	staticAttackChance = 90,
	rewardBoss = false,
	isBlockable = false,
	runHealth = 3000,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "BOW TO THE POWER OF THE RUTHLESS SEVEN!", yell = true },
	{ text = "DESTRUCTION!", yell = true },
	{ text = "CHAOS!", yell = true },
	{ text = "DEATH TO ALL!", yell = true },
}

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "son of verminor", chance = 80, interval = 3000 },
	},
}

monster.loot = {
	{ id = 6548, chance = 50000, maxCount = 1 },
}

monster.attacks = {
	{ name = "melee", interval = 700, minDamage = -6000000, maxDamage = -8000000 },
	{ name = "combat", type = COMBAT_LIFEDRAIN, interval = 1000, chance = 13, minDamage = -400, maxDamage = -600, radius = 8, effect = CONST_ME_MORTAREA },
	{ name = "speed", interval = 1000, chance = 12, radius = 6, speed = -850, duration = 60000, effect = CONST_ME_POISONAREA },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 2500, chance = 100, minDamage = -8000000, maxDamage = -9000000, range = 7, radius = 7, target = true, effect = CONST_ME_FIREAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "combat", type = COMBAT_MANADRAIN, interval = 1000, chance = 7, minDamage = -600, maxDamage = -1100, length = 8, spread = 3, effect = CONST_ME_ENERGYAREA },
	{ name = "combat", type = COMBAT_ENERGYDAMAGE, interval = 1000, chance = 9, minDamage = -500, maxDamage = -1500, length = 8, spread = 0, effect = CONST_ME_MAGIC_RED },
	{ name = "condition", interval = 1000, chance = 10, condition = { type = CONDITION_POISON, minDamage = 1000, maxDamage = 2000, duration = 6000, interval = 2000 }, effect = CONST_ME_HITBYPOISON },
	{ name = "combat", type = COMBAT_LIFEDRAIN, interval = 1000, chance = 15, minDamage = -500, maxDamage = -1000, length = 8, spread = 0, effect = CONST_ME_MAGIC_RED },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 2500, chance = 100, minDamage = -8000000, maxDamage = -9000000, radius = 1, range = 7, target = true, effect = CONST_ME_EXPLOSIONAREA, shootEffect = CONST_ANI_FIRE },
}

monster.defenses = {
	defense = 45,
	armor = 40,
	{ name = "invisible", interval = 4000, chance = 20 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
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
