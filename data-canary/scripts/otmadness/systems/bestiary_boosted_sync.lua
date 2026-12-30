-- Automatically resets stale pre-custom boosted_creature / boosted_boss DB rows
-- (raceid < 50000) during datapack script load, right before Canary's
-- Game::loadBoostedCreature() and IOBosstiary::loadBoostedBoss() execute.
-- Also runs a one-time cleanup of pre-custom player_prey / player_taskhunt rows
-- so players never trigger "Unknown monster type raceid" errors on login.
if db and db.query then
	db.query("UPDATE `boosted_creature` SET `date` = 0 WHERE `raceid` < 50000")
	db.query("UPDATE `boosted_boss` SET `date` = 0 WHERE `raceid` < 50000")
	if kv and kv.scoped then
		local meta = kv.scoped("otmadness_bestiary")
		if meta:get("prey_reset_v1") ~= 1 then
			db.query("DELETE FROM `player_prey`")
			db.query("DELETE FROM `player_taskhunt`")
			meta:set("prey_reset_v1", 1)
		end
	end
end
