-- OtMadness Right-Click Amulet Stacking System (Canary RevScriptSys)
-- Right-click any supported amulet in your inventory/backpack to stack matching
-- amulets of the same type together for a configurable currency cost (default: 1 Epic Peanut).

OtMadness = OtMadness or {}

OtMadness.AmuletStackConfig = {
	costItemId = 841,           -- Epic Peanut (8.60:7910)
	costCount = 1,               -- Cost per stack merge (1 peanut for now)
	maxStack = 100,              -- Maximum stack size per amulet (0 = unlimited)
	stackAllInBackpack = true,   -- true: merges all matching amulets in backpack per right-click
	multiplyDamageBoost = false, -- set true if stacked amulets should also multiply their damage % boost
}

local STACKABLE_AMULETS = {
	[3012] = true, -- mad amulet (8.60:2129)
	[3013] = true, -- bling bling amulet (8.60:2130)
	[3014] = true, -- gladiators amulet (8.60:2131)
	[3016] = true, -- Tina's Ruby Necklace (8.60:2133)
	[3019] = true, -- Legendary Chain-Link Necklace of ZOMGNAOWAI (8.60:2136)
	[3021] = true, -- amulet of loss (8.60:2138)
	[3024] = true, -- kings amulet (8.60:2141)
	[3055] = true, -- dont fuck with this amulet (8.60:2171)
	[3057] = true, -- amulet of loss (8.60:2173)
	[3080] = true, -- broken amulet (8.60:2196)
	[3081] = true, -- demon slayers amulet (8.60:2197)
	[3082] = true, -- archmages amulet (8.60:2198)
	[3085] = true, -- dragon slayers amulet (8.60:2201)
	[814] = true, -- assassins amulet (8.60:7887)
	[815] = true, -- ice kings amulet (8.60:7888)
	[816] = true, -- lightning lords amulet (8.60:7889)
	[817] = true, -- inferno amulet (8.60:7890)
	[11468] = true, -- The Great Mootoo's Medal Of Honor (8.60:12424)
}

function OtMadness.getAmuletStack(item)
	if not item then
		return 1
	end
	local val = tonumber(item:getCustomAttribute("amulet_stack"))
	if not val or val < 1 then
		return 1
	end
	return math.floor(val)
end

function OtMadness.setAmuletStack(item, count)
	if not item then
		return
	end
	count = math.floor(tonumber(count) or 1)
	if count <= 1 then
		item:removeCustomAttribute("amulet_stack")
	else
		item:setCustomAttribute("amulet_stack", count)
	end
end

local function collectMatchingAmulets(rootContainer, targetId, excludeItem, out)
	if not rootContainer or not rootContainer:isContainer() then
		return
	end
	local items = rootContainer:getItems(false)
	if not items then
		return
	end
	for i = 1, #items do
		local child = items[i]
		if child then
			if child:isContainer() then
				collectMatchingAmulets(child, targetId, excludeItem, out)
			elseif child:getId() == targetId and child ~= excludeItem then
				out[#out + 1] = child
			end
		end
	end
end

local stackAction = Action()

function stackAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local itemId = item:getId()
	if not STACKABLE_AMULETS[itemId] then
		return false
	end

	if fromPosition.x ~= CONTAINER_POSITION then
		player:sendCancelMessage("Pick up the amulet into your backpack before stacking it.")
		return true
	end

	local cfg = OtMadness.AmuletStackConfig
	local currentStack = OtMadness.getAmuletStack(item)
	local itemName = ItemType(itemId):getName()
	if itemName == "" then
		itemName = "amulet"
	end

	if cfg.maxStack > 0 and currentStack >= cfg.maxStack then
		player:sendCancelMessage("This " .. itemName .. " is already at the maximum stack of " .. cfg.maxStack .. "x.")
		return true
	end

	local backpack = player:getSlotItem(CONST_SLOT_BACKPACK)
	local matches = {}
	collectMatchingAmulets(backpack, itemId, item, matches)

	if #matches == 0 then
		player:sendCancelMessage("You need another " .. itemName .. " in your backpack to stack.")
		return true
	end

	local toConsume = {}
	local addedStacks = 0
	for i = 1, #matches do
		local other = matches[i]
		local otherStack = OtMadness.getAmuletStack(other)
		if cfg.maxStack == 0 or (currentStack + addedStacks + otherStack) <= cfg.maxStack then
			toConsume[#toConsume + 1] = other
			addedStacks = addedStacks + otherStack
			if not cfg.stackAllInBackpack then
				break
			end
		end
	end

	if #toConsume == 0 or addedStacks <= 0 then
		player:sendCancelMessage("Stacking would exceed the maximum stack of " .. cfg.maxStack .. "x.")
		return true
	end

	local costName = ItemType(cfg.costItemId):getName()
	if costName == "" then
		costName = "item #" .. cfg.costItemId
	end
	if cfg.costCount > 0 and player:getItemCount(cfg.costItemId) < cfg.costCount then
		player:sendCancelMessage(string.format("You need %d %s to stack amulets.", cfg.costCount, costName))
		return true
	end

	if cfg.costCount > 0 and not player:removeItem(cfg.costItemId, cfg.costCount) then
		player:sendCancelMessage(string.format("You need %d %s to stack amulets.", cfg.costCount, costName))
		return true
	end

	for i = 1, #toConsume do
		toConsume[i]:remove(1)
	end

	local newStack = currentStack + addedStacks
	OtMadness.setAmuletStack(item, newStack)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	player:sendTextMessage(
		MESSAGE_EVENT_ADVANCE,
		string.format("Stacked %s to %dx (cost: %d %s).", itemName, newStack, cfg.costCount, costName)
	)
	return true
end

for id in pairs(STACKABLE_AMULETS) do
	stackAction:id(id)
end
stackAction:register()

if OtMadness.registerItemLookFormatter then
	OtMadness.registerItemLookFormatter("amulet_stack", function(item)
		if STACKABLE_AMULETS[item:getId()] then
			local stack = OtMadness.getAmuletStack(item)
			if stack > 1 then
				return string.format("Stacked: %dx.", stack)
			end
		end
		return nil
	end)
end

-- !unstack [amulet name] — splits 1 amulet off a stacked amulet so you can sell or trade it
local unstackCmd = TalkAction("!unstack", "!splitamulet")
unstackCmd:separator(" ")
unstackCmd:groupType("normal")

local function findStackedAmulet(player, filter)
	local equipSlots = { CONST_SLOT_NECKLACE, CONST_SLOT_AMMO, CONST_SLOT_RIGHT, CONST_SLOT_LEFT }
	for _, slot in ipairs(equipSlots) do
		local it = player:getSlotItem(slot)
		if it and STACKABLE_AMULETS[it:getId()] and OtMadness.getAmuletStack(it) > 1 then
			if filter == "" or ItemType(it:getId()):getName():lower():find(filter, 1, true) then
				return it
			end
		end
	end
	local bp = player:getSlotItem(CONST_SLOT_BACKPACK)
	if bp and bp:isContainer() then
		local queue = { bp }
		local idx = 1
		while idx <= #queue do
			local c = queue[idx]
			idx = idx + 1
			local children = c:getItems(false)
			if children then
				for i = 1, #children do
					local child = children[i]
					if child then
						if child:isContainer() then
							queue[#queue + 1] = child
						elseif STACKABLE_AMULETS[child:getId()] and OtMadness.getAmuletStack(child) > 1 then
							if filter == "" or ItemType(child:getId()):getName():lower():find(filter, 1, true) then
								return child
							end
						end
					end
				end
			end
		end
	end
	return nil
end

function unstackCmd.onSay(player, words, param)
	local filter = (param or ""):match("^%s*(.-)%s*$"):lower()
	local stacked = findStackedAmulet(player, filter)
	if not stacked then
		player:sendCancelMessage("No stacked amulet found to unstack.")
		return true
	end
	local id = stacked:getId()
	local cur = OtMadness.getAmuletStack(stacked)
	local added = player:addItem(id, 1, false)
	if not added then
		player:sendCancelMessage("You do not have enough backpack space or capacity to unstack.")
		return true
	end
	OtMadness.setAmuletStack(stacked, cur - 1)
	player:sendTextMessage(
		MESSAGE_EVENT_ADVANCE,
		string.format("Unstacked 1x %s (%dx remaining).", ItemType(id):getName(), cur - 1)
	)
	return true
end

unstackCmd:register()
