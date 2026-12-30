local mType = Game.createMonsterType("Possessed Penguin")
local monster = {}
monster.description = "a possessed penguin"
monster.experience = 17008580000
monster.outfit = {
	lookType = 250,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 50000000
monster.maxHealth = 50000000
monster.race = "blood"
monster.corpse = 7334
monster.speed = 656

monster.raceId = 50035
monster.Bestiary = {
	class = "Bird",
	race = BESTY_RACE_BIRD,
	toKill = 1000,
	FirstUnlock = 50,
	SecondUnlock = 500,
	CharmsPoints = 50,
	Stars = 3,
	Occurrence = 0,
	Locations = "OtMadness Ice Hunting Grounds.",
}

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = true,
	canPushItems = true,
	staticAttackChance = 90,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 6526, chance = 50000, maxCount = 2 },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -1900000, maxDamage = -2900000 },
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
