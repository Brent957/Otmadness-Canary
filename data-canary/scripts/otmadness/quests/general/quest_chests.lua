-- OtMadness Universal Quest Chest System
-- Ported from Aries 0.4 quest.lua (itemids 1740, 1747, 1748, 1749, 1770, 7775)
-- Chest uniqueId = reward item ID (auto-remapped for 8251-8274 legacy IDs); actionId = count (default 1).

local questChest = Action()

function questChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local prize = item:getUniqueId()
	if prize <= 0 or prize >= 65000 then
		return false
	end

	-- Do not hijack dedicated uniqueIds belonging to Annihilator / Ice / Arena / Wall Levers
	if (prize >= 5000 and prize <= 5034) or (prize >= 7002 and prize <= 7003) or (prize >= 7100 and prize <= 7104) then
		return false
	end

	local mappedPrize = OtMadness.remapItemId(prize)
	local itemType = ItemType(mappedPrize)
	if itemType:getId() == 0 then
		return false
	end

	if player:getStorageValue(prize) ~= -1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It is empty.")
		return true
	end

	local count = item:getActionId()
	if count <= 1 then
		count = 1
	end

	local name = itemType:getName()
	if count > 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found " .. count .. " " .. name .. ".")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a " .. name .. ".")
	end

	player:addItem(mappedPrize, count)
	player:setStorageValue(prize, 1)
	return true
end

questChest:id(2472, 2480, 2481, 2482, 2519, 691)
questChest:register()
