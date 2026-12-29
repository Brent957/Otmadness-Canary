-- OtMadness Custom Currency Ladder
-- Ported from Aries 0.4: crystal.lua (2160), madness.lua (6527), peanut.lua (7910), walnut.lua (7909)
-- Chain:
--   100x Crystal Coin (2160) -> 1x Madness Coin (6527)  |  <100x -> 100x Platinum Coin (2152)
--   100x Madness Coin (6527) -> 1x Epic Peanut (7910)   |  <100x -> 100x Crystal Coin (2160)
--   100x Epic Peanut (7910)  -> 1x Epic Walnut (7909)   |  <100x -> 100x Madness Coin (6527)
--   100x Epic Walnut (7909)  -> Random Helmet of the Ancients Piece (2335-2341)
--   <100x Epic Walnut (7909) -> 100x Epic Peanut (7910)

local helmPieces = {
	{ id = 3222, name = "an eye guard" },
	{ id = 3223, name = "a gem socket" },
	{ id = 3224, name = "a left horn" },
	{ id = 3225, name = "a right horn" },
	{ id = 3226, name = "a skull guard" },
	{ id = 3227, name = "a mouth guard" },
	{ id = 3228, name = "a crown mount" },
}

local currencyExchange = Action()

function currencyExchange.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local id = item:getId()
	local count = item:getCount()

	if id == 3043 then
		if count == 100 then
			item:remove(100)
			player:addItem(6526, 1)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have changed 100 crystal coins to 1 madness coin.")
		else
			item:remove(1)
			player:addItem(3035, 100)
		end
		return true
	elseif id == 6526 then
		if count == 100 then
			item:remove(100)
			player:addItem(841, 1)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have changed 100 madness coins to 1 epic peanut.")
		else
			item:remove(1)
			player:addItem(3043, 100)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have changed 1 madness coin to 100 crystal coins.")
		end
		return true
	elseif id == 841 then
		if count == 100 then
			item:remove(100)
			player:addItem(836, 1)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have changed 100 epic peanuts to 1 epic walnut.")
		else
			item:remove(1)
			player:addItem(6526, 100)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have changed 1 epic peanut to 100 madness coins.")
		end
		return true
	elseif id == 836 then
		if count == 100 then
			local piece = helmPieces[math.random(#helmPieces)]
			item:remove(100)
			player:addItem(piece.id, 1)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have obtained " .. piece.name .. ".")
		else
			item:remove(1)
			player:addItem(841, 100)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have changed 1 epic walnut to 100 epic peanuts.")
		end
		return true
	end

	return false
end

currencyExchange:id(3043, 6526, 841, 836)
currencyExchange:register()
