local mType = Game.createMonsterType("Jesus Juice ")
local monster = {}
monster.description = "a slime"
monster.experience = 160
monster.outfit = {
	lookType = 238,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "venom"
monster.corpse = 105
monster.speed = 300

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
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Blubb", yell = false },
}

monster.attacks = {
	{ name = "melee", interval = 1000, minDamage = -7000000, maxDamage = -7100000 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 1000, chance = 100, minDamage = -10000000, maxDamage = -12000000, range = 7, radius = 1, target = true, effect = CONST_ME_EXPLOSIONAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "defiler", interval = 4000, chance = 100, minDamage = -4000000, maxDamage = -43000000 },
	{ name = "poisonfield", interval = 60000, chance = 1, range = 7, radius = 3, target = true, shootEffect = CONST_ANI_POISON },
	{ name = "combat", type = COMBAT_MANADRAIN, interval = 1000, chance = 25, minDamage = -10, maxDamage = -200, range = 7, effect = CONST_ME_MAGIC_RED },
}

monster.defenses = {
	defense = 5,
	armor = 4,
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
