local mType = Game.createMonsterType("demonic emperor")
local monster = {}
monster.description = "Demonic Emperor"
monster.experience = 18080000
monster.outfit = {
	lookType = 229,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 35000000
monster.maxHealth = 35000000
monster.race = "blood"
monster.corpse = 4097
monster.speed = 1500

monster.bosstiary = {
	bossRaceId = 50106,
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
	{ text = "Human power should be equaled to the earth's crust!", yell = false },
}

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "Demonic Soul", chance = 25, interval = 1000 },
	},
}

monster.loot = {
	{ id = 3387, chance = 10000 },
	{ id = 3081, chance = 10000 },
	{ id = 7430, chance = 10000 },
	{ id = 3388, chance = 10000 },
	{ id = 6390, chance = 10000 },
	{ id = 763, chance = 10000 },
	{ id = 3389, chance = 10000 },
	{ id = 6299, chance = 10000 },
	{ id = 5461, chance = 10000 },
	{ id = 3309, chance = 10000 },
	{ id = 7419, chance = 10000 },
	{ id = 7416, chance = 10000 },
	{ id = 3168, chance = 10000 },
	{ id = 5926, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 75 }, { id = 3150, chance = 25 }, { id = 3182, chance = 25 }, { id = 3190, chance = 25 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -100500, maxDamage = -150500 },
	{ name = "Hell Core2", interval = 2000, chance = 100, minDamage = -100000, maxDamage = -110000 },
	{ name = "great energy beam", interval = 4000, chance = 100, minDamage = -90000, maxDamage = -107000 },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 3000, chance = 100, minDamage = -65000, maxDamage = -100000, radius = 3, range = 7, target = true, effect = CONST_ME_FIREAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 100, chance = 100, minDamage = -40000, maxDamage = -50000, radius = 3, range = 7, target = true, effect = CONST_ME_FIREAREA, shootEffect = CONST_ANI_FIRE },
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{ name = "ultimate healing", interval = 3000, chance = 80, minDamage = 3500000, maxDamage = 5000000 },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
