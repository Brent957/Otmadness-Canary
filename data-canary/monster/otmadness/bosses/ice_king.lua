local mType = Game.createMonsterType("ice king")
local monster = {}
monster.description = "the ice king"
monster.experience = 51008580000
monster.outfit = {
	lookType = 261,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 975000000
monster.maxHealth = 975000000
monster.race = "undead"
monster.corpse = 7282
monster.speed = 1905

monster.bosstiary = {
	bossRaceId = 50107,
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
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Chrr.", yell = false },
}

monster.loot = {
	{ id = 829, chance = 3000 },
	{ id = 815, chance = 3000 },
	{ id = 3442, chance = 3000 },
	{ id = 824, chance = 3000 },
	{ id = 3067, chance = 3000 },
	{ id = 762, chance = 3000 },
	{ id = 823, chance = 3000 },
	{ id = 3049, chance = 3000 },
	{ id = 819, chance = 3000 },
	{ id = 7450, chance = 3000 },
	{ id = 7455, chance = 3000 },
	{ id = 7407, chance = 3000 },
	{ id = 6536, chance = 1000 },
	{ id = 3061, chance = 1000 },
	{ id = 2869, chance = 100000, child = { { id = 6526, chance = 100000, maxCount = 15 }, { id = 3170, chance = 3000 }, { id = 3151, chance = 2000 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -7000000, maxDamage = -7100000 },
	{ name = "Great Energy Beam", interval = 8000, chance = 20, minDamage = -999999999, maxDamage = -999999999 },
	{ name = "berserk2", interval = 4000, chance = 100, minDamage = -4000000, maxDamage = -43000000 },
	{ name = "large rock", interval = 1000, chance = 100, minDamage = -10000000, maxDamage = -12000000 },
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{ name = "ultimate healing", interval = 3000, chance = 80, minDamage = 30000000, maxDamage = 40000000 },
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
