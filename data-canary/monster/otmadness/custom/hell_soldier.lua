local mType = Game.createMonsterType("Hell Soldier")
local monster = {}
monster.description = "Hell Soldier"
monster.experience = 27008580000
monster.outfit = {
	lookType = 237,
}

monster.health = 350000000
monster.maxHealth = 350000000
monster.race = "blood"
monster.corpse = 6363
monster.speed = 1040

monster.raceId = 50025
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 1500,
	FirstUnlock = 75,
	SecondUnlock = 750,
	CharmsPoints = 75,
	Stars = 4,
	Occurrence = 1,
	Locations = "OtMadness Hell Hunting Grounds.",
}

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
	staticAttackChance = 90,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "I had Princess Lumelia as breakfast!", yell = false },
	{ text = "Naaa-Nana-Naaa-Naaa!", yell = false },
	{ text = "My brother will come and get you for this!", yell = false },
	{ text = "Get them Fluffy!", yell = false },
	{ text = "He He He!", yell = false },
	{ text = "Pftt, Ferumbras such an upstart!", yell = false },
	{ text = "My dragon is not that old, it's just second hand!", yell = false },
	{ text = "My other dragon is a red one!", yell = false },
	{ text = "When I am big I want to become the ruthless eighth!", yell = false },
	{ text = "WHERE'S FLUFFY?", yell = false },
	{ text = "Muahaha!", yell = false },
}

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "Diabolic Imp", chance = 40, interval = 2000, max = 3 },
	},
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 100 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -3900000, maxDamage = -4900000 },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 1000, chance = 100, minDamage = -4000000, maxDamage = -4200000, range = 7, radius = 4, target = true, effect = CONST_ME_FIREAREA, shootEffect = CONST_ANI_FIRE },
	{ name = "combat", type = COMBAT_FIREDAMAGE, interval = 1000, chance = 60, minDamage = -2500000, maxDamage = -3000000, range = 7, radius = 2, target = true, effect = CONST_ME_FIREAREA, shootEffect = CONST_ANI_FIRE },
}

monster.defenses = {
	defense = 25,
	armor = 25,
	{ name = "combat", type = COMBAT_HEALING, interval = 1000, chance = 50, minDamage = 155, maxDamage = 255, effect = CONST_ME_MAGIC_BLUE },
	{ name = "speed", interval = 1000, chance = 12, speed = 320, duration = 4000, effect = CONST_ME_MAGIC_RED },
	{ name = "invisible", interval = 4000, chance = 50, duration = 4000, effect = CONST_ME_MAGIC_RED },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
