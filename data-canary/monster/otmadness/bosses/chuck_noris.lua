local mType = Game.createMonsterType("chuck noris")
local monster = {}
monster.description = "chuck noris"
monster.experience = 5080000
monster.outfit = {
	lookType = 59,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 5000000
monster.maxHealth = 5000000
monster.race = "blood"
monster.corpse = 4119
monster.speed = 2030

monster.bosstiary = {
	bossRaceId = 50104,
	bossRace = RARITY_ARCHFOE,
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
	staticAttackChance = 50,
	targetDistance = 1,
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
	{ id = 3391, chance = 10000 },
	{ id = 3014, chance = 10000 },
	{ id = 3439, chance = 10000 },
	{ id = 3397, chance = 10000 },
	{ id = 7387, chance = 10000 },
	{ id = 7364, chance = 10000 },
	{ id = 3398, chance = 10000 },
	{ id = 3007, chance = 10000 },
	{ id = 3079, chance = 10000 },
	{ id = 7411, chance = 10000 },
	{ id = 7392, chance = 10000 },
	{ id = 7449, chance = 10000 },
	{ id = 3180, chance = 5000 },
	{ id = 2870, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 75 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -50500, maxDamage = -100500 },
	{ name = "throwing knife", interval = 1000, chance = 100, minDamage = -50500, maxDamage = -100500 },
}

monster.defenses = {
	defense = 35,
	armor = 25,
	{ name = "combat", type = COMBAT_HEALING, interval = 3000, chance = 100, minDamage = 1000000, maxDamage = 1100000, effect = CONST_ME_MAGIC_BLUE },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
