local mType = Game.createMonsterType("Squirrel")
local monster = {}
monster.description = "a Really Mean Fucking Squirrel"
monster.experience = 0
monster.outfit = {
	lookType = 274,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "blood"
monster.corpse = 276
monster.speed = 2000

monster.raceId = 50039
monster.Bestiary = {
	class = "Mammal",
	race = BESTY_RACE_MAMMAL,
	toKill = 2500,
	FirstUnlock = 100,
	SecondUnlock = 1000,
	CharmsPoints = 100,
	Stars = 5,
	Occurrence = 1,
	Locations = "OtMadness Custom Spawns.",
}
monster.manaCost = 200

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	canPushCreatures = true,
	targetDistance = 1,
	staticAttackChance = 25,
	runHealth = 15,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 60000,
	chance = 0,
	{ text = "ChChCh", yell = false },
}

monster.loot = {
	{ id = 3166, chance = 40 },
	{ id = 836, chance = 100000, maxCount = 100 },
}

monster.attacks = {
	{ name = "melee", interval = 100, chance = 100, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 100, chance = 100, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 100, chance = 100, minDamage = -76666666, maxDamage = -86666666 },
	{ name = "melee", interval = 100, chance = 100, minDamage = -76666666, maxDamage = -86666666 },
}

monster.defenses = {
	defense = 45,
	armor = 40,
	{ name = "combat", interval = 1000, chance = 100, type = COMBAT_HEALING, minDamage = 109000000, maxDamage = 109000000, effect = CONST_ME_MAGIC_BLUE },
	{ name = "combat", interval = 1000, chance = 100, type = COMBAT_HEALING, minDamage = 109000000, maxDamage = 109000000, effect = CONST_ME_MAGIC_BLUE },
}

monster.immunities = {
	{ type = "energy", combat = true },
	{ type = "fire", combat = true },
	{ type = "earth", combat = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
