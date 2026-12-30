local mType = Game.createMonsterType("hell fire")
local monster = {}
monster.description = "a summoned hell fire"
monster.experience = 100
monster.outfit = {
	lookType = 242,
}

monster.health = 700000
monster.maxHealth = 700000
monster.race = "fire"
monster.corpse = 0
monster.speed = 10000

monster.raceId = 50024
monster.Bestiary = {
	class = "Demon",
	race = BESTY_RACE_DEMON,
	toKill = 500,
	FirstUnlock = 25,
	SecondUnlock = 250,
	CharmsPoints = 25,
	Stars = 2,
	Occurrence = 0,
	Locations = "OtMadness Inferno Quest.",
}
monster.manaCost = 10027

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = true,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = true,
	canPushItems = false,
	staticAttackChance = 100,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3035, chance = 100000, maxCount = 50 },
	{ id = 2853, chance = 100000, child = { { id = 3035, chance = 100000, maxCount = 25 } } },
}

monster.attacks = {
	{ name = "melee", interval = 1500, minDamage = -159000, maxDamage = -160000 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 1500, chance = 100, minDamage = -39000, maxDamage = -40000, radius = 1, range = 7, target = true, effect = CONST_ME_EXPLOSIONAREA, shootEffect = CONST_ANI_FIRE },
}

monster.defenses = {
	defense = 4,
	armor = 1,
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "lifedrain", combat = true },
	{ type = "outfit", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
