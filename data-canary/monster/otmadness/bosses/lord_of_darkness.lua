local mType = Game.createMonsterType("lord of darkness")
local monster = {}
monster.description = "Lord of Darkness"
monster.experience = 10080000
monster.outfit = {
	lookType = 234,
}

monster.health = 2000000
monster.maxHealth = 2000000
monster.race = "blood"
monster.corpse = 6327
monster.speed = 220

monster.bosstiary = {
	bossRaceId = 50112,
	bossRace = RARITY_BANE,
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
	{ text = "You like it, don't you?", yell = false },
	{ text = "IahaEhheAie!", yell = false },
}

monster.loot = {
	{ id = 3365, chance = 10000 },
	{ id = 3013, chance = 10000 },
	{ id = 3423, chance = 10000 },
	{ id = 3360, chance = 10000 },
	{ id = 7410, chance = 10000 },
	{ id = 3447, chance = 10000 },
	{ id = 3364, chance = 10000 },
	{ id = 3006, chance = 10000 },
	{ id = 3555, chance = 10000 },
	{ id = 3325, chance = 10000 },
	{ id = 3331, chance = 10000 },
	{ id = 7391, chance = 15000 },
	{ id = 2871, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 75 } } },
}

monster.attacks = {
	{ name = "melee", interval = 1000, minDamage = -15500, maxDamage = -37500 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 500, chance = 100, minDamage = -15500, maxDamage = -35500, range = 7, target = true, shootEffect = CONST_ANI_SPEAR },
}

monster.defenses = {
	defense = 35,
	armor = 25,
	{ name = "combat", type = COMBAT_HEALING, interval = 3000, chance = 100, minDamage = 400000, maxDamage = 500000, effect = CONST_ME_MAGIC_BLUE },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
