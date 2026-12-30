local mType = Game.createMonsterType("inferno")
local monster = {}
monster.description = "a Inferno"
monster.experience = 500
monster.outfit = {
	lookType = 243,
}

monster.health = 1575000000
monster.maxHealth = 1575000000
monster.race = "fire"
monster.corpse = 6323
monster.speed = 10000

monster.bosstiary = {
	bossRaceId = 50109,
	bossRace = RARITY_ARCHFOE,
}

monster.changeTarget = { interval = 5000, chance = 20 }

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
	staticAttackChance = 100,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "Did you really think you could defeat me?! Muaahahahaha!!", yell = false },
}

monster.loot = {
	{ id = 3390, chance = 500 },
	{ id = 817, chance = 500 },
	{ id = 3433, chance = 500 },
	{ id = 826, chance = 500 },
	{ id = 7379, chance = 500 },
	{ id = 7365, chance = 500 },
	{ id = 821, chance = 500 },
	{ id = 3098, chance = 500 },
	{ id = 818, chance = 500 },
	{ id = 7381, chance = 500 },
	{ id = 7413, chance = 500 },
	{ id = 7402, chance = 500 },
	{ id = 6499, chance = 150 },
	{ id = 7437, chance = 350 },
	{ id = 5892, chance = 350 },
	{ id = 3253, chance = 100000, child = { { id = 6526, chance = 100000, maxCount = 55 }, { id = 3171, chance = 500 }, { id = 3232, chance = 300 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -14000000, maxDamage = -17100000 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 700, chance = 100, minDamage = -6000000, maxDamage = -8000000, radius = 1, range = 7, target = true, effect = CONST_ME_EXPLOSIONAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 2500, chance = 100, minDamage = -8000000, maxDamage = -9000000, radius = 1, range = 7, target = true, effect = CONST_ME_EXPLOSIONAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 500, chance = 100, minDamage = -7000000, maxDamage = -8000000, range = 7, target = true, shootEffect = CONST_ANI_FIRE },
	{ name = "Hell Core2", interval = 1000, chance = 100, minDamage = -18000000, maxDamage = -19000000 },
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 40000000 },
}

monster.immunities = {
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
