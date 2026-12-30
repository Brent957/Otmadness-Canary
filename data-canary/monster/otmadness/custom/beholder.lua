local mType = Game.createMonsterType("Beholder")
local monster = {}
monster.description = "a beholder"
monster.experience = 170
monster.outfit = {
	lookType = 17,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 260
monster.maxHealth = 260
monster.race = "venom"
monster.corpse = 4089
monster.speed = 150

monster.raceId = 50002
monster.Bestiary = {
	class = "Magical",
	race = BESTY_RACE_MAGICAL,
	toKill = 250,
	FirstUnlock = 10,
	SecondUnlock = 100,
	CharmsPoints = 15,
	Stars = 1,
	Occurrence = 0,
	Locations = "OtMadness Dungeons.",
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
	targetDistance = 4,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Let me take a look at you!", yell = false },
	{ text = "I've got to look!", yell = false },
	{ text = "Eye for eye!", yell = false },
}

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "Skeleton", chance = 16, interval = 5000 },
	},
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 52 },
	{ id = 648, chance = 4000 },
	{ id = 3409, chance = 3333 },
	{ id = 3265, chance = 2000 },
	{ id = 2853, chance = 90000, child = { { id = 3282, chance = 5000 }, { id = 3031, chance = 100000, maxCount = 12 }, { id = 3418, chance = 1000 }, { id = 3285, chance = 6666 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -1, maxDamage = -60 },
	{ name = "combat", type = COMBAT_ENERGYDAMAGE, interval = 2000, chance = 40, minDamage = -30, maxDamage = -75, target = true, effect = CONST_ME_ENERGYHIT, shootEffect = CONST_ANI_ENERGY },
	{ name = "mana drain", interval = 3000, chance = 20, minDamage = -30, maxDamage = -120 },
}

monster.defenses = {
	defense = 17,
	armor = 13,
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
