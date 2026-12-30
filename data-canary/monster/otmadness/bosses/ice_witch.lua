local mType = Game.createMonsterType("Ice Witch")
local monster = {}
monster.description = "an ice bitch"
monster.experience = 37008580000
monster.outfit = {
	lookType = 149,
	lookHead = 0,
	lookBody = 47,
	lookLegs = 105,
	lookFeet = 105,
	lookAddons = 0,
}

monster.health = 75000000
monster.maxHealth = 75000000
monster.race = "blood"
monster.corpse = 4311
monster.speed = 588

monster.bosstiary = {
	bossRaceId = 50108,
	bossRace = RARITY_ARCHFOE,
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
	targetDistance = 5,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "So you think you are cool?", yell = false },
	{ text = "I hope it is not too cold for you! HeHeHe.", yell = false },
	{ text = "Freeze!", yell = false },
}

monster.loot = {
	{ id = 6526, chance = 50000, maxCount = 5 },
}

monster.attacks = {
	{ name = "outfit", interval = 1000, chance = 10, range = 7, duration = 60000, outfitItem = 7171, effect = CONST_ME_MAGIC_BLUE },
	{ name = "melee", interval = 500, minDamage = -1900000, maxDamage = -2900000 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 1000, chance = 100, minDamage = -1900000, maxDamage = -2900000, range = 7, target = true, effect = CONST_ME_POFF, shootEffect = CONST_ANI_SNOWBALL },
	{ name = "ice wave2", interval = 3000, chance = 65, minDamage = -1900000, maxDamage = -2900000 },
	{ name = "speed", interval = 3500, chance = 65, target = true, speed = -600, duration = 20000, effect = CONST_ME_MAGIC_RED },
}

monster.defenses = {
	defense = 32,
	armor = 30,
	{ name = "light healing", interval = 2000, chance = 60, minDamage = 150000, maxDamage = 45000000 },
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
