-- OtMadness PvP Arenas 1, 2 & 3 (Actions + Movements grouped together)
-- Ported from Aries 0.4:
--   Actions:   arena (uid 7102), arena2 (uid 7103), arena3 (uid 7104)
--   Movements: arenaent/arena/arenaexit (4345-4347), arena2ent/arena2/arena2exit (4348-4350),
--              arena3ent/arena3/arena3exit (4351-4353), corpsedelarena (4371)

local ARENA_WALL_ID = 1772
local CORPSE_MALE = 4240
local CORPSE_FEMALE = 4247

local arenas = {
	{
		leverUid = 7102,
		entAid = 4345,
		corpseAid = 4346,
		exitAid = 4347,
		kickPos = Position(704, 694, 7),
		wallPos = Position(704, 700, 7),
		gate1Pos = Position(702, 698, 7),
		gate2Pos = Position(706, 698, 7),
		p1Stand = Position(703, 697, 7),
		p2Stand = Position(705, 697, 7),
		p1Dest = Position(698, 713, 7),
		p2Dest = Position(710, 701, 7),
		fromX = 697, toX = 711, fromY = 699, toY = 714, z = 7,
	},
	{
		leverUid = 7103,
		entAid = 4348,
		corpseAid = 4349,
		exitAid = 4350,
		kickPos = Position(679, 694, 7),
		wallPos = Position(679, 700, 7),
		gate1Pos = Position(677, 698, 7),
		gate2Pos = Position(681, 698, 7),
		p1Stand = Position(678, 697, 7),
		p2Stand = Position(680, 697, 7),
		p1Dest = Position(673, 713, 7),
		p2Dest = Position(685, 701, 7),
		fromX = 672, toX = 686, fromY = 699, toY = 714, z = 7,
	},
	{
		leverUid = 7104,
		entAid = 4351,
		corpseAid = 4352,
		exitAid = 4353,
		kickPos = Position(729, 694, 7),
		wallPos = Position(729, 700, 7),
		gate1Pos = Position(727, 698, 7),
		gate2Pos = Position(731, 698, 7),
		p1Stand = Position(728, 697, 7),
		p2Stand = Position(730, 697, 7),
		p1Dest = Position(723, 713, 7),
		p2Dest = Position(735, 701, 7),
		fromX = 722, toX = 736, fromY = 699, toY = 714, z = 7,
	},
}

local function isArenaOccupied(cfg)
	for x = cfg.fromX, cfg.toX do
		for y = cfg.fromY, cfg.toY do
			local tile = Tile(Position(x, y, cfg.z))
			if tile and tile:getTopCreature() then
				return true
			end
		end
	end
	return false
end

local function ensureArenaWall(wallPos)
	local tile = Tile(wallPos)
	if not tile then
		return
	end
	local existing = tile:getItemById(ARENA_WALL_ID)
	if not existing then
		Game.createItem(ARENA_WALL_ID, 1, wallPos)
	end
end

-- ---------------------------------------------------------------------------
-- Entry Guard Tiles (4345, 4348, 4351)
-- ---------------------------------------------------------------------------
local entryByAid = {}
local corpseByAid = {}
local exitByAid = {}
local leverByUid = {}

for _, cfg in ipairs(arenas) do
	entryByAid[cfg.entAid] = cfg
	corpseByAid[cfg.corpseAid] = cfg
	exitByAid[cfg.exitAid] = cfg
	leverByUid[cfg.leverUid] = cfg
end

local arenaEntry = MoveEvent()
arenaEntry:type("stepin")

function arenaEntry.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local cfg = entryByAid[item:getActionId()]
	if not cfg then
		return true
	end

	if player:getLevel() <= 999 then
		player:sendCancelMessage("Sorry, level 1000 is required to duel.")
		player:teleportTo(cfg.kickPos)
	elseif isArenaOccupied(cfg) then
		player:sendCancelMessage("Wait for the current duel to end.")
		player:teleportTo(cfg.kickPos)
	elseif player:getSkull() > SKULL_NONE then
		player:sendCancelMessage("You cant duel with a red skull.")
		player:teleportTo(cfg.kickPos)
	elseif player:getVocation():getId() == 50 then
		player:sendCancelMessage("You cant duel with a gangster.")
		player:teleportTo(cfg.kickPos)
	end
	return true
end

for aid in pairs(entryByAid) do
	arenaEntry:aid(aid)
end
arenaEntry:register()

-- ---------------------------------------------------------------------------
-- Arena Start Levers (uid 7102, 7103, 7104)
-- ---------------------------------------------------------------------------
local arenaLever = Action()

function arenaLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local cfg = leverByUid[item:getUniqueId()]
	if not cfg or item:getId() ~= 2772 then
		return false
	end

	local tile1 = Tile(cfg.p1Stand)
	local tile2 = Tile(cfg.p2Stand)
	local p1 = tile1 and tile1:getTopCreature()
	local p2 = tile2 and tile2:getTopCreature()
	if not (p1 and p1:isPlayer() and p2 and p2:isPlayer()) then
		player:sendCancelMessage("You need 2 players for a duel.")
		return true
	end

	local g1Tile = Tile(cfg.gate1Pos)
	local g2Tile = Tile(cfg.gate2Pos)
	if not (g1Tile and g1Tile:getItemById(2773) and g2Tile and g2Tile:getItemById(2773)) then
		player:sendCancelMessage("Both fighters must accept the stake before starting the duel.")
		return true
	end

	if isArenaOccupied(cfg) then
		player:sendCancelMessage("Wait for current duel to end.")
		return true
	end

	cfg.p1Stand:sendMagicEffect(CONST_ME_POFF)
	cfg.p2Stand:sendMagicEffect(CONST_ME_POFF)

	p1:teleportTo(cfg.p1Dest)
	p2:teleportTo(cfg.p2Dest)

	cfg.p1Dest:sendMagicEffect(CONST_ME_TELEPORT)
	cfg.p2Dest:sendMagicEffect(CONST_ME_TELEPORT)

	p1:sendTextMessage(MESSAGE_GAME_HIGHLIGHT, "FIGHT!")
	p2:sendTextMessage(MESSAGE_GAME_HIGHLIGHT, "FIGHT!")

	ensureArenaWall(cfg.wallPos)
	return true
end

for uid in pairs(leverByUid) do
	arenaLever:uid(uid)
end
arenaLever:register()

-- ---------------------------------------------------------------------------
-- Fight End Corpse Detection (4346, 4349, 4352) + Exit Tiles (4347, 4350, 4353)
-- ---------------------------------------------------------------------------
local arenaCorpse = MoveEvent()
arenaCorpse:type("additem")
arenaCorpse:tileItem(true)

function arenaCorpse.onAddItem(moveitem, tileitem, position)
	local cfg = corpseByAid[tileitem:getActionId()]
	if not cfg then
		return true
	end
	local id = moveitem:getId()
	if id == CORPSE_MALE or id == CORPSE_FEMALE then
		local tile = Tile(cfg.wallPos)
		if tile then
			local wall = tile:getItemById(ARENA_WALL_ID)
			if wall then
				wall:remove(1)
			end
		end
		moveitem:remove(1)
	end
	return true
end

for aid in pairs(corpseByAid) do
	arenaCorpse:aid(aid)
end
arenaCorpse:register()

local arenaExit = MoveEvent()
arenaExit:type("stepin")

function arenaExit.onStepIn(creature, item, position, fromPosition)
	local cfg = exitByAid[item:getActionId()]
	if cfg then
		ensureArenaWall(cfg.wallPos)
	end
	return true
end

for aid in pairs(exitByAid) do
	arenaExit:aid(aid)
end
arenaExit:register()

local arenaCorpseClean = MoveEvent()
arenaCorpseClean:type("additem")
arenaCorpseClean:tileItem(true)

function arenaCorpseClean.onAddItem(moveitem, tileitem, position)
	if moveitem:getId() ~= ARENA_WALL_ID then
		moveitem:remove(1)
	end
	return true
end

arenaCorpseClean:aid(4371)
arenaCorpseClean:register()
