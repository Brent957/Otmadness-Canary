local mType = Game.createMonsterType("Evil Eye")
local monster = {}
monster.description = "a summoned evil eye"
monster.experience = 500
monster.outfit = {
	lookType = 108,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 240000000
monster.maxHealth = 240000000
monster.race = "fire"
monster.corpse = 0
monster.speed = 10000

monster.raceId = 50015
monster.Bestiary = {
	class = "Magical",
	race = BESTY_RACE_MAGICAL,
	toKill = 1500,
	FirstUnlock = 75,
	SecondUnlock = 750,
	CharmsPoints = 75,
	Stars = 4,
	Occurrence = 1,
	Locations = "OtMadness Endgame Dungeons.",
}
monster.manaCost = 500027

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = true,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = true,
	canPushItems = false,
	staticAttackChance = 100,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3035, chance = 100000, maxCount = 50 },
	{ id = 2853, chance = 100000, child = { { id = 3035, chance = 100000, maxCount = 25 } } },
}

monster.attacks = {
	{ name = "melee", interval = 1500, minDamage = -32800000, maxDamage = -32950000 },
	{ name = "melee", interval = 1500, minDamage = -12800000, maxDamage = -12950000 },
}

monster.defenses = {
	defense = 4,
	armor = 1,
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "lifedrain", combat = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
