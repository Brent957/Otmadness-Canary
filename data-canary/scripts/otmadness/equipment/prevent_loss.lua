-- OtMadness Custom Prevent-Loss Amulets (Canary RevScriptSys)
-- Replaces Aries 0.4 items.xml attribute: preventLoss="1" and extends AoL to ammo/shield slots.
OtMadness = OtMadness or {}
OtMadness.PreventLossAmulets = {
	[3012] = true, -- mad amulet (8.60:2129)
	[3013] = true, -- bling bling amulet (8.60:2130)
	[3014] = true, -- gladiators amulet (8.60:2131)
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
}

local PREVENT_LOSS_SLOTS = {
	CONST_SLOT_NECKLACE,
	CONST_SLOT_AMMO,
	CONST_SLOT_RIGHT,
	CONST_SLOT_LEFT,
}

function OtMadness.hasDeathAmuletProtection(player)
	for i = 1, #PREVENT_LOSS_SLOTS do
		local item = player:getSlotItem(PREVENT_LOSS_SLOTS[i])
		if item and OtMadness.PreventLossAmulets[item:getId()] then
			return true
		end
	end
	return false
end

-- Called from Blessings.PlayerDeath when player is protected by an amulet:
-- Standard AoL (3057) in ammo/shield slots is consumed (or stack decremented);
-- stacked AoL in necklace slot restores remaining stack on next login since C++ removes 1 item.
function OtMadness.consumeDeathAmulet(player)
	local neck = player:getSlotItem(CONST_SLOT_NECKLACE)
	if neck and neck:getId() == ITEM_AMULETOFLOSS then
		local stack = OtMadness.getAmuletStack and OtMadness.getAmuletStack(neck) or 1
		if stack > 1 then
			player:kv():set("otmadness-aol-restore", stack - 1)
		end
		return
	end
	for i = 2, #PREVENT_LOSS_SLOTS do
		local item = player:getSlotItem(PREVENT_LOSS_SLOTS[i])
		if item then
			if item:getId() == ITEM_AMULETOFLOSS then
				local stack = OtMadness.getAmuletStack and OtMadness.getAmuletStack(item) or 1
				if stack > 1 and OtMadness.setAmuletStack then
					OtMadness.setAmuletStack(item, stack - 1)
				else
					item:remove(1)
				end
				return
			elseif OtMadness.PreventLossAmulets[item:getId()] then
				return
			end
		end
	end
end

local aolRestoreLogin = CreatureEvent("OtMadnessAolRestoreLogin")
function aolRestoreLogin.onLogin(player)
	local remaining = tonumber(player:kv():get("otmadness-aol-restore")) or 0
	if remaining > 0 then
		player:kv():remove("otmadness-aol-restore")
		local aol = player:addItem(ITEM_AMULETOFLOSS, 1, true, 1, CONST_SLOT_NECKLACE)
		if not aol then
			aol = player:addItem(ITEM_AMULETOFLOSS, 1, true)
		end
		if aol and remaining > 1 and OtMadness.setAmuletStack then
			OtMadness.setAmuletStack(aol, remaining)
		end
	end
	return true
end
aolRestoreLogin:register()

if OtMadness.registerItemLookFormatter then
	OtMadness.registerItemLookFormatter("prevent_loss", function(item)
		if OtMadness.PreventLossAmulets[item:getId()] then
			return "Prevents item loss on death."
		end
		return nil
	end)
end
