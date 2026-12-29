local mType = Game.createMonsterType("Exp")
local monster = {}
monster.description = "a exp"
monster.experience = 100000
monster.outfit = {
	lookType = 122,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 30
monster.maxHealth = 30
monster.race = "undead"
monster.corpse = 4363
monster.speed = 200
monster.manaCost = 250

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = true,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 15,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Flap! Flap!", yell = false },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -5, maxDamage = -20 },
}

monster.defenses = {
	defense = 15,
	armor = 10,
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
