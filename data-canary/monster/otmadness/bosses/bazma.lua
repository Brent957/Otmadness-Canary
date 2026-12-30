local mType = Game.createMonsterType("bazma")
local monster = {}
monster.description = "bazma"
monster.experience = 6080000
monster.outfit = {
	lookType = 244,
}

monster.health = 800000
monster.maxHealth = 800000
monster.race = "blood"
monster.corpse = 6335
monster.speed = 280

monster.bosstiary = {
	bossRaceId = 50102,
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
	staticAttackChance = 80,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "WAHHHH!", yell = false },
	{ text = "RAAARRR!", yell = false },
	{ text = "GRRRRRR!", yell = false },
}

monster.loot = {
	{ id = 3400, chance = 10000 },
	{ id = 3085, chance = 10000 },
	{ id = 3422, chance = 10000 },
	{ id = 3386, chance = 10000 },
	{ id = 3065, chance = 10000 },
	{ id = 6528, chance = 10000 },
	{ id = 3363, chance = 10000 },
	{ id = 3052, chance = 10000 },
	{ id = 3556, chance = 10000 },
	{ id = 7422, chance = 10000 },
	{ id = 7388, chance = 10000 },
	{ id = 7405, chance = 15000 },
	{ id = 2872, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 50 } } },
}

monster.attacks = {
	{ name = "melee", interval = 1000, minDamage = -9080, maxDamage = -12000 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 1000, chance = 65, minDamage = -9080, maxDamage = -12000, range = 7, target = true, shootEffect = CONST_ANI_LARGEROCK },
}

monster.defenses = {
	defense = 15,
	armor = 15,
	{ name = "combat", type = COMBAT_HEALING, interval = 3000, chance = 100, minDamage = 200000, maxDamage = 300000, effect = CONST_ME_MAGIC_BLUE },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
