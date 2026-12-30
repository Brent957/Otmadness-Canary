local mType = Game.createMonsterType("Elder Beholder")
local monster = {}
monster.description = "a elder beholder"
monster.experience = 290
monster.outfit = {
	lookType = 108,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 1100
monster.maxHealth = 1100
monster.race = "venom"
monster.corpse = 4233
monster.speed = 170

monster.raceId = 50014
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
	illusionable = false,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
	runHealth = 150,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Inferior creatures, bow before my power!", yell = false },
}

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "Beholder", chance = 10, interval = 2000 },
	},
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 45 },
	{ id = 2853, chance = 80000, child = { { id = 3031, chance = 80000, maxCount = 20 }, { id = 3311, chance = 5000 }, { id = 3279, chance = 1333 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -1, maxDamage = -180 },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 8000, chance = 70, minDamage = -60, maxDamage = -110, radius = 3, range = 7, target = true, effect = CONST_ME_FIREAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "great energy beam", interval = 5000, chance = 70, minDamage = -50, maxDamage = -160 },
}

monster.defenses = {
	defense = 30,
	armor = 35,
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
