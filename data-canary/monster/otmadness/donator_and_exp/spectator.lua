local mType = Game.createMonsterType("spectator")
local monster = {}
monster.description = "a spectator"
monster.experience = 1
monster.outfit = {
	lookType = 146,
	lookHead = 2,
	lookBody = 2,
	lookLegs = 3,
	lookFeet = 0,
	lookAddons = 3,
}

monster.health = 165
monster.maxHealth = 165
monster.race = "blood"
monster.corpse = 4311
monster.speed = 190

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = false,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = false,
	canPushItems = false,
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Get him!!!", yell = false },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -1, maxDamage = -40 },
}

monster.defenses = {
	defense = 20,
	armor = 15,
}

monster.immunities = {
	{ type = "physical", combat = true, condition = true },
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "lifedrain", combat = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
