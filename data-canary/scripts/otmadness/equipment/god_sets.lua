-- OtMadness GOD-Only Equipment Set Spawner (RevScriptSys)
-- Usage (GOD accounts only):
--   !s1 .. !s18  -> Spawns the full set inside its matching bag
--   !sets        -> Lists all available set commands

OtMadness = OtMadness or {}
OtMadness.EquipmentSets = {
	-- Main OtMadness progression sets (matching Aries tier order)
	["!s1"] = {
		name = "Kings Set",
		bag = 7343, -- kings bag (8.60:7343)
		items = {
			3385, -- kings helmet (8.60:2491)
			3381, -- kings armor (8.60:2487)
			3382, -- kings legs (8.60:2488)
			3550, -- kings boots (8.60:2641)
			3419, -- kings shield (8.60:2519)
			3091, -- kings ring (8.60:2207)
			3024, -- kings amulet (8.60:2141)
			3280, -- kings sword (8.60:2392)
			7456, -- kings axe (8.60:7456)
			7431, -- kings mace (8.60:7431)
			7363, -- kings bolt (8.60:7363)
			7429, -- kings staff (8.60:7429)
		},
	},
	["!s2"] = {
		name = "Dragon Slayers Set",
		bag = 2872, -- dragon slayers bag (8.60:3940)
		items = {
			3400, -- dragon slayers helmet (8.60:2506)
			3386, -- dragon slayers armor (8.60:2492)
			3363, -- dragon slayers legs (8.60:2469)
			3556, -- dragon slayers boots (8.60:3982)
			3422, -- dragon slayers shield (8.60:2522)
			3052, -- dragon slayers ring (8.60:2168)
			3085, -- dragon slayers amulet (8.60:2201)
			7405, -- dragon slayers sword (8.60:7405)
			7388, -- dragon slayers axe (8.60:7388)
			7422, -- dragon slayers mace (8.60:7422)
			6528, -- dragon slayers bolt (8.60:6529)
			3065, -- dragon slayers staff (8.60:2181)
		},
	},
	["!s3"] = {
		name = "Bling Bling Set",
		bag = 2871, -- bling bling bag (8.60:2004)
		items = {
			3365, -- bling bling helmet (8.60:2471)
			3360, -- bling bling armor (8.60:2466)
			3364, -- bling bling legs (8.60:2470)
			3555, -- bling bling boots (8.60:2646)
			3423, -- bling bling shield (8.60:2523)
			3006, -- bling bling ring (8.60:2123)
			3013, -- bling bling amulet (8.60:2130)
			7391, -- bling bling sword (8.60:7391)
			3331, -- bling bling axe (8.60:2443)
			3325, -- bling bling mace (8.60:2437)
			3447, -- bling bling arrow (8.60:2544)
			7410, -- bling bling staff (8.60:7410)
		},
	},
	["!s4"] = {
		name = "Gladiators Set",
		bag = 2870, -- gladiators bag (8.60:2003)
		items = {
			3391, -- gladiators helmet (8.60:2497)
			3397, -- gladiators armor (8.60:2503)
			3398, -- gladiators legs (8.60:2504)
			3079, -- gladiators boots (8.60:2195)
			3439, -- gladiators shield (8.60:2539)
			3007, -- gladiators ring (8.60:2124)
			3014, -- gladiators amulet (8.60:2131)
			7449, -- gladiators sword (8.60:7449)
			7411, -- gladiators axe (8.60:7411)
			7392, -- gladiators mace (8.60:7392)
			7364, -- gladiators arrow (8.60:7364)
			7387, -- gladiators staff (8.60:7387)
		},
	},
	["!s5"] = {
		name = "Demon Slayers Set",
		bag = 5926, -- demon slayers bag (8.60:5926)
		items = {
			3387, -- demon slayers helmet (8.60:2493)
			3388, -- demon slayers armor (8.60:2494)
			3389, -- demon slayers legs (8.60:2495)
			5461, -- demon slayers boots (8.60:5462)
			6390, -- demon slayers shield (8.60:6391)
			6299, -- demon slayers ring (8.60:6300)
			3081, -- demon slayers amulet (8.60:2197)
			7416, -- demon slayers sword (8.60:7416)
			7419, -- demon slayers axe (8.60:7419)
			3309, -- demon slayers mace (8.60:2421)
			763, -- demon slayers arrow (8.60:7840)
			7430, -- demon slayers staff (8.60:7430)
			3168, -- demon slayers rune (8.60:2281)
		},
	},
	["!s6"] = {
		name = "Lightning Lords Set",
		bag = 5949, -- lightning lords bag (8.60:5949)
		items = {
			828, -- lightning lords helmet (8.60:7901)
			825, -- lightning lords armor (8.60:7898)
			822, -- lightning lords legs (8.60:7895)
			820, -- lightning lords boots (8.60:7893)
			3413, -- lightning lords shield (8.60:2513)
			3051, -- lightning lords ring (8.60:2167)
			816, -- lightning lords amulet (8.60:7889)
			7420, -- lightning lords sword (8.60:7420)
			7454, -- lightning lords axe (8.60:7454)
			3333, -- lightning lords mace (8.60:2445)
			3310, -- lightning lords hammer (8.60:2422)
			761, -- lightning lords arrow (8.60:7838)
			7451, -- lightning lords staff (8.60:7451)
			5809, -- lightning lords soul stone (8.60:5809)
		},
	},
	["!s7"] = {
		name = "Assassins Set",
		bag = 7342, -- assassins bag (8.60:7342)
		items = {
			830, -- assassins helmet (8.60:7903)
			811, -- assassins armor (8.60:7884)
			812, -- assassins legs (8.60:7885)
			813, -- assassins boots (8.60:7886)
			3414, -- assassins shield (8.60:2514)
			3092, -- assassins ring (8.60:2208)
			814, -- assassins amulet (8.60:7887)
			6527, -- assassins sword (8.60:6528)
			3303, -- assassins axe (8.60:2415)
			3312, -- assassins mace (8.60:2424)
			3304, -- assassins prybar (8.60:2416)
			774, -- assassins arrow (8.60:7850)
			3343, -- assassins staff (8.60:3961)
			3492, -- assassins death worm (8.60:3976)
			3169, -- assassins rune (8.60:2282)
		},
	},
	["!s8"] = {
		name = "Ice Kings Set",
		bag = 2869, -- ice kings bag (8.60:2002)
		items = {
			829, -- ice kings helmet (8.60:7902)
			824, -- ice kings armor (8.60:7897)
			823, -- ice kings legs (8.60:7896)
			819, -- ice kings boots (8.60:7892)
			3442, -- ice kings shield (8.60:2542)
			3049, -- ice kings ring (8.60:2165)
			815, -- ice kings amulet (8.60:7888)
			7407, -- ice kings sword (8.60:7407)
			7455, -- ice kings axe (8.60:7455)
			7450, -- ice kings mace (8.60:7450)
			3061, -- ice kings skull basher (8.60:2177)
			762, -- ice kings arrow (8.60:7839)
			3067, -- ice kings staff (8.60:2183)
			6536, -- Ice Kings Frozen Tear (8.60:6536)
			3170, -- ice kings rune (8.60:2283)
		},
	},
	["!s9"] = {
		name = "Inferno Set",
		bag = 3253, -- inferno bag (8.60:2365)
		items = {
			3390, -- inferno helmet (8.60:2496)
			826, -- inferno armor (8.60:7899)
			821, -- inferno legs (8.60:7894)
			818, -- inferno boots (8.60:7891)
			3433, -- inferno shield (8.60:2533)
			3098, -- inferno ring (8.60:2214)
			817, -- inferno amulet (8.60:7890)
			7402, -- inferno sword (8.60:7402)
			7413, -- inferno axe (8.60:7413)
			7381, -- inferno mace (8.60:7381)
			7437, -- inferno hammer (8.60:7437)
			7365, -- inferno arrow (8.60:7365)
			7379, -- inferno staff (8.60:7379)
			6499, -- essence of inferno (8.60:6500)
			3171, -- inferno rune (8.60:2284)
		},
	},
	["!s10"] = {
		name = "Archmages Set",
		bag = 2861, -- archmages bag (8.60:1995)
		items = {
			3574, -- Archmages Helmet (8.60:2663)
			3567, -- Archmages armor (8.60:2656)
			645, -- Archmages legs (8.60:7730)
			6529, -- Archmages boots (8.60:6132)
			3434, -- Archmages shield (8.60:2534)
			2971, -- Archmages ring (8.60:2090)
			3082, -- archmages amulet (8.60:2198)
			7382, -- archmages sword (8.60:7382)
			6553, -- archmages axe (8.60:6553)
			7421, -- archmages mace (8.60:7421)
			7441, -- archmages icecube (8.60:7441)
			3239, -- archmages arrow (8.60:2352)
			3341, -- archmages staff (8.60:2453)
			4837, -- archmages ice shard (8.60:4848)
			3167, -- archmages rune (8.60:2280)
		},
	},
	["!s11"] = {
		name = "God (Olympian) Set",
		bag = 9604, -- dameters naturebag (legacy 8262) (8.60:10521)
		items = {
			8864, -- apollos helmet (legacy 8270) (8.60:9778)
			8039, -- hades tunic (legacy 8274) (8.60:8867)
			10387, -- poseidons legs (legacy 8258) (8.60:11304)
			10200, -- hermes sandals (legacy 8273) (8.60:11117)
			8077, -- aphrodites shield (legacy 8265) (8.60:8905)
			9585, -- dionysus ring (legacy 8266) (8.60:10502)
			3082,  -- archmages amulet (8.60:2198)
			8103, -- ares sword (legacy 8267) (8.60:8931)
			8097, -- athenas axe (legacy 8261) (8.60:8925)
			8100, -- hephaestus mace (legacy 8259) (8.60:8928)
			8026, -- artemis arrow (legacy 8263) (8.60:8854)
			8092, -- heras wand (legacy 8264) (8.60:8920)
		},
	},

	-- Starter & Special Custom Sets
	["!s12"] = {
		name = "Caveman Set",
		bag = 2854, -- caveman bag (8.60:1988)
		items = {
			7462, -- caveman helmet (8.60:7462)
			7463, -- caveman shirt (8.60:7463)
			7464, -- caveman thong (8.60:7464)
			3552, -- caveman boots (8.60:2643)
			7460, -- caveman shield (8.60:7460)
			3004, -- caveman ring (8.60:2121)
			3271, -- caveman sword (8.60:2383)
			7433, -- caveman axe (8.60:7433)
			7432, -- caveman mace (8.60:7432)
			3446, -- caveman bolt (8.60:2543)
			3074, -- caveman wand (8.60:2190)
		},
	},
	["!s13"] = {
		name = "Mad Set",
		bag = 5927, -- mad bag (8.60:5927)
		items = {
			3369, -- mad helmet (8.60:2475)
			3370, -- mad armor (8.60:2476)
			3371, -- mad legs (8.60:2477)
			3554, -- mad boots (8.60:2645)
			3429, -- mad shield (8.60:2529)
			3053, -- mad ring (8.60:2169)
			3012, -- mad amulet (8.60:2129)
			7406, -- mad sword (8.60:7406)
			3302, -- mad axe (8.60:2414)
			7415, -- mad mace (8.60:7415)
			3450, -- mad bolt (8.60:2547)
			7424, -- mad staff (8.60:7424)
		},
	},
	["!s14"] = {
		name = "Xen Set",
		bag = 2862, -- Xen-Bag (8.60:1996)
		items = {
			3384, -- Xen-Helmet (8.60:2490)
			3383, -- Xen-Plate (8.60:2489)
			3557, -- Xen-Legs (8.60:2647)
			3023, -- Xen-Sandals (8.60:2140)
			3421, -- Xen-Shield (8.60:2521)
			3077, -- Xen-Relic (8.60:2193)
			3288, -- Xen-Sword (8.60:2400)
			3323, -- Xen-Axe (8.60:2435)
			3340, -- Xen-Mace (8.60:2452)
			7409, -- Xen-Smasher (8.60:7409)
			7378, -- Xen-Spear (8.60:7378)
			3066, -- Xen-Rod (8.60:2182)
			3075, -- Xen-Staff (8.60:2191)
		},
	},
	["!s15"] = {
		name = "Tina Set",
		bag = 2860, -- Tina's Purse (8.60:1994)
		items = {
			3394, -- Tina's DD's (8.60:2500)
			3437, -- Tina's Thong (8.60:2537)
			3016, -- Tina's Ruby Necklace (8.60:2133)
			7414, -- Tina's Bitch Slapper (8.60:7414)
			3046, -- Tina's Magic Queefer (8.60:2162)
			3047, -- Tina's Magic Queefer (8.60:2163)
		},
	},
	["!s16"] = {
		name = "SleepLess Set",
		bag = 2857, -- SleepLess Sand Bag (8.60:1991)
		items = {
			3408, -- SleepLess DeathGaze (8.60:3972)
			3399, -- SleepLess Robe (8.60:2505)
			3401, -- SleepLess Leggings (8.60:2507)
			9611, -- SleepLess QuickFeet (8.60:5919)
			3418, -- SleepLess Support (shield) (8.60:2518)
			3010, -- SleepLess Support (ring) (8.60:2127)
			7367, -- SleepLess Spear (8.60:7367)
		},
	},
	["!s17"] = {
		name = "Mootoo Set",
		bag = 9601, -- The Great Mootoo's Sack (legacy 8254) (8.60:10518)
		items = {
			8037, -- The Great Mootoo's Lovely Lady Lumps (legacy 8257) (8.60:8865)
			9383, -- The Great Mootoo's Short Shorts (legacy 8253) (8.60:10300)
			11468, -- The Great Mootoo's Medal Of Honor (legacy 8256) (8.60:12424)
			11688, -- The Great Mootoo's Bat Of Death (legacy 8255) (8.60:12644)
			7435,  -- The Great Mootoo's Axe of Destruction (8.60:7435)
			7368,  -- The Great Mootoo's Star of Death (8.60:7368)
			3068,  -- The Great Mootoo's Wand Of Chaos (8.60:2184)
		},
	},
	["!s18"] = {
		name = "ZOMGNAOWAI & Specials",
		bag = 2854, -- caveman bag (20 slots) (8.60:1988)
		items = {
			3019,  -- Legendary Chain-Link Necklace of ZOMGNAOWAI (8.60:2136)
			3436,  -- Legendary Battle-Shield Of ZOMGNAOWAI (8.60:2536)
			7390,  -- Legendary Battle-Sword Of ZOMGNAOWAI (8.60:7390)
			3072,  -- Legendary Oblivion-Wand of ZOMGNAOWAI (8.60:2188)
			3230,  -- Complete Epic Full Plate-Helm of the Ancients (8.60:2343)
			8863, -- Deeve's Greaves Of Unleashed Rage (legacy 8252) (8.60:9777)
			8104, -- Infernal Kings Sword (legacy 8251) (8.60:8932)
			3080,  -- broken amulet (8.60:2196)
			141,  -- Blunt (8.60:7499)
		},
	},
}

local SET_ORDER = {
	"!s1", "!s2", "!s3", "!s4", "!s5", "!s6", "!s7", "!s8", "!s9",
	"!s10", "!s11", "!s12", "!s13", "!s14", "!s15", "!s16", "!s17", "!s18",
}

local setTalk = TalkAction(unpack(SET_ORDER))
setTalk:separator(" ")
setTalk:groupType("god")

function setTalk.onSay(player, words, param)
	local setData = OtMadness.EquipmentSets[words:lower()]
	if not setData then
		return true
	end

	logCommand(player, words, param)

	local bag = player:addItem(setData.bag, 1, true)
	if not bag then
		player:sendCancelMessage("Could not create set container.")
		return true
	end

	for _, entry in ipairs(setData.items) do
		local itemId = type(entry) == "table" and entry[1] or entry
		local itemType = ItemType(itemId)
		local count = type(entry) == "table" and entry[2]
			or (itemType:isStackable() and 100 or math.max(1, itemType:getCharges()))
		bag:addItem(itemId, count)
	end

	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("Created %s (%d items) inside %s.", setData.name, #setData.items, bag:getName()))
	return true
end

setTalk:register()

local listTalk = TalkAction("!sets")
listTalk:separator(" ")
listTalk:groupType("god")

function listTalk.onSay(player, words, param)
	local lines = { "OtMadness GOD Set Commands:" }
	for _, cmd in ipairs(SET_ORDER) do
		local setData = OtMadness.EquipmentSets[cmd]
		lines[#lines + 1] = string.format("%s - %s (%d items)", cmd, setData.name, #setData.items)
	end
	player:sendTextMessage(MESSAGE_LOOK, table.concat(lines, "\n"))
	return true
end

listTalk:register()
