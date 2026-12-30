local mType = Game.createMonsterType("Gargoyle")
local monster = {}
monster.description = "a summoned gargoyle"
monster.experience = 150
monster.outfit = {
	lookType = 95,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 2000000
monster.maxHealth = 2000000
monster.race = "fire"
monster.corpse = 0
monster.speed = 10000

monster.raceId = 50021
monster.Bestiary = {
	class = "Magical",
	race = BESTY_RACE_MAGICAL,
	toKill = 500,
	FirstUnlock = 25,
	SecondUnlock = 250,
	CharmsPoints = 25,
	Stars = 2,
	Occurrence = 0,
	Locations = "OtMadness Dungeons.",
}
monster.manaCost = 20027

monster.changeTarget = { interval = 2000, chance = 5 }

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
	{ name = "melee", interval = 1500, chance = 100, minDamage = -300000, maxDamage = -350000 },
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
