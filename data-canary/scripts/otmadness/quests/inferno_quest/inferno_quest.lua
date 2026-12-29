-- OtMadness Inferno Quest (Actions + Movements grouped together)
-- Ported from Aries 0.4:
--   Movements: inferno room1/2/3 + ext (4354-4355, 4360-4363), corpsedel (4355, 4361, 4363),
--              inferno step1-8 (4356-4359), infernochamber (4364), infernochamberarchi (4380),
--              infernodrag1-5 (4366-4370)
--   Actions:   enterarchmage (4381), infernotp (6542), infernotp1 (5468), archmagetp1 (2158)

local WALL_BOULDER_ID = 1791
local ROOM_RESET_SECONDS = 120

local function restoreWall(pos, wallId)
	local tile = Tile(pos)
	if tile and not tile:getItemById(wallId) then
		Game.createItem(wallId, 1, pos)
	end
end

-- ---------------------------------------------------------------------------
-- Boss corpse rooms: dropping boss corpse on trigger tile removes wall for 120s
-- ---------------------------------------------------------------------------
local bossRooms = {
	[4354] = { corpseId = 4191, wallPos = Position(712, 413, 8) },
	[4360] = { corpseId = 6323, wallPos = Position(746, 335, 7) },
	[4362] = { corpseId = 6323, wallPos = Position(845, 434, 11) },
}

local bossRoomAdd = MoveEvent()
bossRoomAdd:type("additem")
bossRoomAdd:tileItem(true)

function bossRoomAdd.onAddItem(moveitem, tileitem, position)
	local cfg = bossRooms[tileitem:getActionId()]
	if not cfg or moveitem:getId() ~= cfg.corpseId then
		return true
	end

	moveitem:remove(1)
	local tile = Tile(cfg.wallPos)
	if tile then
		local wall = tile:getItemById(WALL_BOULDER_ID)
		if wall then
			wall:remove(1)
		end
	end
	addEvent(restoreWall, ROOM_RESET_SECONDS * 1000, cfg.wallPos, WALL_BOULDER_ID)
	return true
end

for aid in pairs(bossRooms) do
	bossRoomAdd:aid(aid)
end
bossRoomAdd:register()

-- ---------------------------------------------------------------------------
-- Room exits (StepIn) + corpse/junk cleanup on exit tiles (AddItem)
-- ---------------------------------------------------------------------------
local roomExits = {
	[4355] = Position(712, 412, 8),
	[4361] = Position(747, 335, 7),
	[4363] = Position(845, 435, 11),
	[4364] = Position(839, 377, 8),  -- infernochamber
	[4380] = Position(600, 558, 8),  -- infernochamberarchi
}

local roomExitStep = MoveEvent()
roomExitStep:type("stepin")

function roomExitStep.onStepIn(creature, item, position, fromPosition)
	local dest = roomExits[item:getActionId()]
	if dest then
		creature:teleportTo(dest)
	end
	return true
end

for aid in pairs(roomExits) do
	roomExitStep:aid(aid)
end
roomExitStep:register()

local corpseClean = MoveEvent()
corpseClean:type("additem")
corpseClean:tileItem(true)

function corpseClean.onAddItem(moveitem, tileitem, position)
	if moveitem:getId() ~= WALL_BOULDER_ID then
		moveitem:remove(1)
	end
	return true
end

corpseClean:aid(4355, 4361, 4363)
corpseClean:register()

-- ---------------------------------------------------------------------------
-- Pressure plate step tiles (4356-4359): StepIn removes boulder, StepOut restores
-- ---------------------------------------------------------------------------
local stepPlates = {
	[4356] = Position(665, 401, 7),
	[4357] = Position(667, 382, 7),
	[4358] = Position(673, 401, 7),
	[4359] = Position(729, 335, 7),
}

local plateStepIn = MoveEvent()
plateStepIn:type("stepin")

function plateStepIn.onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() then
		return true
	end
	local wallPos = stepPlates[item:getActionId()]
	if wallPos and item:getId() == 431 then
		item:transform(430)
		local tile = Tile(wallPos)
		if tile then
			local wall = tile:getItemById(WALL_BOULDER_ID)
			if wall then
				wall:remove(1)
			end
		end
	end
	return true
end

local plateStepOut = MoveEvent()
plateStepOut:type("stepout")

function plateStepOut.onStepOut(creature, item, position, fromPosition)
	if not creature:isPlayer() then
		return true
	end
	local wallPos = stepPlates[item:getActionId()]
	if wallPos and item:getId() == 430 then
		item:transform(431)
		restoreWall(wallPos, WALL_BOULDER_ID)
	end
	return true
end

for aid in pairs(stepPlates) do
	plateStepIn:aid(aid)
	plateStepOut:aid(aid)
end
plateStepIn:register()
plateStepOut:register()

-- ---------------------------------------------------------------------------
-- Dragon effect step tiles (4366-4370)
-- ---------------------------------------------------------------------------
local dragonEffects = {
	[4366] = Position(828, 441, 7),
	[4367] = Position(826, 435, 7),
	[4368] = Position(834, 427, 7),
	[4369] = Position(827, 419, 7),
	[4370] = Position(834, 413, 7),
}

local dragonStep = MoveEvent()
dragonStep:type("stepin")

function dragonStep.onStepIn(creature, item, position, fromPosition)
	local pos = dragonEffects[item:getActionId()]
	if pos then
		pos:sendMagicEffect(33)
	end
	return true
end

for aid in pairs(dragonEffects) do
	dragonStep:aid(aid)
end
dragonStep:register()

-- ---------------------------------------------------------------------------
-- Enter Archmage action (aid 4381)
-- ---------------------------------------------------------------------------
local enterArchmage = Action()

function enterArchmage.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	player:teleportTo(Position(599, 1002, 7))
	return true
end

enterArchmage:aid(4381)
enterArchmage:register()

-- ---------------------------------------------------------------------------
-- Inferno & Archmage Teleport Items (6542 consumable; 5468 & 2158 Sissy TP)
-- ---------------------------------------------------------------------------
local infernoTpConsumable = Action()

function infernoTpConsumable.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getCondition(CONDITION_INFIGHT) then
		player:sendCancelMessage("You're in battle.")
		return true
	end
	if player:getVocation():getId() >= 40 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Gangsters and sissys may not use this item.")
		return true
	end
	item:remove(1)
	local dest = Position(831, 441, 7)
	player:teleportTo(dest)
	dest:sendMagicEffect(17)
	dest:sendMagicEffect(6)
	dest:sendMagicEffect(36)
	player:say("Ahh It Burns so good!", TALKTYPE_MONSTER_SAY)
	return true
end

infernoTpConsumable:id(6542)
infernoTpConsumable:register()

local sissyBossTp = Action()

function sissyBossTp.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if player:getCondition(CONDITION_INFIGHT) then
		player:sendCancelMessage("You're in battle.")
		return true
	end
	if player:getVocation():getId() <= 50 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Only Sissy's can use this item..")
		return true
	end

	if item:getId() == 5467 then
		local dest = Position(601, 574, 7)
		player:teleportTo(dest)
		dest:sendMagicEffect(17)
		dest:sendMagicEffect(6)
		dest:sendMagicEffect(36)
		player:say("Ahh It Burns so good!", TALKTYPE_MONSTER_SAY)
	elseif item:getId() == 3041 then
		local dest = Position(600, 515, 7)
		player:teleportTo(dest)
		dest:sendMagicEffect(42)
		dest:sendMagicEffect(52)
		player:say("Brrrr!!!", TALKTYPE_MONSTER_SAY)
	end
	return true
end

sissyBossTp:id(5467, 3041)
sissyBossTp:register()
