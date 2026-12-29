local spell = Spell("instant")

function spell.onCastSpell(creature, variant)
	return creature:conjureItem(3147, 3188, 3)
end

spell:name("Fire Field Rune")
spell:words("adevo grav flam")
spell:group("support")
spell:vocation("sorcerer;true", "master sorcerer;false", "wizard;false", "magus;false", "necromancer;false", "druid;true", "elder druid;false", "cleric;false", "priest;false", "shaman;false", "gangster;true", "demi-god;false", "gangsta;false", "sissy;true", "admin;false", "voc that no longer exists;false")
spell:cooldown(2 * 1000)
spell:groupCooldown(2 * 1000)
spell:level(15)
spell:mana(240)
spell:soul(1)
spell:isAggressive(false)

spell:register()
