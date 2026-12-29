-- OtMadness General Teleports, Vocation Doors, Wall Levers, Level Gates & Special Tiles
-- Ported from Aries 0.4:
--   Actions:   alexhouse/1 (7070-7071), killerspawn/1/3-9 (7072-7080), enterkiller (1818),
--              entersquirrel (4397), up (9191), down (9292), bridge (1030), pits (3001),
--              enterpit (5944), pitpit (2320), gmplace (6105), gmplace1 (7427), alordofthelight (2062),
--              vocationdoor 1-4 (6661-6664), walllever (uid 7002), walllever2 (uid 7003), hotpot (1313)
--   Movements: 150k (4400), 250k (4401), 350k (4365), chestroom (4403), gangd (9129),
--              start (7090), deaths (9812), newtown (9813), goodbye (1516), bottomless (25251),
--              trapdoor (4372), swimming (4337, 4338, 3333), lava (id 1509, 6353), trap1/2 (id 1512/1513)

-- ---------------------------------------------------------------------------
-- Simple Action Teleports (houses, killer spawns, stairs, bridges, pits)
-- ---------------------------------------------------------------------------
local actionTeleports = {
	[7070] = { dest = Position(1020, 936, 1) },
	[7071] = { dest = Position(1020, 932, 1) },
	[7072] = { dest = Position(864, 877, 7) },
	[7073] = { dest = Position(722, 806, 7) },
	[7074] = { dest = Position(710, 784, 8) },
	[7075] = { dest = Position(724, 784, 8) },
	[7076] = { dest = Position(670, 807, 7) },
	[7077] = { dest = Position(669, 784, 8) },
	[7078] = { dest = Position(683, 784, 8) },
	[7079] = { dest = Position(672, 806, 7) },
	[7080] = { dest = Position(865, 881, 7) },
	[1818] = { dest = Position(864, 877, 7) },
	[4397] = { dest = Position(993, 1091, 3), msg = "You climb up the vine." },
	[9191] = { dest = Position(1000, 992, 7) },
	[9292] = { dest = Position(1000, 997, 11) },
	[1030] = { dest = Position(1000, 1010, 7) },
	[3001] = { dest = Position(1055, 1077, 13), say = "Death is the only way out..", effect = 17 },
}

local simpleTpAction = Action()

function simpleTpAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local cfg = actionTeleports[item:getActionId()]
	if not cfg then
		return false
	end
	player:teleportTo(cfg.dest)
	if cfg.effect then
		cfg.dest:sendMagicEffect(cfg.effect)
	end
	if cfg.say then
		player:say(cfg.say, TALKTYPE_MONSTER_SAY)
	end
	if cfg.msg then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, cfg.msg)
	end
	return true
end

for aid in pairs(actionTeleports) do
	simpleTpAction:aid(aid)
end
simpleTpAction:register()

-- ---------------------------------------------------------------------------
-- Special Teleport & Boss Summon Items (5944, 2320, 6105, 7427, 2062)
-- ---------------------------------------------------------------------------
local specialItemsAction = Action()

function specialItemsAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local id = item:getId()
	if id == 5944 or id == 3207 then
		if player:getCondition(CONDITION_INFIGHT) then
			player:sendCancelMessage("You cannot use this while in battle.")
			return true
		end
		if id == 3207 then
			item:remove(1)
		end
		local dest = Position(1055, 1077, 13)
		player:teleportTo(dest)
		player:say("Death is the only way out..", TALKTYPE_MONSTER_SAY)
		dest:sendMagicEffect(17)
		return true
	elseif id == 2393 then
		local dest = Position(1211, 1080, 7)
		player:teleportTo(dest)
		dest:sendMagicEffect(35)
		return true
	elseif id == 7427 then
		local dest = Position(1214, 1080, 7)
		player:teleportTo(dest)
		dest:sendMagicEffect(39)
		dest:sendMagicEffect(49)
		return true
	elseif id == 2932 then
		Game.createMonster("lord of the light", player:getPosition(), false, true)
		return true
	end
	return false
end

specialItemsAction:id(5944, 3207, 2393, 7427, 2932)
specialItemsAction:register()

-- ---------------------------------------------------------------------------
-- Vocation Doors (6661-6664)
-- ---------------------------------------------------------------------------
local vocationDoors = {
	[6661] = {
		minLevel = 300000,
		vocs = { [13] = true, [17] = true },
		dest = Position(997, 995, 5),
		kick = Position(1000, 993, 6),
		failMsg = "OT Madness: You must be a necromancer to use this door.",
	},
	[6662] = {
		minLevel = 300000,
		vocs = { [16] = true, [20] = true },
		dest = Position(1004, 995, 5),
		kick = Position(1000, 993, 6),
		failMsg = "OT Madness: You must be a Ninja to use this door.",
	},
	[6663] = {
		minLevel = 777777,
		vocs = { [14] = true, [18] = true },
		dest = Position(989, 993, 5),
		kick = Position(999, 993, 7),
		failMsg = "OT Madness: You must be a shaman to use this door.",
	},
	[6664] = {
		minLevel = 777777,
		vocs = { [15] = true, [19] = true },
		dest = Position(1008, 993, 5),
		kick = Position(999, 993, 7),
		failMsg = "OT Madness: You must be a mercenary to use this door.",
	},
}

local vocDoorAction = Action()

function vocDoorAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local cfg = vocationDoors[item:getActionId()]
	if not cfg then
		return false
	end
	if player:getLevel() < cfg.minLevel then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OT Madness: Your level is too low.")
		player:teleportTo(cfg.kick)
	elseif not cfg.vocs[player:getVocation():getId()] then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, cfg.failMsg)
		player:teleportTo(cfg.kick)
	else
		player:teleportTo(cfg.dest)
	end
	return true
end

for aid in pairs(vocationDoors) do
	vocDoorAction:aid(aid)
end
vocDoorAction:register()

-- ---------------------------------------------------------------------------
-- Wall Levers (uid 7002, 7003) & Hotpot Boulder Remover (aid 1313)
-- ---------------------------------------------------------------------------
local wallLeverAction = Action()

function wallLeverAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()
	local w1Pos = Position(1496, 1488, 5)
	local w2Pos = Position(1497, 1488, 5)

	if item:getId() == 2772 then
		for _, pos in ipairs({ w1Pos, w2Pos }) do
			local tile = Tile(pos)
			if tile then
				local wall = tile:getItemById(1297)
				if wall then
					wall:remove(1)
				end
			end
		end
		item:transform(2773)
		return true
	elseif item:getId() == 2773 then
		if uid == 7002 then
			for _, pos in ipairs({ w1Pos, w2Pos }) do
				local tile = Tile(pos)
				if tile and not tile:getItemById(1297) then
					Game.createItem(1297, 1, pos)
				end
			end
		end
		item:transform(2772)
		return true
	end

	player:sendCancelMessage("Sorry, not possible.")
	return true
end

wallLeverAction:uid(7002, 7003)
wallLeverAction:register()

local hotpotAction = Action()

function hotpotAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local tile = Tile(Position(1088, 1053, 7))
	if tile then
		local boulder = tile:getItemById(1791)
		if boulder then
			boulder:remove(1)
		end
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You hear a large boulder being moved..")
	return true
end

hotpotAction:aid(1313)
hotpotAction:register()

-- ---------------------------------------------------------------------------
-- Level Gates (150k, 250k, 350k), Raid Rooms (chestroom, gangd) & Misc StepIns
-- ---------------------------------------------------------------------------
local levelGates = {
	[4400] = { minLevel = 150000, kick = Position(1000, 997, 10), msg = "OTMadness: Sorry, level 150,000 is required to enter this area!" },
	[4401] = { minLevel = 250000, kick = Position(1000, 997, 10), msg = "OTMadness: Sorry, level 250,000 is required to enter this area!" },
	[4365] = { minLevel = 350000, kick = Position(1000, 997, 10), msg = "OTMadness: Sorry, level 350,000 is required to enter this area!" },
}

local generalStepIn = MoveEvent()
generalStepIn:type("stepin")

function generalStepIn.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	local aid = item:getActionId()

	local gate = levelGates[aid]
	if gate then
		if player and player:getLevel() < gate.minLevel then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, gate.msg)
			player:teleportTo(gate.kick)
		end
		return true
	end

	if aid == 4403 then
		-- chestroom (EXP Chest raid room)
		if not player then return true end
		local kickPos = Position(999, 993, 7)
		if player:getLevel() > 5000000 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OT Madness: Your level is too high for this raid.")
			player:teleportTo(kickPos)
		elseif player:getVocation():getId() > 100 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OT Madness: Gangsters and Sissys may not participate in this raid.")
			player:teleportTo(kickPos)
		else
			player:teleportTo(Position(888, 1016, 7))
		end
		return true
	elseif aid == 9129 then
		-- gangd
		if not player then return true end
		local kickPos = Position(999, 993, 7)
		if player:getLevel() > 2000000 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OT Madness: Your level is too high for this raid.")
			player:teleportTo(kickPos)
		elseif player:getVocation():getId() > 40 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OT Madness: Gangsters and Sissys may not enter here.")
			player:teleportTo(kickPos)
		else
			player:teleportTo(Position(817, 917, 7))
		end
		return true
	elseif aid == 7090 then
		-- start welcome tile
		if not player then return true end
		if player:getStorageValue(7090) == -1 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Welcome to OTMadness! Use !help to see available commands. Enjoy your time on OTMadness!")
			player:setStorageValue(7090, 1)
		elseif player:getMagicLevel() > 200 then
			player:teleportTo(Position(1000, 1000, 5))
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have been teleported because your magic level is bugged, please contact an admin to fix it!")
		end
		return true
	elseif aid == 9812 then
		-- death counter tile
		if not player then return true end
		local dest = Position(999, 995, 7)
		if player:getGroup():getAccess() then
			player:teleportTo(dest)
			dest:sendMagicEffect(17)
		else
			local deaths = math.max(0, player:getStorageValue(9812)) + 1
			player:setStorageValue(9812, deaths)
			player:teleportTo(dest)
			dest:sendMagicEffect(CONST_ME_TELEPORT)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OTMadness: You have died " .. deaths .. " times.")
		end
		return true
	elseif aid == 9813 then
		if player then
			local town = Town(2)
			if town then
				player:setTown(town)
			end
		end
		return true
	elseif aid == 1516 then
		creature:teleportTo(Position(990, 930, 5))
		if player then
			player:say("Cya!", TALKTYPE_MONSTER_SAY)
		end
		return true
	elseif aid == 25251 then
		creature:teleportTo(Position(600, 608, 7))
		if player then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Oops! You fell into a bottomless pit! But the gods returned you to safe ground!")
		end
		return true
	elseif aid == 4372 then
		if player and item:getId() == 475 then
			if OtMadness and OtMadness.isLevitating and OtMadness.isLevitating(player) then
				position:sendMagicEffect(CONST_ME_MAGIC_BLUE)
				return true
			end
			player:say("AHHHH", TALKTYPE_MONSTER_SAY)
			item:transform(476)
			item:decay()
		end
		return true
	elseif aid == 4337 or aid == 4338 or aid == 3333 then
		-- Swimming system
		if not player then return true end
		if aid == 3333 then
			player:setStorageValue(4338, 1)
		elseif aid == 4337 then
			local diver = { lookType = 267, lookHead = 0, lookBody = 0, lookLegs = 0, lookFeet = 0, lookAddons = 0 }
			local cond = Condition(CONDITION_OUTFIT)
			cond:setOutfit(diver)
			cond:setTicks(60000)
			player:addCondition(cond)
			if player:getStorageValue(4338) == 1 then
				position:sendMagicEffect(53)
				player:setStorageValue(4338, 0)
			end
			player:setStorageValue(4337, 1)
		elseif aid == 4338 then
			if player:getStorageValue(4337) == 1 then
				player:removeCondition(CONDITION_OUTFIT)
				player:setStorageValue(4337, 0)
			end
		end
		return true
	end

	return true
end

generalStepIn:aid(4400, 4401, 4365, 4403, 9129, 7090, 9812, 9813, 1516, 25251, 4372, 4337, 4338, 3333)
generalStepIn:register()

-- ---------------------------------------------------------------------------
-- Lava teleport tiles (id 1509, 6353) & OtMadness High-Damage Trap (id 1512/1513)
-- ---------------------------------------------------------------------------
local lavaStep = MoveEvent()
lavaStep:type("stepin")

function lavaStep.onStepIn(creature, item, position, fromPosition)
	creature:teleportTo(Position(1026, 992, 7))
	return true
end

lavaStep:id(2144, 6352)
lavaStep:register()

local trapStepIn = MoveEvent()
trapStepIn:type("stepin")

function trapStepIn.onStepIn(creature, item, position, fromPosition)
	if creature:isPlayer() and item:getId() == 2147 then
		if OtMadness and OtMadness.isLevitating and OtMadness.isLevitating(creature) then
			position:sendMagicEffect(CONST_ME_MAGIC_BLUE)
			return true
		end
		item:transform(2148)
		item:decay()
		creature:addHealth(-35000000)
	end
	return true
end

trapStepIn:id(2147)
trapStepIn:register()

local trapStepOut = MoveEvent()
trapStepOut:type("stepout")

function trapStepOut.onStepOut(creature, item, position, fromPosition)
	if creature:isPlayer() and item:getId() == 2148 then
		item:transform(2147)
	end
	return true
end

trapStepOut:id(2148)
trapStepOut:register()
