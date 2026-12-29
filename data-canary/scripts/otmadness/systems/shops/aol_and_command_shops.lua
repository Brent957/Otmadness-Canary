-- OtMadness AOL Shop Levers & Quick-Buy TalkActions (grouped together)
-- Ported from Aries 0.4:
--   Actions:     archaol (2080), infaol (2081), ikaol (2082), assaol (2083), light (2084),
--                demonaol (2085), gladaol (2086), lodaol (2087), dragsaol (2088), mraol (2089)
--   TalkActions: !buyinfernoaol, !buyarchmageaol, !buypowergem, !buytools, !buyrunes

-- ---------------------------------------------------------------------------
-- AOL & MR Shop Levers (aid 2080-2089)
-- ---------------------------------------------------------------------------
local aolLevers = {
	[2080] = { costId = 841, costCount = 20,  giveId = 3082, msg = "Frodo: Here is your archmages amulet!" },
	[2081] = { costId = 841, costCount = 1,   giveId = 817, msg = "Frodo: Here is your inferno amulet!" },
	[2082] = { costId = 6526, costCount = 90,  giveId = 815, msg = "Frodo: Here is your ice kings amulet!" },
	[2083] = { costId = 6526, costCount = 80,  giveId = 814, msg = "Frodo: Here is your assassins amulet!" },
	[2084] = { costId = 6526, costCount = 70,  giveId = 816, msg = "Frodo: Here is your lightning lords amulet!" },
	[2085] = { costId = 6526, costCount = 60,  giveId = 3081, msg = "Frodo: Here is your amulet of loss!" },
	[2086] = { costId = 6526, costCount = 40,  giveId = 3014, msg = "Frodo: Here is your gladiators amulet!" },
	[2087] = { costId = 6526, costCount = 30,  giveId = 3013, msg = "Frodo: Here is your bling bling amulet!" },
	[2088] = { costId = 6526, costCount = 10,  giveId = 3085, msg = "Frodo: Here is your dragon slayers amulet!" },
	[2089] = { costId = 3043, costCount = 200, giveId = 3163, msg = "Frodo: Here is your mr!" },
}

local aolLeverAction = Action()

function aolLeverAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local cfg = aolLevers[item:getActionId()]
	if not cfg then
		return false
	end

	if player:removeItem(cfg.costId, cfg.costCount) then
		player:addItem(cfg.giveId, 1)
		player:sendTextMessage(MESSAGE_LOOK, cfg.msg)
	else
		player:sendTextMessage(MESSAGE_LOOK, "Frodo: Sorry, you do not have enough money.")
	end
	return true
end

for aid in pairs(aolLevers) do
	aolLeverAction:aid(aid)
end
aolLeverAction:register()

-- ---------------------------------------------------------------------------
-- Quick-Buy TalkActions: !buyinfernoaol, !buyarchmageaol, !buypowergem
-- ---------------------------------------------------------------------------
local quickBuys = {
	["!buyinfernoaol"]  = { costId = 841, costCount = 1,  giveId = 817, msg = "Frodo: Here is your inferno amulet!" },
	["!buyarchmageaol"] = { costId = 841, costCount = 20, giveId = 3082, msg = "Frodo: Here is your archmages amulet!" },
	["!buypowergem"]    = { costId = 836, costCount = 1,  giveId = 3039, msg = "Frodo: Here is your power gem!" },
}

local quickBuyTalk = TalkAction("!buyinfernoaol", "!buyarchmageaol", "!buypowergem")

function quickBuyTalk.onSay(player, words, param)
	local cfg = quickBuys[words:lower()]
	if not cfg then
		return true
	end
	if player:removeItem(cfg.costId, cfg.costCount) then
		player:addItem(cfg.giveId, 1)
		player:sendTextMessage(MESSAGE_LOOK, cfg.msg)
	else
		player:sendTextMessage(MESSAGE_LOOK, "Frodo: Sorry, you do not have enough money.")
	end
	return true
end

quickBuyTalk:separator(" ")
quickBuyTalk:groupType("normal")
quickBuyTalk:register()

-- ---------------------------------------------------------------------------
-- Starter Kit TalkActions: !buytools & !buyrunes (60-minute cooldown)
-- ---------------------------------------------------------------------------
local buyTools = TalkAction("!buytools")

function buyTools.onSay(player, words, param)
	if player:getStorageValue(59959) >= os.time() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You can only use this function once every 60 minutes.")
		return true
	end
	local bp = player:addItem(2854, 1)
	if bp then
		bp:addItem(3350, 1)
		bp:addItem(3249, 1)
		bp:addItem(2972, 1)
		bp:addItem(646, 1)
		bp:addItem(5710, 1)
		bp:addItem(3349, 1)
		bp:addItem(3446, 1)
	end
	player:setStorageValue(59959, os.time() + 3600)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Frodo: Here are your tools!")
	return true
end

buyTools:separator(" ")
buyTools:groupType("normal")
buyTools:register()

local buyRunes = TalkAction("!buyrunes")

function buyRunes.onSay(player, words, param)
	if player:getStorageValue(59969) >= os.time() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You can only use this function once every 60 minutes.")
		return true
	end
	local bp = player:addItem(2854, 1)
	if bp then
		bp:addItem(3155, 1)
		bp:addItem(3160, 1)
		bp:addItem(3191, 1)
		bp:addItem(3200, 1)
	end
	player:setStorageValue(59969, os.time() + 3600)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Frodo: Here are your runes!")
	return true
end

buyRunes:separator(" ")
buyRunes:groupType("normal")
buyRunes:register()
