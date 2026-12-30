local mType = Game.createMonsterType("demonic hellhound")
local monster = {}
monster.description = "a summoned demonic hellhound"
monster.experience = 4550
monster.outfit = {
	lookType = 240,
}

monster.health = 120000000
monster.maxHealth = 120000000
monster.race = "fire"
monster.corpse = 0
monster.speed = 10000

monster.raceId = 50011
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 1500,
	FirstUnlock = 75,
	SecondUnlock = 750,
	CharmsPoints = 75,
	Stars = 4,
	Occurrence = 1,
	Locations = "OtMadness Hell Spawns.",
}
monster.manaCost = 400027

monster.changeTarget = { interval = 60000, chance = 0 }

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
	{ name = "melee", interval = 1500, minDamage = -22800000, maxDamage = -22950000 },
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
