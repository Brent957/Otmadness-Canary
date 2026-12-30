local mType = Game.createMonsterType("Butterfly")
local monster = {}
monster.description = "a butterfly"
monster.experience = 0
monster.outfit = {
	lookType = 213,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "blood"
monster.corpse = 5526
monster.speed = 3000

monster.raceId = 50004
monster.Bestiary = {
	class = "Vermin",
	race = BESTY_RACE_VERMIN,
	toKill = 2500,
	FirstUnlock = 100,
	SecondUnlock = 1000,
	CharmsPoints = 100,
	Stars = 5,
	Occurrence = 1,
	Locations = "OtMadness Custom Spawns.",
}

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 25,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.attacks = {
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 10, minDamage = -76666666, maxDamage = -86666666 },
}

monster.defenses = {
	defense = 45,
	armor = 40,
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
