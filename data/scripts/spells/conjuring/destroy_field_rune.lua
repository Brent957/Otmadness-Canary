local spell = Spell("instant")

function spell.onCastSpell(creature, variant)
	return creature:conjureItem(3147, 3148, 3)
end

spell:name("Destroy Field Rune")
spell:words("adito grav")
spell:group("support")
spell:vocation("sorcerer;true", "master sorcerer;false", "wizard;false", "magus;false", "necromancer;false", "druid;true", "elder druid;false", "cleric;false", "priest;false", "shaman;false", "paladin;true", "royal paladin;false", "archer;false", "sharp shooter;false", "mercenary;false", "gangster;true", "demi-god;false", "gangsta;false", "sissy;true", "admin;false", "voc that no longer exists;false")
spell:cooldown(2 * 1000)
spell:groupCooldown(2 * 1000)
spell:level(17)
spell:mana(120)
spell:soul(2)
spell:isAggressive(false)

spell:register()
