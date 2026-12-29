-- OtMadness Classic 8.10 Magic Shield ("utamo vita")
-- Uses full mana pool (omitting CONDITION_PARAM_MANASHIELD cap so Canary uses classic mana-pool drain).

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, 0)

local condition = Condition(CONDITION_MANASHIELD)
condition:setParameter(CONDITION_PARAM_TICKS, 200000)
combat:addCondition(condition)

local spell = Spell("instant")

function spell.onCastSpell(creature, var)
	return combat:execute(creature, var)
end

spell:name("Magic Shield")
spell:words("utamo vita")
spell:group("support")
spell:castSound(SOUND_EFFECT_TYPE_SPELL_MAGIC_SHIELD)
spell:id(44)
spell:cooldown(2 * 1000)
spell:groupCooldown(2 * 1000)
spell:level(14)
spell:mana(50)
spell:isSelfTarget(true)
spell:isAggressive(false)
spell:vocation(
	"sorcerer;true", "master sorcerer;false", "wizard;false", "magus;false", "necromancer;false",
	"druid;true", "elder druid;false", "cleric;false", "priest;false", "shaman;false",
	"paladin;true", "royal paladin;false", "archer;false", "sharp shooter;false", "mercenary;false",
	"gangster;true", "demi-god;false", "gangsta;false", "sissy;true", "admin;false", "voc that no longer exists;false"
)

spell:register()
