-- OtMadness Fixed 100,000 Capacity System (Canary RevScriptSys)
-- Prevents high-level capacity overflow by locking every player's base capacity
-- to 100,000 oz (with gaincap="0" in data/XML/vocations.xml).

local FIXED_CAPACITY = 100000 * 100 -- 100,000 oz (internal unit is hundredths of oz)

local function enforceFixedCapacity(player)
	if not player then
		return
	end
	if (HasInfiniteCapacity and player:hasFlag(HasInfiniteCapacity)) or (CannotPickupItem and player:hasFlag(CannotPickupItem)) then
		return
	end
	if player:getCapacity() ~= FIXED_CAPACITY then
		player:setCapacity(FIXED_CAPACITY)
	end
end

local capLogin = CreatureEvent("OtMadnessFixedCapacityLogin")
function capLogin.onLogin(player)
	enforceFixedCapacity(player)
	player:registerEvent("OtMadnessFixedCapacityAdvance")
	return true
end
capLogin:register()

local capAdvance = CreatureEvent("OtMadnessFixedCapacityAdvance")
function capAdvance.onAdvance(player, skill, oldLevel, newLevel)
	if skill == SKILL_LEVEL then
		enforceFixedCapacity(player)
	end
	return true
end
capAdvance:register()
