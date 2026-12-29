-- OtMadness Sell Key (itemid 2091)
-- Ported from Aries 0.4 sell.lua: use Golden Key on OtMadness set items to exchange for Madness Coins (6527)

local MADNESS_COIN_ID = 6526

local sellPrices = {
	-- Tier 1 (5 madness coins)
	[3385] = 5, [3381] = 5, [3382] = 5, [3550] = 5, [7429] = 5,
	[3419] = 5, [3091] = 5, [3280] = 5, [7431] = 5, [7456] = 5,
	-- Tier 2 (10 madness coins)
	[3065] = 10, [7388] = 10, [7422] = 10, [7405] = 10, [3400] = 10,
	[3386] = 10, [3363] = 10, [3556] = 10, [3422] = 10, [3052] = 10,
	-- Tier 3 (20 madness coins)
	[3325] = 20, [7391] = 20, [3331] = 20, [7410] = 20, [3365] = 20,
	[3360] = 20, [3364] = 20, [3555] = 20, [3423] = 20, [3006] = 20,
	-- Tier 4 (30 madness coins)
	[7392] = 30, [7449] = 30, [7411] = 30, [7387] = 30, [3391] = 30,
	[3397] = 30, [3398] = 30, [3079] = 30, [3439] = 30, [3007] = 30,
	-- Tier 5 (40 madness coins)
	[7416] = 40, [7419] = 40, [3309] = 40, [7430] = 40, [3387] = 40,
	[3388] = 40, [3389] = 40, [5461] = 40, [6390] = 40, [6299] = 40,
	-- Tier 6 (50 madness coins)
	[3333] = 50, [7420] = 50, [7451] = 50, [7454] = 50, [828] = 50,
	[825] = 50, [822] = 50, [820] = 50, [3413] = 50, [3051] = 50,
	-- Tier 7 (60 madness coins)
	[830] = 60, [3343] = 60, [811] = 60, [3414] = 60, [3092] = 60,
	[812] = 60, [813] = 60, [3303] = 60, [6527] = 60, [3312] = 60,
	-- Tier 8 (100 madness coins)
	[829] = 100, [3067] = 100, [824] = 100, [3442] = 100, [3049] = 100,
	[823] = 100, [819] = 100, [7455] = 100, [7407] = 100, [7450] = 100,
	-- Tier 9 (200 madness coins)
	[3390] = 200, [7379] = 200, [826] = 200, [3433] = 200, [3098] = 200,
	[821] = 200, [818] = 200, [7413] = 200, [7402] = 200, [7381] = 200,
}

local sellKey = Action()

function sellKey.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not target or not target:isItem() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You cant sell this item!")
		return true
	end

	local price = sellPrices[target:getId()]
	if not price then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You cant sell this item!")
		return true
	end

	target:remove(1)
	local remaining = price
	while remaining > 0 do
		local stack = math.min(remaining, 100)
		player:addItem(MADNESS_COIN_ID, stack)
		remaining = remaining - stack
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Sold for " .. price .. " madness coins.")
	return true
end

sellKey:id(2972)
sellKey:register()
