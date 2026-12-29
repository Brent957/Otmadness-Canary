-- OtMadness Auto-Loot & Backpack Defaults (Canary RevScriptSys)
-- Ensures characters start with AutoLoot enabled (all kills including bosses)
-- and a main backpack equipped so Canary's Quick Loot / AutoLoot always works out of the box.

local DEFAULT_BACKPACK_ID = 2854 -- brown backpack (Canary client ID)

local autoLootDefaults = CreatureEvent("OtMadnessAutoLootDefaults")

function autoLootDefaults.onLogin(player)
	if not player then
		return true
	end

	-- Enable AutoLoot (2 = all kills including bosses) on first login unless the player already configured it
	if configManager.getBoolean(configKeys.AUTOLOOT) then
		local current = player:kv():scoped("features"):get(Features.AutoLoot)
		if current == nil then
			player:setFeature(Features.AutoLoot, 2)
		end
	end

	-- Ensure newly created / SQL-seeded characters have a backpack for loot to land in
	if not player:getSlotItem(CONST_SLOT_BACKPACK) then
		player:addItem(DEFAULT_BACKPACK_ID, 1, false, 1, CONST_SLOT_BACKPACK)
	end

	return true
end

autoLootDefaults:register()
