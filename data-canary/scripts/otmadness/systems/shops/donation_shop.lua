-- OtMadness Donation Shop Levers (all 66 levers unified into 1 RevScript)
-- Currency: Small Enchanted Amethyst (7762)
-- Legacy IDs 8253-8257 automatically remapped via OtMadness.remapItemId()
-- Ported from Aries 0.4:
--   Inferno: 44000-44013 | Misc: 44020-44035 | Donator Sets 1-3: 44040-44069 | Runes: 44070-44076, 44707

local DONATION_TOKEN_ID = 678

local shopOffers = {
	-- Inferno Set Levers (44000-44013)
	[44000] = { cost = 15, itemId = 3253, count = 1, msg = "You bought an inferno bag." },
	[44001] = { cost = 25, itemId = 3390, count = 1, msg = "Here is your inferno helmet." },
	[44002] = { cost = 20, itemId = 826, count = 1, msg = "Here is your inferno armor." },
	[44003] = { cost = 20, itemId = 821, count = 1, msg = "Here is your inferno legs." },
	[44004] = { cost = 20, itemId = 818, count = 1, msg = "Here is your inferno boots." },
	[44005] = { cost = 20, itemId = 3433, count = 1, msg = "Here is your inferno shield." },
	[44006] = { cost = 20, itemId = 3098, count = 1, msg = "Here is your inferno ring." },
	[44007] = { cost = 20, itemId = 7379, count = 1, msg = "Here is your inferno staff." },
	[44008] = { cost = 20, itemId = 7413, count = 1, msg = "Here is your inferno axe." },
	[44009] = { cost = 20, itemId = 7402, count = 1, msg = "Here is your inferno sword." },
	[44010] = { cost = 20, itemId = 7381, count = 1, msg = "Here is your inferno mace." },
	[44011] = { cost = 20, itemId = 7365, count = 1, msg = "Here is your inferno arrow." },
	[44012] = { cost = 25, itemId = 7437, count = 1, msg = "Here is your inferno hammer." },
	[44013] = { cost = 30, itemId = 6499, count = 1, msg = "Here is your essence of inferno." },

	-- Misc Donation Levers (44020-44035)
	[44020] = { cost = 5,  bag = 2854, bagItem = 3082, bagCount = 20, msg = "Here are your archmage amulets." },
	[44021] = { cost = 1,  bag = 2854, bagItem = 817, bagCount = 20, msg = "Here are your inferno amulets." },
	[44022] = { cost = 20, itemId = 3019, count = 1,  msg = "Here is your zomg amulet." },
	[44023] = { cost = 20, itemId = 11468, count = 1,  msg = "Here is your mootoo's amulet." }, -- remaps to 12424
	[44024] = { cost = 20, itemId = 3016, count = 1,  msg = "Here is your tina's amulet." },
	[44025] = { cost = 5,  itemId = 5892, count = 1,  msg = "Here is your teleport rune." },
	[44027] = { cost = 15, itemId = 7289, count = 1,  msg = "Here is your teleport rune." },
	[44028] = { cost = 30, itemId = 3232, count = 1,  msg = "Here is your promotion." },
	[44029] = { cost = 25, itemId = 2851, count = 1,  msg = "Here is your tome." },
	[44030] = { cost = 15, itemId = 3237, count = 1,  msg = "Here is your sword hilt." },
	[44031] = { cost = 2,  itemId = 3030, count = 30, msg = "Here are your blood gems." },
	[44032] = { cost = 7,  itemId = 6103, count = 1,  msg = "Here is your lycanthrope's book." },
	[44033] = { cost = 25, itemId = 5668, count = 1,  msg = "Here is your special doll." },
	[44034] = { cost = 15, itemId = 2885, count = 1,  msg = "Here is your shank." },
	[44035] = { cost = 15, itemId = 836, count = 20, msg = "Here are your nuts." },

	-- Donator Set 1 (44040-44049)
	[44040] = { cost = 10, itemId = 2554, count = 1, msg = "Here is your donator bag." },
	[44041] = { cost = 15, itemId = 2562, count = 1, msg = "Here is your donator helmet." },
	[44042] = { cost = 10, itemId = 2551, count = 1, msg = "Here is your donator armor." },
	[44043] = { cost = 10, itemId = 2552, count = 1, msg = "Here is your donator legs." },
	[44044] = { cost = 10, itemId = 2555, count = 1, msg = "Here is your donator boots." },
	[44045] = { cost = 10, itemId = 3436, count = 1, msg = "Here is your donator shield." },
	[44046] = { cost = 10, itemId = 2553, count = 1, msg = "Here is your donator ring." },
	[44047] = { cost = 15, itemId = 3072, count = 1, msg = "Here is your donator wand." },
	[44048] = { cost = 15, itemId = 7390, count = 1, msg = "Here is your donator weapon." },
	[44049] = { cost = 15, itemId = 3610, count = 1, msg = "Here is your donator weapon." },

	-- Donator Set 2 (44050-44059; 8253-8257 remapped automatically)
	[44050] = { cost = 10, itemId = 9601, count = 1, msg = "Here is your donator bag." },
	[44051] = { cost = 15, itemId = 2563, count = 1, msg = "Here is your donator helmet." },
	[44052] = { cost = 10, itemId = 8037, count = 1, msg = "Here is your donator armor." },
	[44053] = { cost = 10, itemId = 9383, count = 1, msg = "Here is your donator legs." },
	[44054] = { cost = 10, itemId = 2570, count = 1, msg = "Here is your donator boots." },
	[44055] = { cost = 10, itemId = 11688, count = 1, msg = "Here is your donator shield." },
	[44056] = { cost = 10, itemId = 2567, count = 1, msg = "Here is your donator ring." },
	[44057] = { cost = 15, itemId = 3068, count = 1, msg = "Here is your donator wand." },
	[44058] = { cost = 15, itemId = 7435, count = 1, msg = "Here is your donator weapon." },
	[44059] = { cost = 15, itemId = 2549, count = 1, msg = "Here is your donator weapon." },

	-- Donator Set 3 (44060-44069)
	[44060] = { cost = 10, itemId = 2860, count = 1, msg = "Here is your donator bag." },
	[44061] = { cost = 15, itemId = 2564, count = 1, msg = "Here is your donator helmet." },
	[44062] = { cost = 10, itemId = 3394, count = 1, msg = "Here is your donator armor." },
	[44063] = { cost = 10, itemId = 3437, count = 1, msg = "Here is your donator legs." },
	[44064] = { cost = 10, itemId = 3611, count = 1, msg = "Here is your donator boots." },
	[44065] = { cost = 10, itemId = 3612, count = 1, msg = "Here is your donator shield." },
	[44066] = { cost = 10, itemId = 2569, count = 1, msg = "Here is your donator ring." },
	[44067] = { cost = 15, itemId = 3046, count = 1, msg = "Here is your donator wand." },
	[44068] = { cost = 15, itemId = 7414, count = 1, msg = "Here is your donator weapon." },
	[44069] = { cost = 15, itemId = 2774, count = 1, msg = "Here is your donator weapon." },

	-- Rune Levers (44070-44076, 44707)
	[44070] = { cost = 10, itemId = 3182, count = 1, msg = "Here is your kcod." },
	[44071] = { cost = 10, itemId = 3190, count = 1, msg = "Here is your aod." },
	[44072] = { cost = 10, itemId = 3150, count = 1, msg = "Here is your cod." },
	[44073] = { cost = 5,  itemId = 3174, count = 1, msg = "Here is your rune." },
	[44074] = { cost = 5,  itemId = 3198, count = 1, msg = "Here is your rune." },
	[44075] = { cost = 5,  itemId = 3158, count = 1, msg = "Here is your rune." },
	[44076] = { cost = 5,  itemId = 3161, count = 1, msg = "Here is your rune." },
	[44707] = { cost = 20, itemId = 3171, count = 1, msg = "Here is your mr." },
}

local donationShop = Action()

function donationShop.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local offer = shopOffers[item:getActionId()]
	if not offer then
		return false
	end

	if not player:removeItem(DONATION_TOKEN_ID, offer.cost) then
		player:sendCancelMessage("Sorry, you do not have the required item.")
		return true
	end

	if offer.bag then
		local bp = player:addItem(offer.bag, 1)
		if bp then
			local innerId = offer.bagItem
			for _ = 1, offer.bagCount do
				bp:addItem(innerId, 1)
			end
		end
	else
		player:addItem(offer.itemId, offer.count)
	end

	local ppos = player:getPosition()
	for _, eff in ipairs({ 13, 12, 7, 8, 11, 16 }) do
		ppos:sendMagicEffect(eff)
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, offer.msg)
	return true
end

for aid in pairs(shopOffers) do
	donationShop:aid(aid)
end
donationShop:register()
