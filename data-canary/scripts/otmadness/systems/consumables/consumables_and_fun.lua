-- OtMadness Consumables, Mystery Eggs, Potions & Fun Items
-- Ported from Aries 0.4:
--   yellowegg (6541), blueegg (6543), greenegg (6544 - fixed removal bug!), purpleegg (6545),
--   newfood (2112, 6501), inffood (2361), bong (2093, 2099, 7499), bong2 (4386), xhelm (4368),
--   furboots (4388), shank/shank2 (2015 <-> 2024), potions (7588-7591, 7618, 7620)

-- ---------------------------------------------------------------------------
-- Mystery Eggs (6541, 6543, 6544, 6545)
-- ---------------------------------------------------------------------------
local eggAction = Action()

function eggAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local id = item:getId()
	if id == 6541 then
		-- Yellow egg
		if math.random(1, 2) == 1 then
			player:addItem(836, 2)
		else
			player:addItem(2814, 1)
		end
		item:remove(1)
		return true
	elseif id == 6543 then
		-- Blue egg
		local rewards = { 824, 823, 819, 3442, 3049 }
		player:addItem(rewards[math.random(#rewards)], 1)
		item:remove(1)
		return true
	elseif id == 6544 then
		-- Green egg (fixes Aries bug that tried to remove 6543 instead of 6544)
		local rewards = { 830, 811, 812, 813, 3414 }
		player:addItem(rewards[math.random(#rewards)], 1)
		item:remove(1)
		return true
	elseif id == 6545 then
		-- Purple egg
		local r = math.random(1, 9)
		if r <= 3 then
			player:addItem(3150, 3)
		elseif r == 4 or r == 6 then
			player:addItem(3190, 3)
		elseif r == 5 then
			player:addItem(3182, 3)
		else
			player:addItem(3169, 3)
		end
		item:remove(1)
		return true
	end
	return false
end

eggAction:id(6541, 6543, 6544, 6545)
eggAction:register()

-- ---------------------------------------------------------------------------
-- Vocation Food (2112, 6501) & Infinite Food (2361)
-- ---------------------------------------------------------------------------
local energyCond = Condition(CONDITION_ENERGY)
energyCond:addDamage(15, 2000, -500)

local newFoodAction = Action()

function newFoodAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local voc = player:getVocation():getId()
	if voc == 1 or voc == 5 or voc == 9 or voc == 13 or voc == 17 then
		player:say("Necromancer", TALKTYPE_MONSTER_SAY)
		player:addCondition(energyCond)
		player:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
	elseif voc == 2 or voc == 6 or voc == 10 or voc == 14 or voc == 18 then
		player:say("Shaman", TALKTYPE_MONSTER_SAY)
		player:addCondition(energyCond)
		player:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
	elseif voc == 3 or voc == 7 or voc == 11 or voc == 15 or voc == 19 then
		player:say("Mercenary", TALKTYPE_MONSTER_SAY)
	elseif voc == 4 or voc == 8 or voc == 12 or voc == 16 or voc == 20 then
		player:say("Ninja", TALKTYPE_MONSTER_SAY)
		player:addCondition(energyCond)
		player:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
	elseif voc == 50 then
		local reg = player:getCondition(CONDITION_REGENERATION, CONDITIONID_DEFAULT)
		if reg and (reg:getTicks() / 1000) + 150 >= 400 then
			player:sendCancelMessage("You cannot eat anymore.")
		else
			player:say("Gangster", TALKTYPE_MONSTER_SAY)
			player:feed(150)
		end
	elseif voc == 51 then
		player:say("Sissy", TALKTYPE_MONSTER_SAY)
	elseif voc == 60 then
		player:say("Do you know the muffin man??", TALKTYPE_MONSTER_SAY)
	elseif voc == 55 then
		player:say("You are an admin, you do not need food!", TALKTYPE_MONSTER_SAY)
	else
		player:sendCancelMessage("You cannot eat anymore.")
	end
	return true
end

newFoodAction:id(2993, 6500)
newFoodAction:register()

local infFoodAction = Action()

function infFoodAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local reg = player:getCondition(CONDITION_REGENERATION, CONDITIONID_DEFAULT)
	if reg and (reg:getTicks() / 1000) + 60 > 400 then
		player:sendCancelMessage("You cannot eat anymore.")
		return true
	end
	player:feed(60)
	player:say("Crunch", TALKTYPE_MONSTER_SAY)
	return true
end

infFoodAction:id(3249)
infFoodAction:register()

-- ---------------------------------------------------------------------------
-- Bongs (2093, 2099, 7499, 4386), X-Helm (4368), Fur Boots (4388), Shanks (2015 <-> 2024)
-- ---------------------------------------------------------------------------
local drunkCond = Condition(CONDITION_DRUNK)
drunkCond:setParameter(CONDITION_PARAM_TICKS, 10000)

local funItemsAction = Action()

function funItemsAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local id = item:getId()
	if id == 2974 or id == 2980 or id == 141 or id == 2568 then
		local reg = player:getCondition(CONDITION_REGENERATION, CONDITIONID_DEFAULT)
		if reg and (reg:getTicks() / 1000) + 60 > 400 then
			player:sendCancelMessage("Take it easy!")
			return true
		end
		player:feed(60)
		player:addHealth(-100)
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
		player:say("puff...puff...", TALKTYPE_MONSTER_SAY)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You feel really stoned.")
		if id ~= 2568 then
			player:addCondition(drunkCond)
		end
		return true
	elseif id == 2550 then
		local reg = player:getCondition(CONDITION_REGENERATION, CONDITIONID_DEFAULT)
		if reg and (reg:getTicks() / 1000) + 50 > 500 then
			player:sendCancelMessage("No Spamming!")
			return true
		end
		player:feed(50)
		player:addHealth(-100)
		player:getPosition():sendMagicEffect(CONST_ME_POFF)
		player:say("You have messed up now.", TALKTYPE_MONSTER_SAY)
		player:addCondition(drunkCond)
		return true
	elseif id == 2570 then
		player:say("And them apple bottom jeans", TALKTYPE_MONSTER_SAY)
		return true
	elseif id == 2885 then
		player:say("WHO WANTS A PIECE OF ME!?", TALKTYPE_MONSTER_SAY)
		item:transform(2894)
		return true
	elseif id == 2894 then
		player:say("Ugh my Head!! BEEEER!", TALKTYPE_MONSTER_SAY)
		item:transform(2885)
		return true
	end
	return false
end

funItemsAction:id(2974, 2980, 141, 2568, 2550, 2570, 2885, 2894)
funItemsAction:register()

-- ---------------------------------------------------------------------------
-- OtMadness Custom Potions (7588, 7589, 7590, 7591, 7618, 7620)
-- ---------------------------------------------------------------------------
local potions = {
	[266] = { kind = "health", min = 170, max = 230, empty = 285 },
	[268] = { kind = "mana",   min = 170, max = 230, empty = 285 },
	[236] = { kind = "health", min = 300, max = 500, empty = 283 },
	[237] = { kind = "mana",   min = 300, max = 500, empty = 283 },
	[239] = { kind = "health", min = 500, max = 800, empty = 284 },
	[238] = { kind = "mana",   min = 500, max = 800, empty = 284 },
}

local potionAction = Action()

function potionAction.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local cfg = potions[item:getId()]
	if not cfg then
		return false
	end

	local amount = math.random(cfg.min, cfg.max)
	if cfg.kind == "health" then
		player:addHealth(amount)
	else
		player:addMana(amount)
	end
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	player:say("Aaaah...", TALKTYPE_MONSTER_SAY)

	if item:getCount() > 1 then
		item:remove(1)
		player:addItem(cfg.empty, 1)
	else
		item:transform(cfg.empty)
	end
	return true
end

for id in pairs(potions) do
	potionAction:id(id)
end
potionAction:register()
