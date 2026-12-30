local mType = Game.createMonsterType("Silver")
local monster = {}
monster.description = "a silver"
monster.experience = 50
monster.outfit = {
	lookType = 3,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 70
monster.maxHealth = 70
monster.race = "blood"
monster.corpse = 4007
monster.speed = 164

monster.bosstiary = {
	bossRaceId = 50117,
	bossRace = RARITY_BANE,
}
monster.manaCost = 255

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = true,
	pushable = false,
	canPushItems = false,
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3577, chance = 90000, maxCount = 4 },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -1, maxDamage = -30 },
}

monster.defenses = {
	defense = 3,
	armor = 4,
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
