-- OtMadness Mining System (Pick Action + TalkActions grouped together)
-- Ported from Aries 0.4:
--   Actions:     mining.lua (itemid 2553)
--   TalkActions: !learnmineskill, !buyminingskill, !mineskill, !skillmining

local STORAGE_CAN_MINE = 40001
local STORAGE_SKILL = 40002
local STORAGE_TRIES = 40003
local STORAGE_PICK_USES = 40004
local SKILL_MULTIPLIER = 1.5

-- ---------------------------------------------------------------------------
-- Pick Mining Action (itemid 2553)
-- ---------------------------------------------------------------------------
local pickMining = Action()

function pickMining.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target or not target:isItem() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need to be in a Mine!")
		return true
	end

	local targetId = target:getId()
	if targetId == 427 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "This mine is empty!")
		return true
	end

	local canMine = player:getStorageValue(STORAGE_CAN_MINE)
	local skill = player:getStorageValue(STORAGE_SKILL)
	if canMine <= 0 or skill < 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need to learn mining first!")
		return true
	end

	if targetId ~= 426 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You need to be in a Mine!")
		return true
	end

	local tries = math.max(0, player:getStorageValue(STORAGE_TRIES))
	local pickUses = math.max(0, player:getStorageValue(STORAGE_PICK_USES))
	local brokePick = math.random(20, 40)
	local needTries = math.ceil(skill * skill * SKILL_MULTIPLIER - 1)

	if pickUses >= brokePick then
		item:remove(1)
		toPosition:sendMagicEffect(CONST_ME_POFF)
		player:setStorageValue(STORAGE_PICK_USES, 0)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your pick has been damaged and broke...")
		return true
	end

	player:setStorageValue(STORAGE_PICK_USES, pickUses + 1)

	local function addMiningTry()
		local newTries = tries + 1
		if newTries >= needTries then
			local newSkill = skill + 1
			player:setStorageValue(STORAGE_SKILL, newSkill)
			player:setStorageValue(STORAGE_TRIES, 0)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You advanced in mining! Your mining skill is now " .. newSkill .. "!")
		else
			player:setStorageValue(STORAGE_TRIES, newTries)
		end
	end

	local rand = math.random(1, 100)
	if rand <= 20 then
		player:addItem(5880, 1)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found 1 iron ore!")
		addMiningTry()
	elseif rand <= 50 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Found nothing!")
	elseif rand <= 73 then
		player:addItem(5880, 2)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found 2 iron ore!")
		addMiningTry()
	elseif rand <= 78 then
		player:addItem(1781, 2)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found 2 stones!")
	elseif rand < 85 then
		target:transform(427)
		target:decay()
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "This mine is empty!")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Found nothing!")
	end

	return true
end

pickMining:id(3456)
pickMining:register()

-- ---------------------------------------------------------------------------
-- TalkActions: !learnmineskill, !buyminingskill, !mineskill, !skillmining
-- ---------------------------------------------------------------------------
local learnMine = TalkAction("!learnmineskill")

function learnMine.onSay(player, words, param)
	if player:removeItem(836, 5) then
		player:setStorageValue(STORAGE_CAN_MINE, 1)
		player:setStorageValue(STORAGE_SKILL, 1)
		player:setStorageValue(STORAGE_TRIES, 0)
		player:setStorageValue(STORAGE_PICK_USES, 0)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have learned to mine!")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your a little short, why dont you go dig in the sand.")
	end
	return true
end

learnMine:separator(" ")
learnMine:groupType("normal")
learnMine:register()

local buyMine = TalkAction("!buyminingskill")

function buyMine.onSay(player, words, param)
	if player:getStorageValue(STORAGE_CAN_MINE) == 1 then
		player:sendTextMessage(MESSAGE_LOOK, "OTMadness: You have already learned that skill.")
	elseif player:removeItem(6526, 10) then
		player:setStorageValue(STORAGE_CAN_MINE, 1)
		player:setStorageValue(STORAGE_SKILL, 1)
		player:setStorageValue(STORAGE_TRIES, 0)
		player:setStorageValue(STORAGE_PICK_USES, 0)
		player:sendTextMessage(MESSAGE_LOOK, "OTMadness: You have learned how to mine!")
	else
		player:sendTextMessage(MESSAGE_LOOK, "OTMadness: Sorry, you dont have enough madness coins.")
	end
	return true
end

buyMine:separator(" ")
buyMine:groupType("normal")
buyMine:register()

local checkMine = TalkAction("!mineskill", "!skillmining")

function checkMine.onSay(player, words, param)
	if player:getStorageValue(STORAGE_CAN_MINE) > 0 then
		local skill = math.max(1, player:getStorageValue(STORAGE_SKILL))
		local tries = math.max(0, player:getStorageValue(STORAGE_TRIES))
		local needed = math.ceil(skill * skill * SKILL_MULTIPLIER)
		local pctDone = math.ceil(100 / needed * tries)
		local pctLeft = math.max(1, 100 - pctDone)
		player:sendTextMessage(
			MESSAGE_EVENT_ADVANCE,
			"Your Miningskill is " .. skill .. " now! For Skill " .. (skill + 1) .. " you have " .. pctLeft .. "% to go."
		)
	else
		player:sendCancelMessage("You dont know how to mine!")
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
	end
	return true
end

checkMine:separator(" ")
checkMine:groupType("normal")
checkMine:register()
