-- Automatically resets stale pre-custom boosted_creature / boosted_boss DB rows
-- (raceid < 50000) during datapack script load, right before Canary's
-- Game::loadBoostedCreature() and IOBosstiary::loadBoostedBoss() execute.
-- Once a custom OtMadness creature/boss (raceid >= 50000) is selected, this is a no-op.
if db and db.query then
	db.query("UPDATE `boosted_creature` SET `date` = 0 WHERE `raceid` < 50000")
	db.query("UPDATE `boosted_boss` SET `date` = 0 WHERE `raceid` < 50000")
end
