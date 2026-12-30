local mType = Game.createMonsterType("Mago Phyro")
local monster = {}
monster.description = "Mago Phyro"
monster.experience = 200
monster.outfit = {
	lookType = 145,
	lookHead = 0,
	lookBody = 114,
	lookLegs = 114,
	lookFeet = 0,
	lookAddons = 3,
}

monster.health = 300
monster.maxHealth = 300
monster.race = "blood"
monster.corpse = 4311
monster.speed = 170

monster.raceId = 50029
monster.Bestiary = {
	class = "Human",
	race = BESTY_RACE_HUMAN,
	toKill = 250,
	FirstUnlock = 10,
	SecondUnlock = 100,
	CharmsPoints = 15,
	Stars = 1,
	Occurrence = 0,
	Locations = "OtMadness Mage Grounds.",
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
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
	runHealth = 100,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "MY PRECIOUS!", yell = false },
	{ text = "FEEL MY FIRE, FAST FIRE!", yell = false },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = 0, maxDamage = -45 },
	{ name = "dragon firebomb", interval = 6000, chance = 40, minDamage = -20, maxDamage = -20 },
	{ name = "dragon firewave", interval = 2000, chance = 20, minDamage = -10, maxDamage = -50 },
}

monster.defenses = {
	defense = 0,
	armor = 0,
	{ name = "light healing", interval = 3000, chance = 65, minDamage = 20, maxDamage = 80 },
}

monster.immunities = {
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
