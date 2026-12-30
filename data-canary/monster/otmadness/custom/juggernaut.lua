local mType = Game.createMonsterType("Juggernaut")
local monster = {}
monster.description = "a summoned juggernaut"
monster.experience = 15000
monster.outfit = {
	lookType = 244,
}

monster.health = 680000000
monster.maxHealth = 680000000
monster.race = "fire"
monster.corpse = 0
monster.speed = 10000

monster.raceId = 50028
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 2500,
	FirstUnlock = 100,
	SecondUnlock = 1000,
	CharmsPoints = 100,
	Stars = 5,
	Occurrence = 1,
	Locations = "OtMadness Endgame Spawns.",
}
monster.manaCost = 700000

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = true,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = true,
	canPushItems = false,
	canPushCreatures = false,
	targetDistance = 1,
	staticAttackChance = 100,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3035, chance = 100000, maxCount = 50 },
	{ id = 2853, chance = 100000, child = {
		{ id = 3035, chance = 100000, maxCount = 25 },
	} },
}

monster.attacks = {
	{ name = "melee", interval = 500, chance = 100, minDamage = -42800000, maxDamage = -42950000 },
	{ name = "melee", interval = 500, chance = 100, minDamage = -22800000, maxDamage = -22950000 },
}

monster.defenses = {
	defense = 4,
	armor = 1,
}

monster.immunities = {
	{ type = "energy", combat = true },
	{ type = "fire", combat = true },
	{ type = "earth", combat = true },
	{ type = "lifedrain", combat = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
