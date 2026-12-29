-- OtMadness VIP & Teleport Rune System (Actions + TalkActions grouped together)
-- Ported from Aries 0.4:
--   Actions:     viprune (2366), teleportrune (5892)
--   TalkActions: !vipcommands, !teletemple, !telehouse, !telebizmo, !telebazma, !telebling,
--                !telechuck, !teledemon, !telelight, !teleass, !teleice, !teleinf, !telearch

-- ---------------------------------------------------------------------------
-- VIP Area Rune (2366) & Temple Teleport Rune (5892)
-- ---------------------------------------------------------------------------
local vipRune = Action()

function vipRune.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getCondition(CONDITION_INFIGHT) then
		player:sendCancelMessage("You're in battle.")
		return true
	end
	local dest = Position(1877, 1366, 7)
	player:teleportTo(dest)
	player:say("Welcome to the Vip Area!!", TALKTYPE_MONSTER_SAY)
	dest:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

vipRune:id(3254)
vipRune:register()

local tpRune = Action()

function tpRune.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getCondition(CONDITION_INFIGHT) then
		player:sendCancelMessage("You're in battle.")
		return true
	end
	local dest = Position(999, 1006, 13)
	player:teleportTo(dest)
	dest:sendMagicEffect(35)
	return true
end

tpRune:id(5892)
tpRune:register()

-- ---------------------------------------------------------------------------
-- !vipcommands Info TalkAction
-- ---------------------------------------------------------------------------
local vipCmds = TalkAction("!vipcommands")

function vipCmds.onSay(player, words, param)
	if player:getLevel() <= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Sorry, you need level 2 to use this function.")
		return true
	end
	local lines = {
		"Vip Commands:",
		"!teletemple, !telehouse",
		"!telebizmo, !telebazma, !telebling, !telechuck",
		"!teledemon, !telelight, !teleass",
		"Staff/High VIP: !teleice, !teleinf, !telearch",
	}
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, table.concat(lines, "\n"))
	return true
end

vipCmds:separator(" ")
vipCmds:groupType("normal")
vipCmds:register()

-- ---------------------------------------------------------------------------
-- VIP & Staff Teleport TalkActions
-- Aries access 3 -> Senior Tutor / VIP / GM / GOD (accountType >= ACCOUNT_TYPE_SENIORTUTOR)
-- Aries access 5 -> GM / GOD (accountType >= ACCOUNT_TYPE_GAMEMASTER)
-- ---------------------------------------------------------------------------
local vipTeleports = {
	["!teletemple"] = { pos = Position(999, 995, 7), minAccount = ACCOUNT_TYPE_SENIORTUTOR },
	["!telebizmo"]  = { pos = Position(599, 980, 7), minAccount = ACCOUNT_TYPE_SENIORTUTOR },
	["!telebazma"]  = { pos = Position(599, 932, 7), minAccount = ACCOUNT_TYPE_SENIORTUTOR },
	["!telebling"]  = { pos = Position(599, 888, 7), minAccount = ACCOUNT_TYPE_SENIORTUTOR },
	["!telechuck"]  = { pos = Position(599, 857, 7), minAccount = ACCOUNT_TYPE_SENIORTUTOR },
	["!teledemon"]  = { pos = Position(599, 818, 7), minAccount = ACCOUNT_TYPE_SENIORTUTOR },
	["!telelight"]  = { pos = Position(599, 747, 7), minAccount = ACCOUNT_TYPE_SENIORTUTOR },
	["!teleass"]    = { pos = Position(599, 703, 7), minAccount = ACCOUNT_TYPE_SENIORTUTOR },
	["!teleice"]    = { pos = Position(600, 632, 7), minAccount = ACCOUNT_TYPE_GAMEMASTER },
	["!teleinf"]    = { pos = Position(601, 574, 7), minAccount = ACCOUNT_TYPE_GAMEMASTER },
	["!telearch"]   = { pos = Position(600, 517, 7), minAccount = ACCOUNT_TYPE_GAMEMASTER },
}

local vipTpTalk = TalkAction(
	"!teletemple", "!telehouse", "!telebizmo", "!telebazma", "!telebling",
	"!telechuck", "!teledemon", "!telelight", "!teleass", "!teleice", "!teleinf", "!telearch"
)

function vipTpTalk.onSay(player, words, param)
	local key = words:lower()
	if player:getCondition(CONDITION_INFIGHT) then
		player:sendCancelMessage("You're in battle.")
		return true
	end

	if key == "!telehouse" then
		if player:getAccountType() < ACCOUNT_TYPE_SENIORTUTOR and not player:getGroup():getAccess() then
			player:sendCancelMessage("You do not have VIP access.")
			return true
		end
		local house = player:getHouse()
		if not house then
			player:sendCancelMessage("You do not own a house.")
			return true
		end
		local entry = house:getExitPosition()
		player:teleportTo(entry)
		entry:sendMagicEffect(35)
		return true
	end

	local cfg = vipTeleports[key]
	if not cfg then
		return true
	end

	if player:getAccountType() < cfg.minAccount and not player:getGroup():getAccess() then
		player:sendCancelMessage("You do not have access to this teleport.")
		return true
	end

	player:teleportTo(cfg.pos)
	cfg.pos:sendMagicEffect(35)
	return true
end

vipTpTalk:separator(" ")
vipTpTalk:groupType("normal")
vipTpTalk:register()
