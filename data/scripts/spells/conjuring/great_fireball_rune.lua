local spell = Spell("instant")

function spell.onCastSpell(creature, variant)
	return creature:conjureItem(3147, 3191, 4)
end

spell:name("Great Fireball Rune")
spell:words("adori mas flam")
spell:group("support")
spell:vocation("sorcerer;true", "master sorcerer;false", "wizard;false", "magus;false", "necromancer;false", "gangster;true", "demi-god;false", "gangsta;false", "sissy;true", "admin;false", "voc that no longer exists;false")
spell:cooldown(2 * 1000)
spell:groupCooldown(2 * 1000)
spell:level(30)
spell:mana(530)
spell:soul(3)
spell:isAggressive(false)

spell:register()
