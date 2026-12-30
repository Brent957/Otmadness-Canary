local mType = Game.createMonsterType("demonic soul")
local monster = {}
monster.description = "a demonic soul"
monster.experience = 28580000
monster.outfit = {
	lookType = 37,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 1000000
monster.maxHealth = 1000000
monster.race = "undead"
monster.corpse = 3990
monster.speed = 350

monster.raceId = 50012
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 500,
	FirstUnlock = 25,
	SecondUnlock = 250,
	CharmsPoints = 25,
	Stars = 2,
	Occurrence = 0,
	Locations = "OtMadness Demonic Grounds.",
}
monster.manaCost = 620

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = true,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 50 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 25 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -90500, maxDamage = -120500 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 1000, chance = 100, minDamage = -40500, maxDamage = -75500, radius = 1, range = 7, target = true, effect = CONST_ME_EXPLOSIONAREA, shootEffect = CONST_ANI_FIRE },
}

monster.defenses = {
	defense = 34,
	armor = 32,
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
