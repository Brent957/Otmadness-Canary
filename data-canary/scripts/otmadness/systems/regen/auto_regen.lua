-- OtMadness Base Regeneration Auto-Feed (RevScriptSys)
-- Ensures characters (including newly created / SQL-seeded test chars) start with
-- active base vocation regeneration without needing to eat food first.
-- Also refreshes regen rates when promoted/relogging.

local AUTO_FEED_SECONDS = 3600 -- 1 hour of food ticks on login

local autoRegenLogin = CreatureEvent("OtMadnessAutoRegenLogin")

function autoRegenLogin.onLogin(player)
	local cond = player:getCondition(CONDITION_REGENERATION, CONDITIONID_DEFAULT)
	if not cond then
		player:feed(AUTO_FEED_SECONDS)
	elseif cond:getTicks() < 600 * 1000 then
		player:feed(AUTO_FEED_SECONDS)
	end
	return true
end

autoRegenLogin:register()
