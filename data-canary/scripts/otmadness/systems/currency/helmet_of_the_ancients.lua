-- OtMadness Helmet of the Ancients Assembly & Power Gem Charging
-- Ported from Aries 0.4: makehelm.lua (2335-2341 -> 2342) and fullhelm.lua (2342 + 2156 -> 2343)

local HELM_PIECES = { 3222, 3223, 3224, 3225, 3226, 3227, 3228 }

local makeHelm = Action()

function makeHelm.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	for _, pieceId in ipairs(HELM_PIECES) do
		if player:getItemCount(pieceId) < 1 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You dont have the right pieces to create this.")
			return true
		end
	end

	for _, pieceId in ipairs(HELM_PIECES) do
		player:removeItem(pieceId, 1)
	end

	player:addItem(3229, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You put the pieces together.")
	return true
end

makeHelm:id(3222, 3223, 3224, 3225, 3226, 3227, 3228)
makeHelm:register()

local fullHelm = Action()

function fullHelm.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if target and target:isItem() and target:getId() == 3039 then
		item:transform(3230)
		item:decay()
		target:remove(1)
		toPosition:sendMagicEffect(34)
		local ppos = player:getPosition()
		ppos:sendMagicEffect(11)
		ppos:sendMagicEffect(13)
		ppos:sendMagicEffect(19)
		player:say("~POWER~", TALKTYPE_MONSTER_SAY)
		return true
	end

	player:getPosition():sendMagicEffect(CONST_ME_POFF)
	return true
end

fullHelm:id(3229)
fullHelm:register()
