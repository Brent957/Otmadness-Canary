local mType = Game.createMonsterType("Lich")
local monster = {}
monster.description = "a viuva negra"
monster.experience = 1
monster.outfit = {
	lookType = 99,
	lookHead = 95,
	lookBody = 116,
	lookLegs = 119,
	lookFeet = 115,
}

monster.health = 1575000000
monster.maxHealth = 1575000000
monster.race = "undead"
monster.corpse = 4206
monster.speed = 500

monster.bosstiary = {
	bossRaceId = 50111,
	bossRace = RARITY_ARCHFOE,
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
	staticAttackChance = 50,
	targetDistance = 5,
	rewardBoss = false,
	isBlockable = false,
	runHealth = 20,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "GRRREEEEEEGHH!!!", yell = false },
}

monster.loot = {
	{ id = 3035, chance = 100000, maxCount = 50 },
	{ id = 2853, chance = 100000, child = { { id = 3035, chance = 100000, maxCount = 25 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = 0, maxDamage = -490 },
	{ name = "combat", type = COMBAT_DEATHDAMAGE, interval = 2000, chance = 100, minDamage = -10000000, maxDamage = -12000000, target = true, effect = CONST_ME_MORTAREA, shootEffect = CONST_ANI_SUDDENDEATH },
	{ name = "death shot", interval = 2500, chance = 100, minDamage = -25000000, maxDamage = -4000000 },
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
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
