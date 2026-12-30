-- OtMadness Ice Witch / Ice King / Archmage Ice Wall Quest
-- Grouped Actions, Movements, and TalkAction ("exori flam" meltwall)
-- Ported from Aries 0.4:
--   Actions:     icewitch (uid 7100), icechest (uid 7101)
--   Movements:   icewitch (4340), icecode (4341), icetrap (4342), promo3 (4343),
--                icechest/corpsedelik (4344), archiceext1-7 + corpsedelarchice (4373-4379)
--   TalkActions: meltwall ("exori flam")

local ICE_BOSS_WALL_ID = 6966
local ICE_BOSS_CORPSE_ID = 7282
local ICE_BOSS_WALL_POS = Position(808, 713, 9)
local ARCHICE_WALL_ID = 6731
local THIN_ICE_WALL_ID = 6729

local function restoreIceWall(pos, wallId)
	local tile = Tile(pos)
	if tile and not tile:getItemById(wallId) then
		Game.createItem(wallId, 1, pos)
	end
end

-- ---------------------------------------------------------------------------
-- Ice Witch Crack Action (uid 7100)
-- ---------------------------------------------------------------------------
local iceWitchAction = Action()

function iceWitchAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if item:getId() == 7310 then
		item:transform(7309)
		Game.createItem(5259, 1, Position(805, 774, 7))
		player:say("~Crack~", TALKTYPE_MONSTER_SAY)
		return true
	end
	player:sendCancelMessage("Sorry, not possible.")
	return true
end

iceWitchAction:uid(7100)
iceWitchAction:register()

-- ---------------------------------------------------------------------------
-- Ice King Promotion Chest (uid 7101) - 3rd promotion (voc 9..12 -> 13..16)
-- ---------------------------------------------------------------------------
local iceChestAction = Action()

function iceChestAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local vocId = player:getVocation():getId()
	if vocId > 12 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you are already promoted..")
	elseif vocId < 9 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you need to have the second promotion first..")
	elseif player:getLevel() < 250000 then
		player:sendTextMessage(MESSAGE_LOOK, "Sorry, you need level 250k to recieve this promotion.")
	else
		player:setVocation(Vocation(vocId + 4))
		player:sendTextMessage(MESSAGE_LOOK, "You have been promoted!")
	end
	return true
end

iceChestAction:uid(7101)
iceChestAction:register()

-- ---------------------------------------------------------------------------
-- Ice Quest StepIn teleports & hint tile (4340, 4341, 4342, 4344)
-- ---------------------------------------------------------------------------
local iceStepIn = MoveEvent()
iceStepIn:type("stepin")

function iceStepIn.onStepIn(creature, item, position, fromPosition)
	local aid = item:getActionId()
	if aid == 4340 then
		creature:teleportTo(Position(818, 789, 8))
	elseif aid == 4341 then
		if creature:isPlayer() then
			local tile = Tile(Position(808, 763, 8))
			if tile and tile:getItemById(THIN_ICE_WALL_ID) then
				creature:sendTextMessage(MESSAGE_EVENT_ADVANCE, "This wall seems thin, mabee something can melt it?")
			end
		end
	elseif aid == 4342 then
		creature:teleportTo(Position(808, 718, 9))
	elseif aid == 4344 then
		creature:teleportTo(Position(808, 712, 9))
	end
	return true
end

iceStepIn:aid(4340, 4341, 4342, 4344)
iceStepIn:register()

-- ---------------------------------------------------------------------------
-- Ice King Boss Corpse wall opener (aid 4343) + corpse cleaner (aid 4344)
-- ---------------------------------------------------------------------------
local icePromo3Add = MoveEvent()
icePromo3Add:type("additem")

function icePromo3Add.onAddItem(moveitem, tileitem, position)
	if moveitem:getId() == ICE_BOSS_CORPSE_ID then
		local tile = Tile(ICE_BOSS_WALL_POS)
		if tile then
			local wall = tile:getItemById(ICE_BOSS_WALL_ID)
			if wall then
				wall:remove(1)
			end
		end
		addEvent(restoreIceWall, 10 * 1000, ICE_BOSS_WALL_POS, ICE_BOSS_WALL_ID)
	end
	return true
end

icePromo3Add:aid(4343)
icePromo3Add:register()

local function removeNonWallItem(pos, itemId)
	local tile = Tile(pos)
	if not tile then
		return
	end
	local item = tile:getItemById(itemId)
	if item then
		item:remove(1)
	end
end

local iceCorpseClean = MoveEvent()
iceCorpseClean:type("additem")

function iceCorpseClean.onAddItem(moveitem, tileitem, position)
	local itemId = moveitem:getId()
	if itemId ~= ICE_BOSS_WALL_ID then
		addEvent(removeNonWallItem, 100, position, itemId)
	end
	return true
end

iceCorpseClean:aid(4344)
iceCorpseClean:register()

-- ---------------------------------------------------------------------------
-- Archmage Ice Wall Exits (4373-4379) + Corpse Cleanup
-- ---------------------------------------------------------------------------
local archIceExits = {
	[4373] = { wall = Position(599, 907, 7), dest = Position(599, 906, 7) },
	[4374] = { wall = Position(598, 905, 7), dest = Position(598, 904, 7) },
	[4375] = { wall = Position(599, 903, 7), dest = Position(599, 902, 7) },
	[4376] = { wall = Position(597, 901, 7), dest = Position(597, 900, 7) },
	[4377] = { wall = Position(601, 899, 7), dest = Position(601, 898, 7) },
	[4378] = { wall = Position(600, 897, 7), dest = Position(600, 896, 7) },
	[4379] = { wall = Position(599, 894, 7), dest = Position(599, 893, 7) },
}

local archIceStep = MoveEvent()
archIceStep:type("stepin")

function archIceStep.onStepIn(creature, item, position, fromPosition)
	local cfg = archIceExits[item:getActionId()]
	if cfg then
		creature:teleportTo(cfg.dest)
		restoreIceWall(cfg.wall, ARCHICE_WALL_ID)
	end
	return true
end

local archIceClean = MoveEvent()
archIceClean:type("additem")

function archIceClean.onAddItem(moveitem, tileitem, position)
	local itemId = moveitem:getId()
	if itemId ~= ARCHICE_WALL_ID then
		addEvent(removeNonWallItem, 100, position, itemId)
	end
	return true
end

for aid in pairs(archIceExits) do
	archIceStep:aid(aid)
	archIceClean:aid(aid)
end
archIceStep:register()
archIceClean:register()

-- ---------------------------------------------------------------------------
-- TalkAction "exori flam" (meltwall) - returns true so normal spell still casts!
-- ---------------------------------------------------------------------------
local meltWalls = {
	{ stand = Position(808, 764, 8), wall = Position(808, 763, 8), wallId = THIN_ICE_WALL_ID },
	{ stand = Position(599, 908, 7), wall = Position(599, 907, 7), wallId = ARCHICE_WALL_ID },
	{ stand = Position(598, 906, 7), wall = Position(598, 905, 7), wallId = ARCHICE_WALL_ID },
	{ stand = Position(599, 904, 7), wall = Position(599, 903, 7), wallId = ARCHICE_WALL_ID },
	{ stand = Position(597, 902, 7), wall = Position(597, 901, 7), wallId = ARCHICE_WALL_ID },
	{ stand = Position(601, 900, 7), wall = Position(601, 899, 7), wallId = ARCHICE_WALL_ID },
	{ stand = Position(600, 898, 7), wall = Position(600, 897, 7), wallId = ARCHICE_WALL_ID },
	{ stand = Position(599, 895, 7), wall = Position(599, 894, 7), wallId = ARCHICE_WALL_ID },
}

OtMadness = OtMadness or {}
function OtMadness.tryMeltIceWall(player)
	if not player then
		return
	end
	local ppos = player:getPosition()
	for _, entry in ipairs(meltWalls) do
		if ppos.z == entry.stand.z and ppos.x == entry.stand.x and ppos.y == entry.stand.y then
			local tile = Tile(entry.wall)
			if tile then
				local wall = tile:getItemById(entry.wallId)
				if wall then
					wall:remove(1)
					entry.wall:sendMagicEffect(CONST_ME_HITBYFIRE)
					player:say("EXORIFLAM", TALKTYPE_MONSTER_SAY)
					break
				end
			end
		end
	end
end
