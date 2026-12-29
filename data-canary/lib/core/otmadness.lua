-- OtMadness Core Library for Canary v3.6.1
-- Loaded before all data-canary/scripts/ and data-canary/npc/ files.

OtMadness = OtMadness or {}

-- Canary client IDs for OtMadness currencies & key items
OtMadness.ITEM_GOLD_COIN = 3031       -- legacy 2148
OtMadness.ITEM_PLATINUM_COIN = 3035   -- legacy 2152
OtMadness.ITEM_CRYSTAL_COIN = 3043    -- legacy 2160
OtMadness.ITEM_MADNESS_COIN = 6526    -- legacy 6527
OtMadness.ITEM_EPIC_PEANUT = 841      -- legacy 7910
OtMadness.ITEM_EPIC_WALNUT = 836      -- legacy 7909
OtMadness.ITEM_AOL = 3057             -- legacy 2173 (ITEM_AMULETOFLOSS)
OtMadness.ITEM_CUSTOM_AOL = 3021      -- legacy 2138
OtMadness.ITEM_LEVITATE_SCROLL = 2815 -- legacy 1949

-- Full OtMadness vocation catalog (IDs & names matching data/XML/vocations.xml)
OtMadness.VocationNamesById = {
	[0] = "None",
	[1] = "Sorcerer",
	[2] = "Druid",
	[3] = "Paladin",
	[4] = "Knight",
	[5] = "Master Sorcerer",
	[6] = "Elder Druid",
	[7] = "Royal Paladin",
	[8] = "Elite Knight",
	[9] = "Wizard",
	[10] = "Cleric",
	[11] = "Archer",
	[12] = "Weapon Master",
	[13] = "Magus",
	[14] = "Priest",
	[15] = "Sharp Shooter",
	[16] = "Barbarian",
	[17] = "Necromancer",
	[18] = "Shaman",
	[19] = "Mercenary",
	[20] = "Ninja",
	[50] = "Gangster",
	[51] = "Sissy",
	[52] = "Voc That No Longer Exists",
	[55] = "Admin",
	[60] = "Demi-God",
	[61] = "Gangsta",
}

OtMadness.VocGroups = {
	SORCERERS = { 1, 5, 9, 13, 17 },
	DRUIDS = { 2, 6, 10, 14, 18 },
	PALADINS = { 3, 7, 11, 15, 19 },
	KNIGHTS = { 4, 8, 12, 16, 20 },
	MAGES = { 1, 5, 9, 13, 17, 2, 6, 10, 14, 18 },
	GANGSTERS = { 50, 60, 61 },
	GANGSTER_CORE = { 50, 60 },
	SISSY = { 51 },
	ALL_BASE = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20 },
	ALL_COMBAT = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 50, 51, 52, 55, 60, 61 },
}

local BASE_VOC_DISPLAY = {
	[1] = true,
	[2] = true,
	[3] = true,
	[4] = true,
	[50] = true,
	[51] = true,
}

function OtMadness.mergeVocIds(...)
	local seen = {}
	local out = {}
	for i = 1, select("#", ...) do
		local tbl = select(i, ...)
		if type(tbl) == "number" then
			if not seen[tbl] then
				seen[tbl] = true
				out[#out + 1] = tbl
			end
		elseif type(tbl) == "table" then
			for _, id in ipairs(tbl) do
				if not seen[id] then
					seen[id] = true
					out[#out + 1] = id
				end
			end
		end
	end
	return out
end

function OtMadness.applyWeaponVocations(weapon, vocIds)
	if not vocIds or #vocIds == 0 then
		return
	end
	local displayIds = {}
	for _, id in ipairs(vocIds) do
		if BASE_VOC_DISPLAY[id] then
			displayIds[#displayIds + 1] = id
		end
	end
	if #displayIds == 0 then
		displayIds[1] = vocIds[1]
	end
	local lastDisplayId = displayIds[#displayIds]

	for _, id in ipairs(vocIds) do
		local name = OtMadness.VocationNamesById[id]
		if name then
			local show = table.contains(displayIds, id)
			weapon:vocation(name, show, show and id == lastDisplayId)
		end
	end
end

function OtMadness.applySpellVocations(spell, vocIds)
	if not vocIds or #vocIds == 0 then
		return
	end
	local entries = {}
	for _, id in ipairs(vocIds) do
		local name = OtMadness.VocationNamesById[id]
		if name then
			local show = BASE_VOC_DISPLAY[id] and "true" or "false"
			entries[#entries + 1] = name .. ";" .. show
		end
	end
	if #entries > 0 then
		spell:vocation(unpack(entries))
	end
end

-- Extensible onLook formatter called from data/scripts/eventcallbacks/player/on_look.lua
OtMadness._lookFormatters = OtMadness._lookFormatters or {}

function OtMadness.registerItemLookFormatter(key, fn)
	OtMadness._lookFormatters[key] = fn
end

function OtMadness.formatItemLook(item)
	if not item or not item:isItem() then
		return ""
	end
	local order = { "damage_boost", "prevent_loss", "amulet_stack" }
	local parts = {}
	local visited = {}
	for i = 1, #order do
		local k = order[i]
		local fn = OtMadness._lookFormatters[k]
		if fn then
			visited[k] = true
			local line = fn(item)
			if line and line ~= "" then
				parts[#parts + 1] = line
			end
		end
	end
	for k, fn in pairs(OtMadness._lookFormatters) do
		if not visited[k] and type(fn) == "function" then
			local line = fn(item)
			if line and line ~= "" then
				parts[#parts + 1] = line
			end
		end
	end
	if #parts == 0 then
		return ""
	end
	return "\n" .. table.concat(parts, "\n")
end

-- Map legacy Aries 0.4 / 8.60 quest-chest uniqueIds to Canary clientIds
OtMadness.LegacyQuestRewardToClientId = {
	[2169] = 3053,
	[2438] = 3326,
	[2475] = 3369,
	[2476] = 3370,
	[2477] = 3371,
	[2519] = 3419,
	[2529] = 3429,
	[2645] = 3554,
	[5927] = 5927,
	[8251] = 8104,
	[8252] = 8863,
	[8253] = 9383,
	[8254] = 9601,
	[8255] = 11688,
	[8256] = 11468,
	[8257] = 8037,
	[8258] = 10387,
	[8259] = 8100,
	[8261] = 8097,
	[8262] = 9604,
	[8263] = 8026,
	[8264] = 8092,
	[8265] = 8077,
	[8266] = 9585,
	[8267] = 8103,
	[8270] = 8864,
	[8273] = 10200,
	[8274] = 8039,
	[8854] = 8026,
	[8865] = 8037,
	[8867] = 8039,
	[8905] = 8077,
	[8920] = 8092,
	[8925] = 8097,
	[8928] = 8100,
	[8931] = 8103,
	[8932] = 8104,
	[9777] = 8863,
	[9778] = 8864,
	[10300] = 9383,
	[10502] = 9585,
	[10518] = 9601,
	[10521] = 9604,
	[11117] = 10200,
	[11304] = 10387,
	[12424] = 11468,
	[12644] = 11688,
}

function OtMadness.remapItemId(itemId)
	return OtMadness.LegacyQuestRewardToClientId[itemId] or itemId
end
