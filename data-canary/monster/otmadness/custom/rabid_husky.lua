local mType = Game.createMonsterType("rabid husky")
local monster = {}
monster.description = "a rabid husky"
monster.experience = 10008580000
monster.outfit = {
	lookType = 258,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 31000000
monster.maxHealth = 31000000
monster.race = "blood"
monster.corpse = 5968
monster.speed = 695

monster.raceId = 50037
monster.Bestiary = {
	class = "Mammal",
	race = BESTY_RACE_MAMMAL,
	toKill = 1000,
	FirstUnlock = 50,
	SecondUnlock = 500,
	CharmsPoints = 50,
	Stars = 3,
	Occurrence = 0,
	Locations = "OtMadness Ice Hunting Grounds.",
}

monster.changeTarget = { interval = 2000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = true,
	canPushItems = true,
	canPushCreatures = false,
	targetDistance = 1,
	staticAttackChance = 90,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 6526, chance = 50000, maxCount = 2 },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -900000, maxDamage = -2600000 },
}

monster.defenses = {
	defense = 4,
	armor = 1,
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
