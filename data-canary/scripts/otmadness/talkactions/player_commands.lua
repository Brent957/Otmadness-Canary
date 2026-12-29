-- OtMadness Player TalkActions (Info, Stats, Broadcast, Monster Outfit Changers)
-- Ported from Aries 0.4:
--   !help, !spells, !other, !rules, !staff, !housewipe,
--   !broadcast, !currenthealth, !currentmana, !critchance, !critchance2,
--   !outfit, /taintoutfit

-- ---------------------------------------------------------------------------
-- Info Commands (!help, !spells, !other, !rules, !staff, !housewipe)
-- ---------------------------------------------------------------------------
local infoTexts = {
	["!help"] = table.concat({
		"Welcome to OTMadness!",
		"!rules - read these!",
		"!buytools - buys tools once every hour!",
		"!buyrunes - buys runes once every hour!",
		"!other - opens a list of other commands",
		"!spells - opens a list of spells and such",
		"!staff - opens a list of VIP commands",
		"You can buy AOLs above DP.",
		"Have fun on OTMadness!",
	}, "\n"),

	["!other"] = table.concat({
		"Other Commands:",
		"!buypromotion - buys first promotion for FREE",
		"!buysecondpromotion - buys second promotion for 10 Epic Peanuts",
		"!buyaddon - buys both first and second addons for 1kk",
		"!buypowergem - buys a powergem for 1 Epic Walnut (Helmet of the Ancients)",
		"!buyinfernoaol / !buyarchmageaol",
		"!learnmineskill / !buyminingskill / !mineskill",
	}, "\n"),

	["!rules"] = table.concat({
		"OTMadness Rules:",
		"1. No AFK botting - there will be checks!",
		"2. No auto-responder or auto-logout.",
		"3. Do not ask for raids or events.",
		"4. No account sharing.",
		"5. Respect the staff and no spawn blocking.",
	}, "\n"),

	["!staff"] = table.concat({
		"VIP Commands:",
		"!teletemple, !telehouse, !telebizmo, !telebazma",
		"!telebling, !telechuck, !teledemon, !telelight, !teleass",
	}, "\n"),

	["!housewipe"] = table.concat({
		"Information on House Wipes:",
		"On a set date, inactive houses will be cleared and items removed.",
		"There is a 2 week notice before any house wipe so you can remove valuables.",
		"Custom house owners keep ownership, but should still move valuables before a wipe.",
	}, "\n"),

	["!spells"] = table.concat({
		"Spells & Commands:",
		"Sorcerer: exevo gran mas vis, exevo gran mas flam, exevo mort hur, exevo flam hur",
		"Druid: exevo gran mas tera, exevo gran mas frigo, exevo tera hur, exevo frigo hur",
		"Paladin: exevo mas san, exori san, exevo san hur",
		"Knight: exori, exori mas, exori gran, exori hur",
		"All Vocs: waste100mana .. waste50000000mana",
		"Stats (10k): !currenthealth, !currentmana, !critchance, !critchance2",
		"Houses: !buyhouse, !sellhouse, !leavehouse",
	}, "\n"),
}

local infoTalk = TalkAction("!help", "!spells", "!other", "!rules", "!staff", "!housewipe")

function infoTalk.onSay(player, words, param)
	if player:getLevel() <= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Sorry, you need level 2 to use this function.")
		return true
	end
	local msg = infoTexts[words:lower()]
	if msg then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, msg)
	end
	return true
end

infoTalk:separator(" ")
infoTalk:groupType("normal")
infoTalk:register()

-- ---------------------------------------------------------------------------
-- !broadcast (costs 1 Epic Peanut 7910)
-- ---------------------------------------------------------------------------
local broadcastTalk = TalkAction("!broadcast")
broadcastTalk:separator(" ")

function broadcastTalk.onSay(player, words, param)
	if param == "" then
		player:sendCancelMessage("Usage: !broadcast <message>")
		return true
	end
	if player:removeItem(841, 1) then
		Game.broadcastMessage("[" .. player:getName() .. "]: " .. param, MESSAGE_GAME_HIGHLIGHT)
	else
		player:sendCancelMessage("You need 1 epic peanut to broadcast a message.")
	end
	return true
end

broadcastTalk:groupType("normal")
broadcastTalk:register()

-- ---------------------------------------------------------------------------
-- Stat Check Commands (10,000 gp): !currenthealth, !currentmana, !critchance, !critchance2
-- ---------------------------------------------------------------------------
local statTalk = TalkAction("!currenthealth", "!currentmana", "!critchance", "!critchance2")

function statTalk.onSay(player, words, param)
	if not player:removeMoney(10000) then
		player:sendTextMessage(MESSAGE_LOOK, "OTMadness: Sorry, you do not have enough money.")
		return true
	end

	local cmd = words:lower()
	if cmd == "!currenthealth" then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OTMadness: You have " .. player:getHealth() .. " / " .. player:getMaxHealth() .. " Health.")
	elseif cmd == "!currentmana" then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OTMadness: You have " .. player:getMana() .. " / " .. player:getMaxMana() .. " Mana.")
	elseif cmd == "!critchance" then
		local crit = string.format("%.2f", player:getLevel() / 15000)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OTMadness: You have " .. crit .. "% chance to get a critical hit with spells.")
	elseif cmd == "!critchance2" then
		local crit = string.format("%.2f", player:getLevel() / 50000)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "OTMadness: You have " .. crit .. "% chance to get a critical hit with UE spells and CODs.")
	end
	return true
end

statTalk:separator(" ")
statTalk:groupType("normal")
statTalk:register()

-- ---------------------------------------------------------------------------
-- Monster Outfit Changers: !outfit <mob> (requires book 6103 or 1x ruby 2147)
--                          /taintoutfit <mob> (requires ring 4387 equipped)
-- ---------------------------------------------------------------------------
local mobOutfits = {
	["male"] = { lookType = 127 }, ["female"] = { lookType = 126 },
	["morgaroth"] = { lookType = 12 }, ["demon"] = { lookType = 35 },
	["ancient scarab"] = { lookType = 79 }, ["badger"] = { lookType = 105 },
	["banshee"] = { lookType = 78 }, ["bat"] = { lookType = 122 },
	["bear"] = { lookType = 16 }, ["behemoth"] = { lookType = 55 },
	["beholder"] = { lookType = 17 }, ["black sheep"] = { lookType = 13 },
	["blue djinn"] = { lookType = 18 }, ["bone beast"] = { lookType = 101 },
	["bug"] = { lookType = 45 }, ["pink butterfly"] = { lookType = 213 },
	["blue butterfly"] = { lookType = 227 }, ["red butterfly"] = { lookType = 228 },
	["carniphila"] = { lookType = 120 }, ["cave rat"] = { lookType = 56 },
	["centipede"] = { lookType = 124 }, ["chicken"] = { lookType = 111 },
	["cobra"] = { lookType = 81 }, ["crab"] = { lookType = 112 },
	["crocodile"] = { lookType = 119 }, ["crypt shambler"] = { lookType = 100 },
	["cyclops"] = { lookType = 22 }, ["deer"] = { lookType = 31 },
	["demon skeleton"] = { lookType = 37 }, ["dog"] = { lookType = 32 },
	["dragon"] = { lookType = 34 }, ["dragon lord"] = { lookType = 39 },
	["dwarf"] = { lookType = 69 }, ["dwarf geomancer"] = { lookType = 66 },
	["dwarf guard"] = { lookType = 70 }, ["dwarf soldier"] = { lookType = 71 },
	["dworc fleshhunter"] = { lookType = 215 }, ["dworc venomsniper"] = { lookType = 216 },
	["dworc voodoomaster"] = { lookType = 214 }, ["efreet"] = { lookType = 103 },
	["elder beholder"] = { lookType = 108 }, ["elephant"] = { lookType = 211 },
	["elf"] = { lookType = 62 }, ["elf arcanist"] = { lookType = 63 },
	["elf scout"] = { lookType = 64 }, ["fire devil"] = { lookType = 40 },
	["fire elemental"] = { lookType = 49 }, ["flamingo"] = { lookType = 212 },
	["frost troll"] = { lookType = 53 }, ["gargoyle"] = { lookType = 95 },
	["gazer"] = { lookType = 109 }, ["ghost"] = { lookType = 48 },
	["ghoul"] = { lookType = 18 }, ["giant spider"] = { lookType = 38 },
	["goblin"] = { lookType = 61 }, ["green djinn"] = { lookType = 51 },
	["hero"] = { lookType = 73 }, ["hyaena"] = { lookType = 94 },
	["hydra"] = { lookType = 121 }, ["kongra"] = { lookType = 116 },
	["larva"] = { lookType = 82 }, ["lich"] = { lookType = 99 },
	["lion"] = { lookType = 41 }, ["lizard sentinel"] = { lookType = 114 },
	["lizard snakecharmer"] = { lookType = 115 }, ["lizard templar"] = { lookType = 113 },
	["marid"] = { lookType = 104 }, ["merlkin"] = { lookType = 117 },
	["minotaur"] = { lookType = 25 }, ["minotaur archer"] = { lookType = 24 },
	["minotaur guard"] = { lookType = 29 }, ["minotaur mage"] = { lookType = 23 },
	["monk"] = { lookType = 57 }, ["mummy"] = { lookType = 65 },
	["necromancer"] = { lookType = 9 }, ["orc"] = { lookType = 5 },
	["orc berserker"] = { lookType = 8 }, ["orc leader"] = { lookType = 59 },
	["orc rider"] = { lookType = 4 }, ["orc shaman"] = { lookType = 6 },
	["orc spearman"] = { lookType = 50 }, ["orc warlord"] = { lookType = 2 },
	["orc warrior"] = { lookType = 7 }, ["panda"] = { lookType = 123 },
	["parrot"] = { lookType = 217 }, ["pig"] = { lookType = 60 },
	["poison spider"] = { lookType = 36 }, ["polar bear"] = { lookType = 42 },
	["priestess"] = { lookType = 58 }, ["rabbit"] = { lookType = 74 },
	["rat"] = { lookType = 21 }, ["rotworm"] = { lookType = 26 },
	["scarab"] = { lookType = 83 }, ["scorpion"] = { lookType = 43 },
	["sheep"] = { lookType = 14 }, ["sibang"] = { lookType = 118 },
	["skeleton"] = { lookType = 33 }, ["skunk"] = { lookType = 106 },
	["slime"] = { lookType = 19 }, ["snake"] = { lookType = 28 },
	["spider"] = { lookType = 30 }, ["swamp troll"] = { lookType = 76 },
	["tarantula"] = { lookType = 219 }, ["terror bird"] = { lookType = 218 },
	["tiger"] = { lookType = 125 }, ["troll"] = { lookType = 15 },
	["vampire"] = { lookType = 68 }, ["war wolf"] = { lookType = 3 },
	["winter wolf"] = { lookType = 52 }, ["wasp"] = { lookType = 44 },
	["witch"] = { lookType = 54 }, ["wtch"] = { lookType = 54 },
	["wolf"] = { lookType = 27 }, ["omruc"] = { lookType = 84 },
	["morguthis"] = { lookType = 85 }, ["thalas"] = { lookType = 86 },
	["dipthrah"] = { lookType = 87 }, ["ashmunrah"] = { lookType = 88 },
	["mahrdis"] = { lookType = 89 }, ["vashresamun"] = { lookType = 90 },
	["rahemos"] = { lookType = 91 }, ["serpent spawn"] = { lookType = 220 },
	["blood crab"] = { lookType = 200 }, ["carrion worm"] = { lookType = 192 },
	["ferumbras"] = { lookType = 229 }, ["mammoth"] = { lookType = 199 },
	["pirate buccaneer"] = { lookType = 97 }, ["pirate corsair"] = { lookType = 98 },
	["pirate cutthroat"] = { lookType = 96 }, ["pirate ghost"] = { lookType = 196 },
	["pirate skeleton"] = { lookType = 195 }, ["quara constrictor"] = { lookType = 46 },
	["quara hydromancer"] = { lookType = 47 }, ["quara mantassin"] = { lookType = 72 },
	["quara pincher"] = { lookType = 77 }, ["quara predator"] = { lookType = 20 },
	["thornback tortoise"] = { lookType = 198 }, ["toad"] = { lookType = 222 },
	["tortoise"] = { lookType = 197 }, ["water elemental"] = { lookType = 11 },
	["enlightened of the cult"] = { lookType = 193 },
	["adept of the cult"] = { lookType = 194, lookHead = 114, lookBody = 94, lookLegs = 94, lookFeet = 57 },
	["acolyte of the cult"] = { lookType = 194, lookHead = 114, lookBody = 121, lookLegs = 121, lookFeet = 57 },
	["azure frog"] = { lookType = 226, lookHead = 69, lookBody = 66, lookLegs = 69, lookFeet = 66 },
	["coral frog"] = { lookType = 226, lookHead = 114, lookBody = 98, lookLegs = 97, lookFeet = 114 },
	["crimson frog"] = { lookType = 226, lookHead = 94, lookBody = 78, lookLegs = 94, lookFeet = 78 },
	["betrayed wraith"] = { lookType = 233 }, ["blightwalker"] = { lookType = 246 },
	["dark torturer"] = { lookType = 234 }, ["defiler"] = { lookType = 238 },
	["destroyer"] = { lookType = 236 }, ["diabolic imp"] = { lookType = 237 },
	["hand of cursed fate"] = { lookType = 230 }, ["hellfire fighter"] = { lookType = 243 },
	["hellhound"] = { lookType = 240 }, ["lost soul"] = { lookType = 232 },
	["plaguesmith"] = { lookType = 247 }, ["phantasm"] = { lookType = 241 },
	["spectre"] = { lookType = 235 }, ["undead dragon"] = { lookType = 231 },
	["ice golem"] = { lookType = 261 }, ["yeti"] = { lookType = 110 },
	["frost giant"] = { lookType = 257 }, ["frost giantess"] = { lookType = 265 },
	["crystal spider"] = { lookType = 263 }, ["frost dragon"] = { lookType = 248 },
	["ice witch"] = { lookType = 149, lookHead = 0, lookBody = 47, lookLegs = 105, lookFeet = 105, lookAddons = 3 },
	["penguin"] = { lookType = 250 }, ["silver rabbit"] = { lookType = 262 },
	["chakoya toolshaper"] = { lookType = 259 }, ["chakoya tribewarden"] = { lookType = 249 },
	["chakoya windcaller"] = { lookType = 260 }, ["juggernaut"] = { lookType = 244 },
	["squirrel"] = { lookType = 274 }, ["cat"] = { lookType = 276 },
	["dragon hatchling"] = { lookType = 271 }, ["dragon lord hatchling"] = { lookType = 272 },
	["frost dragon hatchling"] = { lookType = 283 }, ["troll champion"] = { lookType = 281 },
	["island troll"] = { lookType = 15 }, ["cyclops drone"] = { lookType = 280 },
	["sea serpent"] = { lookType = 275 }, ["cyclops smith"] = { lookType = 277 },
}

local function applyMobOutfit(player, name, mob)
	local outfit = {
		lookType = mob.lookType,
		lookHead = mob.lookHead or 0,
		lookBody = mob.lookBody or 0,
		lookLegs = mob.lookLegs or 0,
		lookFeet = mob.lookFeet or 0,
		lookAddons = mob.lookAddons or 0,
	}
	local cond = Condition(CONDITION_OUTFIT)
	cond:setOutfit(outfit)
	cond:setTicks(3600000 * 5)
	player:addCondition(cond)

	local ppos = player:getPosition()
	for _, eff in ipairs({ 13, 12, 7, 8, 11, 16 }) do
		ppos:sendMagicEffect(eff)
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You turned into a " .. name .. ".")
end

local outfitTalk = TalkAction("!outfit")
outfitTalk:separator(" ")

function outfitTalk.onSay(player, words, param)
	local name = param:lower():gsub('^"', ''):gsub('"$', '')
	local mob = mobOutfits[name]
	if not mob then
		player:sendCancelMessage("Invalid outfit. Usage: !outfit <monster name>")
		return true
	end
	if player:getItemCount(6103) >= 1 or player:removeItem(3030, 1) then
		applyMobOutfit(player, name, mob)
	else
		player:sendCancelMessage("Sorry, you do not have the required item.")
	end
	return true
end

outfitTalk:groupType("normal")
outfitTalk:register()

local taintOutfitTalk = TalkAction("/taintoutfit")
taintOutfitTalk:separator(" ")

function taintOutfitTalk.onSay(player, words, param)
	local name = param:lower():gsub('^"', ''):gsub('"$', '')
	local mob = mobOutfits[name]
	if not mob then
		player:sendCancelMessage("Invalid outfit. Usage: /taintoutfit <monster name>")
		return true
	end
	local ring = player:getSlotItem(CONST_SLOT_RING)
	if ring and ring:getId() == 2569 then
		applyMobOutfit(player, name, mob)
	else
		player:sendCancelMessage("Sorry, you do not have the required ring equipped.")
	end
	return true
end

taintOutfitTalk:groupType("normal")
taintOutfitTalk:register()
