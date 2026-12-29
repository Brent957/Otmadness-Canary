-- OtMadness Trap Levitate Spell ("utani lev")
-- Grants a buff condition icon and lets the player walk safely over trapdoors (aid 4372)
-- and floor traps (1512 spikes, 1510 blades, 2579/4208 traps) without falling or taking damage.

OtMadness = OtMadness or {}

local LEVITATE_SUBID = 4372
local LEVITATE_DURATION_MS = 30 * 1000 -- 30 seconds
local LEVITATE_LEVEL = 100
local LEVITATE_MANA = 100

local levitateCondition = Condition(CONDITION_ATTRIBUTES, CONDITIONID_COMBAT)
levitateCondition:setParameter(CONDITION_PARAM_TICKS, LEVITATE_DURATION_MS)
levitateCondition:setParameter(CONDITION_PARAM_SUBID, LEVITATE_SUBID)
levitateCondition:setParameter(CONDITION_PARAM_BUFF_SPELL, true)

function OtMadness.isLevitating(creature)
	if not creature or not creature:isPlayer() then
		return false
	end
	return creature:getCondition(CONDITION_ATTRIBUTES, CONDITIONID_COMBAT, LEVITATE_SUBID) ~= nil
end

local spell = Spell("instant")

function spell.onCastSpell(creature, variant)
	local player = creature:getPlayer()
	if not player then
		return false
	end

	player:addCondition(levitateCondition)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You begin to levitate over traps and trapdoors.")
	return true
end

local LEVITATE_SPELL_NAME = "Trap Levitate"
local LEVITATE_SPELL_WORDS = "utani lev"
local LEVITATE_SCROLL_ID = 2815

spell:id(180)
spell:name(LEVITATE_SPELL_NAME)
spell:words(LEVITATE_SPELL_WORDS)
spell:group("support")
spell:level(LEVITATE_LEVEL)
spell:mana(LEVITATE_MANA)
spell:isSelfTarget(true)
spell:isAggressive(false)
spell:needLearn(true)
spell:cooldown(2000)
spell:groupCooldown(1000)
OtMadness.applySpellVocations(spell, OtMadness.VocGroups.ALL_COMBAT)
spell:register()

local learnScroll = Action()

function learnScroll.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:hasLearnedSpell(LEVITATE_SPELL_NAME) then
		player:sendCancelMessage("You have already learned " .. LEVITATE_SPELL_NAME .. ".")
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
		return true
	end

	player:learnSpell(LEVITATE_SPELL_NAME)
	item:remove(1)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have learned the spell " .. LEVITATE_SPELL_NAME .. " (" .. LEVITATE_SPELL_WORDS .. ")!")
	return true
end

learnScroll:id(LEVITATE_SCROLL_ID)
learnScroll:register()
