local spell = Spell("instant")

function spell.onCastSpell(creature, variant)
	local currentPos = creature:getPosition()
	local forwardPos = creature:getPosition()
	forwardPos:getNextPosition(creature:getDirection())

	local tile = Tile(currentPos)
	local house = tile and tile:getHouse()
	local doorId = house and house:getDoorIdByPosition(forwardPos)

	if not doorId then
		tile = Tile(currentPos)
		house = tile and tile:getHouse()
		doorId = house and house:getDoorIdByPosition(currentPos)
	end

	if not doorId or not house:canEditAccessList(doorId, creature) then
		creature:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
		creature:getPosition():sendMagicEffect(CONST_ME_POFF)
		return false
	end

	creature:setEditHouse(house, doorId)
	creature:sendHouseWindow(house, doorId)
	return true
end

spell:name("House Door List")
spell:words("aleta grav")
spell:group("support")
spell:vocation("sorcerer;true", "master sorcerer;false", "wizard;false", "magus;false", "necromancer;false", "druid;true", "elder druid;false", "cleric;false", "priest;false", "shaman;false", "paladin;true", "royal paladin;false", "archer;false", "sharp shooter;false", "mercenary;false", "knight;true", "elite knight;false", "weapon master;false", "barbarian;false", "ninja;false", "gangster;true", "demi-god;false", "gangsta;false", "sissy;true", "admin;false", "voc that no longer exists;false")
spell:level(8)
spell:cooldown(2 * 1000)
spell:groupCooldown(2 * 1000)
spell:castSound(SOUND_EFFECT_TYPE_SPELL_EDIT_DOOR)
spell:needCasterTargetOrDirection(true)
spell:isAggressive(false)
spell:register()
