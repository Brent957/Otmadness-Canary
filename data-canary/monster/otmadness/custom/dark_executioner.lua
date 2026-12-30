local mType = Game.createMonsterType("dark executioner")
local monster = {}
monster.description = "a Dark Executioner"
monster.experience = 1080000
monster.outfit = {
	lookType = 234,
}

monster.health = 450000
monster.maxHealth = 450000
monster.race = "blood"
monster.corpse = 6327
monster.speed = 220

monster.raceId = 50006
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 500,
	FirstUnlock = 25,
	SecondUnlock = 250,
	CharmsPoints = 25,
	Stars = 2,
	Occurrence = 0,
	Locations = "OtMadness Dark Dungeons.",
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
	{ text = "You like it, don't you?", yell = false },
	{ text = "IahaEhheAie!", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 20 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 25 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -10500, maxDamage = -11500 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 1000, chance = 50, minDamage = -3500, maxDamage = -8500, range = 7, target = true, shootEffect = CONST_ANI_SPEAR },
	{ name = "melee", interval = 2000, skill = 520, attack = 408 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 1000, chance = 50, minDamage = -3500, maxDamage = -8500, range = 7, target = true, shootEffect = CONST_ANI_THROWINGKNIFE },
}

monster.defenses = {
	defense = 35,
	armor = 25,
	{ name = "combat", type = COMBAT_HEALING, interval = 1000, chance = 50, minDamage = 75, maxDamage = 125, effect = CONST_ME_MAGIC_BLUE },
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
