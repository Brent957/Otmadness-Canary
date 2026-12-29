local spell = Spell("instant")

function spell.onCastSpell(creature, variant)
	return creature:conjureItem(3289, 3321, 1, CONST_ME_MAGIC_GREEN)
end

spell:name("Enchant Staff")
spell:words("exeta vis")
spell:group("support")
spell:vocation("sorcerer;true", "master sorcerer;false", "wizard;false", "magus;false", "necromancer;false", "gangster;true", "demi-god;false", "gangsta;false", "sissy;true", "admin;false", "voc that no longer exists;false")
spell:id(92)
spell:cooldown(2 * 1000)
spell:groupCooldown(2 * 1000)
spell:level(41)
spell:mana(80)
spell:isSelfTarget(true)
spell:isAggressive(false)
spell:isPremium(false)

spell:register()
