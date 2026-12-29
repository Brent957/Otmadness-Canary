-- OtMadness Vocation, Promotion & Addon System (Actions + TalkActions grouped together)
-- Ported from Aries 0.4:
--   TalkActions: !buypromotion, !buysecondpromotion, !buyaddon
--   Actions:     promo2 (1968), infernopromo (2345), vocationgangster (1985),
--                vocationsissy (2350), vocationsupergangster (5884),
--                makepromo (2217, 5810, 2402, 5080, 6561, 5947), pre (2306)

-- ---------------------------------------------------------------------------
-- TalkActions: !buypromotion, !buysecondpromotion, !buyaddon
-- ---------------------------------------------------------------------------
local buyPromo = TalkAction("!buypromotion")

function buyPromo.onSay(player, words, param)
	local vocId = player:getVocation():getId()
	if vocId > 4 or vocId < 1 then
		player:sendTextMessage(MESSAGE_LOOK, "Johnny: Sorry, you are already promoted..")
	elseif player:getLevel() < 8 then
		player:sendTextMessage(MESSAGE_LOOK, "Johnny: Sorry, you need level 8 to buy promotion.")
	else
		player:setVocation(Vocation(vocId + 4))
		player:sendTextMessage(MESSAGE_LOOK, "Johnny: You are now promoted!")
	end
	return true
end

buyPromo:separator(" ")
buyPromo:groupType("normal")
buyPromo:register()

local buyPromo2 = TalkAction("!buysecondpromotion")

function buyPromo2.onSay(player, words, param)
	if player:removeItem(841, 10) then
		player:addItem(2834, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Here is your promotion.")
	else
		player:sendCancelMessage("Sorry, you do not have enough money.")
	end
	return true
end

buyPromo2:separator(" ")
buyPromo2:groupType("normal")
buyPromo2:register()

local CLASSIC_MALE_OUTFITS = { 128, 129, 130, 131, 132, 133, 134, 143, 144, 145, 146, 151, 152, 153, 154, 251, 268, 273, 278, 289 }
local CLASSIC_FEMALE_OUTFITS = { 136, 137, 138, 139, 140, 141, 142, 147, 148, 149, 150, 155, 156, 157, 158, 252, 269, 270, 279, 288 }

local buyAddon = TalkAction("!buyaddon")

function buyAddon.onSay(player, words, param)
	if player:removeMoney(1000000) then
		local list = (player:getSex() == PLAYERSEX_FEMALE) and CLASSIC_FEMALE_OUTFITS or CLASSIC_MALE_OUTFITS
		for _, lookType in ipairs(list) do
			player:addOutfitAddon(lookType, 3)
		end
		player:sendTextMessage(MESSAGE_LOOK, "Varkhal: Here are your addons!")
	else
		player:sendTextMessage(MESSAGE_LOOK, "Varkhal: Sorry, you do not have enough money.")
	end
	return true
end

buyAddon:separator(" ")
buyAddon:groupType("normal")
buyAddon:register()

-- ---------------------------------------------------------------------------
-- Promotion Scrolls & Vocation Change Items
-- ---------------------------------------------------------------------------
local promo2Item = Action()

function promo2Item.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local vocId = player:getVocation():getId()
	if vocId < 5 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you need to have the first promotion in order to buy the second..")
	elseif vocId > 8 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you need to have the first promotion first..")
	elseif player:getLevel() < 8 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you need level 8 to receive this promotion.")
	else
		player:setVocation(Vocation(vocId + 4))
		player:sendTextMessage(MESSAGE_LOOK, "You have been promoted!")
		item:remove(1)
	end
	return true
end

promo2Item:id(2834)
promo2Item:register()

local infernoPromoItem = Action()

function infernoPromoItem.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local vocId = player:getVocation():getId()
	if vocId > 16 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you are already promoted..")
	elseif vocId < 13 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you need to have the third promotion first..")
	elseif player:getLevel() < 350000 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you need level 350k to receive this promotion.")
	else
		player:setVocation(Vocation(vocId + 4))
		player:sendTextMessage(MESSAGE_LOOK, "You have been promoted!")
		item:remove(1)
	end
	return true
end

infernoPromoItem:id(3232)
infernoPromoItem:register()

-- Tome of Destiny (1985 -> Gangster 50), Sword Hilt (2350 -> Sissy 51), Spirit Container (5884 -> Demi-God 60)
local vocItems = {
	[2851] = { reqVoc = 1, targetVoc = 50, reqMsg = "Sorry, You must be a sorcerer to use this item." },
	[3237] = { reqVoc = 4, targetVoc = 51, reqMsg = "Sorry, You must be a knight to use this item." },
	[4853] = { reqVoc = 1, targetVoc = 60, reqMsg = "Sorry, You must be a sorcerer to use this item." },
}

local vocChangeAction = Action()

function vocChangeAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local cfg = vocItems[item:getId()]
	if not cfg then
		return false
	end
	if player:getVocation():getId() ~= cfg.reqVoc then
		player:sendTextMessage(MESSAGE_LOOK, cfg.reqMsg)
	elseif player:getLevel() > 50 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you must be level 50 or lower to use.")
	else
		player:setVocation(Vocation(cfg.targetVoc))
		player:sendTextMessage(MESSAGE_LOOK, "Your vocation has been changed!")
		item:remove(1)
	end
	return true
end

vocChangeAction:id(2851, 3237, 4853)
vocChangeAction:register()

-- Combine 2 of each (5080, 2217, 5810, 6561, 2402, 5947) -> Spirit Container (5884)
local MAKE_PROMO_PARTS = { 5080, 3101, 5810, 6561, 3290, 5947 }

local makePromoAction = Action()

function makePromoAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	for _, partId in ipairs(MAKE_PROMO_PARTS) do
		if player:getItemCount(partId) < 2 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You dont have the right items to create this.")
			return true
		end
	end

	for _, partId in ipairs(MAKE_PROMO_PARTS) do
		player:removeItem(partId, 2)
	end

	player:addItem(4853, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "woooah")
	return true
end

makePromoAction:id(3101, 5810, 3290, 5080, 6561, 5947)
makePromoAction:register()

-- Prestige Rune (2306 -> resets level 500+ Magus [13] to Gangster [50])
local prestigeAction = Action()

function prestigeAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getLevel() >= 500 and player:getVocation():getId() == 13 then
		local currentExp = player:getExperience()
		if currentExp > 1846450 then
			player:removeExperience(currentExp - 1846450, false)
		end
		player:setVocation(Vocation(50))
		player:addHealth(269)
		player:addMana(119)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have prestiged into a Gangster!")
		return true
	end
	player:sendCancelMessage("You must be at least level 500 and a Magus to use this.")
	return true
end

prestigeAction:id(3193)
prestigeAction:register()
