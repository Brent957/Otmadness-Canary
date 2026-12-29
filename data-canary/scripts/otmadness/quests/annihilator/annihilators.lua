-- OtMadness 7-Tier Annihilator Quests (Actions + Movements grouped together)
-- Ported from Aries 0.4:
--   Movements: Annihilatortiles / Annihilatortiles1 (aid 1200)
--   Actions:   Bizmo (5000-5004, door 5050), Bazma (5005-5009, door 5051),
--              Lord of Darkness (5010-5014, door 5052), Chuck Noris (5015-5019, door 5053),
--              Demonic Emperor (5020-5024, door 5054), Lord of the Light (5025-5029, door 5055/5056),
--              Master Splinter (5030-5034, door 5056)

local annihilators = {
	{
		switchUid = 5000,
		storage = 5000,
		minLevel = 1000,
		checkDone = false,
		monster = "bizmo",
		standPositions = {
			Position(868, 983, 5), Position(869, 983, 5),
			Position(870, 983, 5), Position(871, 983, 5),
		},
		destPositions = {
			Position(850, 996, 4), Position(851, 996, 4),
			Position(852, 996, 4), Position(853, 996, 4),
		},
		spawnPositions = {
			Position(850, 994, 4), Position(852, 994, 4),
			Position(851, 998, 4), Position(853, 998, 4),
			Position(854, 996, 4), Position(855, 996, 4),
		},
		chests = {
			[5001] = { itemId = 3163, msg = "You have found a Rich mr." },
			[5002] = { itemId = 5953, msg = "You have found marijuana." },
			[5003] = { itemId = 5803, msg = "You have found a arbalest." },
			[5004] = { itemId = 5953, msg = "You have found a present." },
		},
	},
	{
		switchUid = 5005,
		storage = 5005,
		minLevel = 2000,
		checkDone = true,
		monster = "bazma",
		standPositions = {
			Position(883, 983, 5), Position(884, 983, 5),
			Position(885, 983, 5), Position(886, 983, 5),
		},
		destPositions = {
			Position(880, 996, 4), Position(881, 996, 4),
			Position(882, 996, 4), Position(883, 996, 4),
		},
		spawnPositions = {
			Position(880, 994, 4), Position(882, 994, 4),
			Position(881, 998, 4), Position(883, 998, 4),
			Position(884, 996, 4), Position(885, 996, 4),
		},
		chests = {
			[5006] = { itemId = 5903, msg = "You have found a ferumbus hat." },
			[5007] = { itemId = 3252, msg = "You have found a post horn." },
			[5008] = { itemId = 3319, msg = "You have found a stonecutter axe." },
			[5009] = { itemId = 2856, msg = "You have found a present." },
		},
	},
	{
		switchUid = 5010,
		storage = 5010,
		minLevel = 5000,
		checkDone = true,
		monster = "lord of darkness",
		standPositions = {
			Position(868, 971, 5), Position(869, 971, 5),
			Position(870, 971, 5), Position(871, 971, 5),
		},
		destPositions = {
			Position(850, 980, 4), Position(851, 980, 4),
			Position(852, 980, 4), Position(853, 980, 4),
		},
		spawnPositions = {
			Position(850, 978, 4), Position(852, 978, 4),
			Position(851, 982, 4), Position(853, 982, 4),
			Position(854, 980, 4), Position(855, 980, 4),
		},
		chests = {
			[5011] = { itemId = 3018, msg = "Scarab amulet." },
			[5012] = { itemId = 5879, msg = "You have found a giant spider silk." },
			[5013] = { itemId = 3319, msg = "You have found a stonecutter axe." },
			[5014] = { itemId = 2856, msg = "You have found a present." },
		},
	},
	{
		switchUid = 5015,
		storage = 5015,
		minLevel = 10000,
		checkDone = true,
		monster = "chuck noris",
		standPositions = {
			Position(883, 971, 5), Position(884, 971, 5),
			Position(885, 971, 5), Position(886, 971, 5),
		},
		destPositions = {
			Position(880, 980, 4), Position(881, 980, 4),
			Position(882, 980, 4), Position(883, 980, 4),
		},
		spawnPositions = {
			Position(880, 978, 4), Position(882, 978, 4),
			Position(881, 982, 4), Position(883, 982, 4),
			Position(884, 980, 4), Position(885, 980, 4),
		},
		chests = {
			[5016] = { itemId = 2834, msg = "You have found a promotion scroll." },
			[5017] = { itemId = 3041, msg = "You have found a blue gem." },
			[5018] = { itemId = 3319, msg = "You have found a stonecutter axe." },
			[5019] = { itemId = 2856, msg = "You have found a present." },
		},
	},
	{
		switchUid = 5020,
		storage = 5020,
		minLevel = 25000,
		checkDone = true,
		monster = "demonic emperor",
		standPositions = {
			Position(868, 959, 5), Position(869, 959, 5),
			Position(870, 959, 5), Position(871, 959, 5),
		},
		destPositions = {
			Position(850, 964, 4), Position(851, 964, 4),
			Position(852, 964, 4), Position(853, 964, 4),
		},
		spawnPositions = {
			Position(850, 962, 4), Position(852, 962, 4),
			Position(851, 966, 4), Position(853, 966, 4),
			Position(854, 964, 4), Position(855, 964, 4),
		},
		chests = {
			[5021] = { itemId = 5946, msg = "You have found a mermaid comb." },
			[5022] = { itemId = 5791, msg = "You have found a stuffed dragon." },
			[5023] = { itemId = 3319, msg = "You have found a stonecutter axe." },
			[5024] = { itemId = 2856, msg = "You have found a present." },
		},
	},
	{
		switchUid = 5025,
		storage = 5025,
		minLevel = 50000,
		checkDone = true,
		monster = "lord of the light",
		standPositions = {
			Position(883, 959, 5), Position(884, 959, 5),
			Position(885, 959, 5), Position(886, 959, 5),
		},
		destPositions = {
			Position(880, 964, 4), Position(881, 964, 4),
			Position(882, 964, 4), Position(883, 964, 4),
		},
		spawnPositions = {
			Position(880, 962, 4), Position(882, 962, 4),
			Position(881, 966, 4), Position(883, 966, 4),
			Position(884, 964, 4), Position(885, 964, 4),
		},
		chests = {
			[5026] = { itemId = 5467, msg = "You have found a fire bug." },
			[5027] = { itemId = 9611, msg = "You have found a dragon claw." },
			[5028] = { itemId = 3319, msg = "You have found a stonecutter axe." },
			[5029] = { itemId = 2856, msg = "You have found a present." },
		},
	},
	{
		switchUid = 5030,
		storage = 5030,
		minLevel = 150000,
		checkDone = true,
		monster = "master splinter",
		standPositions = {
			Position(875, 947, 5), Position(876, 947, 5),
			Position(877, 947, 5), Position(878, 947, 5),
		},
		destPositions = {
			Position(865, 948, 4), Position(866, 948, 4),
			Position(867, 948, 4), Position(868, 948, 4),
		},
		spawnPositions = {
			Position(865, 946, 4), Position(867, 946, 4),
			Position(866, 950, 4), Position(868, 950, 4),
			Position(869, 948, 4), Position(870, 948, 4),
		},
		chests = {
			[5031] = { itemId = 3174, msg = "You have found a flame fragment." },
			[5032] = { itemId = 3158, msg = "You have found a ice fragment." },
			[5033] = { itemId = 3198, msg = "You have found a enery fragment." },
			[5034] = { itemId = 5929, msg = "You have found a goldfish bowl." },
		},
	},
}

local switchByUid = {}
local chestByUid = {}

for _, cfg in ipairs(annihilators) do
	switchByUid[cfg.switchUid] = cfg
	for chestUid, reward in pairs(cfg.chests) do
		chestByUid[chestUid] = { storage = cfg.storage, itemId = reward.itemId, msg = reward.msg }
	end
end

-- ---------------------------------------------------------------------------
-- Switches & Reward Chests (uid 5000-5034)
-- ---------------------------------------------------------------------------
local anhiAction = Action()

function anhiAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()

	local sw = switchByUid[uid]
	if sw then
		if item:getId() == 2772 then
			local participants = {}
			for i, pos in ipairs(sw.standPositions) do
				local tile = Tile(pos)
				local c = tile and tile:getTopCreature()
				if not (c and c:isPlayer()) then
					player:sendCancelMessage("Sorry, not possible.")
					return true
				end
				if c:getLevel() < sw.minLevel then
					player:sendCancelMessage("Sorry, you must be level " .. sw.minLevel .. " for this quest.")
					return true
				end
				if sw.checkDone and c:getStorageValue(sw.storage) ~= -1 then
					player:sendCancelMessage("Sorry, not possible.")
					return true
				end
				participants[i] = c
			end

			for _, spawnPos in ipairs(sw.spawnPositions) do
				Game.createMonster(sw.monster, spawnPos, false, true)
			end

			for i, p in ipairs(participants) do
				sw.standPositions[i]:sendMagicEffect(CONST_ME_POFF)
				p:teleportTo(sw.destPositions[i])
				sw.destPositions[i]:sendMagicEffect(CONST_ME_TELEPORT)
			end

			item:transform(2773)
		elseif item:getId() == 2773 then
			item:transform(2772)
		end
		return true
	end

	local chest = chestByUid[uid]
	if chest then
		if player:getStorageValue(chest.storage) == -1 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, chest.msg)
			player:addItem(chest.itemId, 1)
			player:setStorageValue(chest.storage, 1)
		else
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You already chose a reward.")
		end
		return true
	end

	return false
end

for uid in pairs(switchByUid) do
	anhiAction:uid(uid)
end
for uid in pairs(chestByUid) do
	anhiAction:uid(uid)
end
anhiAction:register()

-- ---------------------------------------------------------------------------
-- Exit Doors (aid 5050-5056)
-- ---------------------------------------------------------------------------
local doorDestinations = {
	[5050] = Position(861, 998, 4),
	[5051] = Position(892, 998, 4),
	[5052] = Position(861, 982, 4),
	[5053] = Position(892, 982, 4),
	[5054] = Position(861, 966, 4),
	[5055] = Position(892, 966, 4),
}

local anhiDoor = Action()

function anhiDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local aid = item:getActionId()
	local dest = doorDestinations[aid]
	if not dest and aid == 5056 then
		-- Aries XML assigned 5056 to both door 6 (y~964) and door 7 (y~948); disambiguate by Y
		if player:getPosition().y >= 958 then
			dest = Position(892, 966, 4)
		else
			dest = Position(877, 950, 4)
		end
	end
	if dest then
		player:teleportTo(dest)
	end
	return true
end

anhiDoor:aid(5050, 5051, 5052, 5053, 5054, 5055, 5056)
anhiDoor:register()

-- ---------------------------------------------------------------------------
-- Annihilator Switch Tiles (aid 1200)
-- ---------------------------------------------------------------------------
local tileIn = MoveEvent()
tileIn:type("stepin")

function tileIn.onStepIn(creature, item, position, fromPosition)
	if creature:isPlayer() and item:getId() == 431 then
		item:transform(430)
	end
	return true
end

tileIn:aid(1200)
tileIn:register()

local tileOut = MoveEvent()
tileOut:type("stepout")

function tileOut.onStepOut(creature, item, position, fromPosition)
	if creature:isPlayer() and item:getId() == 430 then
		item:transform(431)
	end
	return true
end

tileOut:aid(1200)
tileOut:register()
