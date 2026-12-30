local mType = Game.createMonsterType("Jesus Juice")
local monster = {}
monster.description = "Jeus Juice"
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
monster.corpse = 6552
monster.speed = 300

monster.bosstiary = {
	bossRaceId = 50110,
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
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 50,
	{ text = "John the Rapist?!UShauahsushue", yell = false },
}

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "Jesus Juice ", chance = 80, interval = 3000 },
	},
}

monster.loot = {
	{ id = 6549, chance = 50000 },
	{ id = 6087, chance = 5839 },
	{ id = 3282, chance = 8367 },
}

monster.attacks = {
	{ name = "melee", interval = 1000, minDamage = -7000000, maxDamage = -7100000 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 1000, chance = 100, minDamage = -10000000, maxDamage = -12000000, range = 7, radius = 1, target = true, effect = CONST_ME_EXPLOSIONAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "Poison Beam", interval = 8000, chance = 20, minDamage = -999999999, maxDamage = -999999999 },
	{ name = "defiler", interval = 4000, chance = 100, minDamage = -4000000, maxDamage = -43000000 },
	{ name = "poisonfield", interval = 60000, chance = 1, range = 7, radius = 3, target = true, shootEffect = CONST_ANI_POISON },
	{ name = "combat", type = COMBAT_MANADRAIN, interval = 1000, chance = 25, minDamage = -10, maxDamage = -200000, range = 7, effect = CONST_ME_MAGIC_RED },
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{ name = "ultimate healing", interval = 3000, chance = 80, minDamage = 99500000, maxDamage = 100000000 },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
