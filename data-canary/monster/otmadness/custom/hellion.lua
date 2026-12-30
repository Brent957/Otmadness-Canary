local mType = Game.createMonsterType("hellion")
local monster = {}
monster.description = "a summoned hellion"
monster.experience = 6000
monster.outfit = {
	lookType = 35,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 15000000
monster.maxHealth = 15000000
monster.race = "fire"
monster.corpse = 0
monster.speed = 10000

monster.raceId = 50026
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 1000,
	FirstUnlock = 50,
	SecondUnlock = 500,
	CharmsPoints = 50,
	Stars = 3,
	Occurrence = 0,
	Locations = "OtMadness Hell Spawns.",
}
monster.manaCost = 100027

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
	{ name = "melee", interval = 1500, minDamage = -3800000, maxDamage = -3950000 },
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
