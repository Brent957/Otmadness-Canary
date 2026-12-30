local mType = Game.createMonsterType("lord of the light")
local monster = {}
monster.description = "lord of the light"
monster.experience = 28080000
monster.outfit = {
	lookType = 104,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 75000000
monster.maxHealth = 75000000
monster.race = "blood"
monster.corpse = 4221
monster.speed = 2000

monster.bosstiary = {
	bossRaceId = 50113,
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
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
	runHealth = 50,
}

monster.loot = {
	{ id = 828, chance = 10000 },
	{ id = 816, chance = 10000 },
	{ id = 3413, chance = 10000 },
	{ id = 825, chance = 10000 },
	{ id = 7451, chance = 10000 },
	{ id = 761, chance = 10000 },
	{ id = 822, chance = 10000 },
	{ id = 3051, chance = 10000 },
	{ id = 820, chance = 10000 },
	{ id = 3333, chance = 10000 },
	{ id = 7454, chance = 10000 },
	{ id = 7420, chance = 10000 },
	{ id = 3310, chance = 1200 },
	{ id = 5809, chance = 1200 },
	{ id = 5949, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 75 }, { id = 3150, chance = 50 }, { id = 3182, chance = 50 }, { id = 3190, chance = 50 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -300500, maxDamage = -550500 },
	{ name = "great energy beam", interval = 4000, chance = 100, minDamage = -150000, maxDamage = -307000 },
	{ name = "combat", type = COMBAT_ENERGYDAMAGE, interval = 500, chance = 100, minDamage = -600000, maxDamage = -750000, target = true, effect = CONST_ME_ENERGYHIT, shootEffect = CONST_ANI_ENERGY },
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{ name = "ultimate healing", interval = 3000, chance = 80, minDamage = 8500000, maxDamage = 13000000 },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
