local mType = Game.createMonsterType("inferno larva")
local monster = {}
monster.description = "an Inferno Larva"
monster.experience = 500
monster.outfit = {
	lookType = 82,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 1175000000
monster.maxHealth = 1175000000
monster.race = "venom"
monster.corpse = 4191
monster.speed = 10000

monster.raceId = 50027
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 2500,
	FirstUnlock = 100,
	SecondUnlock = 1000,
	CharmsPoints = 100,
	Stars = 5,
	Occurrence = 1,
	Locations = "OtMadness Inferno Quest.",
}

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 5,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 100 },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -12000000, maxDamage = -13100000 },
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 40000000, maxDamage = 40000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 40000000, maxDamage = 40000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 40000000, maxDamage = 40000000 },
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
