local mType = Game.createMonsterType("Mago Poxani")
local monster = {}
monster.description = "Maga Poxani"
monster.experience = 200
monster.outfit = {
	lookType = 149,
	lookHead = 0,
	lookBody = 114,
	lookLegs = 71,
	lookFeet = 71,
	lookAddons = 3,
}

monster.health = 300
monster.maxHealth = 300
monster.race = "blood"
monster.corpse = 4311
monster.speed = 170

monster.raceId = 50030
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
	{ text = "FEEL MY POISON!", yell = false },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = 0, maxDamage = -70 },
	{ name = "poisonfield", interval = 1000, chance = 17, range = 7, radius = 3, target = true, shootEffect = CONST_ANI_POISON },
	{ name = "combat", type = COMBAT_EARTHDAMAGE, interval = 3000, chance = 40, minDamage = -10, maxDamage = -70, length = 8, spread = 3, effect = CONST_ME_POISONAREA },
	{ name = "drunk", interval = 2000, chance = 20, range = 7, duration = 10000, drunkenness = 25 },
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
