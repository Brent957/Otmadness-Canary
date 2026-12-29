-- OtMadness Custom Raids (100% Native TFS 1.6 RevScripts)
-- Ported from Aries 0.4 data/raids/: expchest.xml, hellsday.xml, doomsday.xml, donate50.xml
-- Includes:
--   - Automatic GlobalEvent schedule for EXP Chest (every 120 min, 95% chance, safe-checked against loaded map)
--   - Manual GM/GOD command: /raid <expchest|hellsday|doomsday|donate50>

local function areaSpawn(monsterName, amount, fromPos, toPos)
	local minX, maxX = math.min(fromPos.x, toPos.x), math.max(fromPos.x, toPos.x)
	local minY, maxY = math.min(fromPos.y, toPos.y), math.max(fromPos.y, toPos.y)
	local minZ, maxZ = math.min(fromPos.z, toPos.z), math.max(fromPos.z, toPos.z)

	for _ = 1, amount do
		local spawned = false
		for _ = 1, 10 do
			local pos = Position(math.random(minX, maxX), math.random(minY, maxY), math.random(minZ, maxZ))
			if Tile(pos) then
				if Game.createMonster(monsterName, pos, false, true) then
					spawned = true
					break
				end
			end
		end
		if not spawned then
			-- Fallback to center if random tiles were blocked
			local fallback = Position(minX, minY, minZ)
			if Tile(fallback) then
				Game.createMonster(monsterName, fallback, false, true)
			end
		end
	end
end

local raids = {
	expchest = {
		checkPos = Position(888, 1016, 7),
		events = {
			{ delay = 0, fn = function()
				Game.broadcastMessage("EXP Chest is coming to the exp chest room shortly!", MESSAGE_GAME_HIGHLIGHT)
			end },
			{ delay = 30000, fn = function()
				Game.broadcastMessage("EXP Chest is now in the exp chest room!", MESSAGE_GAME_HIGHLIGHT)
				areaSpawn("exprat", 1, Position(887, 1015, 7), Position(889, 1017, 7))
			end },
		},
	},
	hellsday = {
		checkPos = Position(1021, 1080, 7),
		events = {
			{ delay = 0, fn = function()
				Game.broadcastMessage("The earth starts to tremble... as lava oozes from the core..", MESSAGE_GAME_HIGHLIGHT)
			end },
			{ delay = 10000, fn = function()
				Game.broadcastMessage("A fault in the earth starts to separate.. opening the fiery crust of hell!", MESSAGE_GAME_HIGHLIGHT)
			end },
			{ delay = 40000, fn = function()
				Game.broadcastMessage("Beware!! The Inferno has broken free from the chains of hell!!", MESSAGE_GAME_HIGHLIGHT)
				areaSpawn("inferno", 1, Position(1021, 1080, 7), Position(1021, 1080, 7))
			end },
		},
	},
	doomsday = {
		checkPos = Position(999, 1010, 7),
		events = {
			{ delay = 0, fn = function()
				Game.broadcastMessage("The sky starts to darken... clouds swirl before you as you feel a sudden urge to flee in terror.", MESSAGE_GAME_HIGHLIGHT)
			end },
			{ delay = 10000, fn = function()
				Game.broadcastMessage("As the sky grows darker it becomes harder to breathe.", MESSAGE_GAME_HIGHLIGHT)
			end },
			{ delay = 20000, fn = function()
				Game.broadcastMessage("As if it wasnt hard enough to breathe already a powerful being swoops down from the dark swirling clouds as you lose whats left of your breath.", MESSAGE_GAME_HIGHLIGHT)
			end },
			{ delay = 40000, fn = function()
				Game.broadcastMessage("The Archmage is attacking OT Madness!!", MESSAGE_GAME_HIGHLIGHT)
				areaSpawn("Hades", 3, Position(999, 1010, 7), Position(999, 1010, 7))
			end },
		},
	},
	donate50 = {
		checkPos = Position(999, 1012, 7),
		events = {
			{ delay = 0, fn = function()
				Game.broadcastMessage("Otmadness Rat Raid!", MESSAGE_GAME_HIGHLIGHT)
			end },
			{ delay = 10000, fn = function()
				Game.broadcastMessage("Rat Raid is now in the exp chest room!", MESSAGE_GAME_HIGHLIGHT)
				areaSpawn("donate50", 100, Position(985, 1009, 7), Position(1012, 1015, 7))
			end },
		},
	},
}

local function executeRaid(raidName)
	local raid = raids[raidName]
	if not raid then
		return true
	end
	for _, ev in ipairs(raid.events) do
		if ev.delay == 0 then
			ev.fn()
		else
			addEvent(ev.fn, ev.delay)
		end
	end
	return true
end

-- ---------------------------------------------------------------------------
-- Scheduled EXP Chest Raid (every 120 minutes, 95% chance, only if OtMadness map is loaded)
-- ---------------------------------------------------------------------------
local expChestTimer = GlobalEvent("OtMadnessExpChestRaid")
expChestTimer:interval(120 * 60 * 1000)

function expChestTimer.onThink(interval)
	if not Tile(raids.expchest.checkPos) then
		return true
	end
	if math.random(1, 100) <= 95 then
		executeRaid("expchest")
	end
	return true
end

expChestTimer:register()

-- ---------------------------------------------------------------------------
-- Manual GM/GOD Raid Command: /raid <name>
-- ---------------------------------------------------------------------------
local raidTalk = TalkAction("/raid")
raidTalk:separator(" ")

function raidTalk.onSay(player, words, param)
	if not player:getGroup():getAccess() or player:getAccountType() < ACCOUNT_TYPE_GAMEMASTER then
		return true
	end

	local name = param:trim():lower()
	if name == "" or not raids[name] then
		player:sendTextMessage(MESSAGE_LOOK, "Available raids: expchest, hellsday, doomsday, donate50")
		return true
	end

	executeRaid(name)
	player:sendTextMessage(MESSAGE_LOOK, "Started raid: " .. name)
	return true
end

raidTalk:groupType("gamemaster")
raidTalk:register()
