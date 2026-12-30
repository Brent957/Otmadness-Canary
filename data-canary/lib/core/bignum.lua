-- OtMadness BigNum Formatting, Parsing & DBZ Stacked Bar Math (Shared Library)
-- Uses LuaJIT IEEE-754 double (exact integers up to 9e15, idle suffixes K/M/B/T/aa..dj up to 1e306)

OtMadness = OtMadness or {}
OtMadness.BigNum = {}

local BigNum = OtMadness.BigNum

local BASE_SUFFIXES = { "", "K", "M", "B", "T" }

-- Dragon Ball Z style HP bar stack (Bar 1 = final Red bar before death, stacking upward)
BigNum.HP_BAR_COLORS = {
	"#e03131", -- 1: Red (final bar -> death)
	"#f76707", -- 2: Orange
	"#fcc419", -- 3: Yellow
	"#37b24d", -- 4: Green
	"#15aabf", -- 5: Cyan
	"#1c7ed6", -- 6: Blue
	"#ae3ec9", -- 7: Purple
	"#f06595", -- 8: Pink
	"#ffd43b", -- 9: Gold
	"#f1f3f5", -- 10: White
}

-- Stacked Mana bar palette (Bar 1 = deep blue, stacking upward)
BigNum.MANA_BAR_COLORS = {
	"#1971c2", -- 1: Deep Blue
	"#1098ad", -- 2: Cyan
	"#0ca678", -- 3: Teal
	"#7048e8", -- 4: Indigo
	"#ae3ec9", -- 5: Purple
	"#d6336c", -- 6: Magenta
	"#f59f00", -- 7: Gold
	"#f1f3f5", -- 8: White
}

function BigNum.tierToSuffix(tier)
	if tier <= 0 then
		return ""
	end
	if tier <= 4 then
		return BASE_SUFFIXES[tier + 1]
	end
	-- Tier 5 = "aa", 6 = "ab", ..., 30 = "az", 31 = "ba", ...
	local idx = tier - 5
	local first = math.floor(idx / 26)
	local second = idx % 26
	if first >= 26 then
		return string.format("e%d", tier * 3)
	end
	return string.char(97 + first) .. string.char(97 + second)
end

function BigNum.suffixToTier(suffix)
	if not suffix or suffix == "" then
		return 0
	end
	local s = suffix:gsub("%s+", "")
	local up = s:upper()
	if up == "K" then return 1
	elseif up == "M" then return 2
	elseif up == "B" then return 3
	elseif up == "T" then return 4
	end
	local lo = s:lower()
	if lo == "a" then
		return 5
	end
	if #lo == 2 then
		local c1 = string.byte(lo, 1) - 97
		local c2 = string.byte(lo, 2) - 97
		if c1 >= 0 and c1 < 26 and c2 >= 0 and c2 < 26 then
			return 5 + (c1 * 26) + c2
		end
	end
	return nil
end

function BigNum.format(value, decimals)
	if type(value) ~= "number" or value ~= value then
		return "0"
	end
	if value == math.huge then
		return "INF"
	elseif value == -math.huge then
		return "-INF"
	end

	local sign = value < 0 and "-" or ""
	local absVal = math.abs(value)
	if absVal < 1000 then
		return sign .. tostring(math.floor(absVal + 0.5))
	end

	local tier = math.floor(math.log10(absVal) / 3)
	local scaled = absVal / (10 ^ (tier * 3))
	if scaled >= 999.995 then
		tier = tier + 1
		scaled = absVal / (10 ^ (tier * 3))
	end

	local suffix = BigNum.tierToSuffix(tier)
	local d = decimals
	if not d then
		if scaled >= 100 then
			d = 1
		elseif scaled >= 10 then
			d = 2
		else
			d = 2
		end
	end

	local formatted = string.format("%." .. d .. "f", scaled)
	-- Trim redundant trailing zeros after decimal point for cleaner HUD text
	formatted = formatted:gsub("(%..-)0+$", "%1"):gsub("%.$", "")
	return sign .. formatted .. suffix
end

function BigNum.parse(input)
	if type(input) == "number" then
		return input
	end
	if type(input) ~= "string" then
		return nil
	end
	local cleaned = input:gsub(",", ""):gsub("^%s+", ""):gsub("%s+$", "")
	if cleaned == "" then
		return nil
	end
	local numPart, suffixPart = cleaned:match("^([+-]?%d*%.?%d+)([a-zA-Z]*)$")
	if not numPart then
		return tonumber(cleaned)
	end
	local base = tonumber(numPart)
	if not base then
		return nil
	end
	if not suffixPart or suffixPart == "" then
		return base
	end
	local tier = BigNum.suffixToTier(suffixPart)
	if not tier then
		return nil
	end
	return base * (10 ^ (tier * 3))
end

function BigNum.getBarColor(barIndex, palette)
	local colors = palette or BigNum.HP_BAR_COLORS
	if not barIndex or barIndex <= 0 then
		return colors[1]
	end
	local idx = ((barIndex - 1) % #colors) + 1
	return colors[idx]
end

function BigNum.computeBarState(current, maxVal, barSize, palette)
	current = math.max(0, tonumber(current) or 0)
	maxVal = math.max(1, tonumber(maxVal) or 1)
	barSize = math.max(1, tonumber(barSize) or 100000000)

	local totalBars = math.max(1, math.ceil(maxVal / barSize))
	if maxVal <= barSize then
		local pct = math.max(0, math.min(100, (current / maxVal) * 100))
		return {
			bars = current > 0 and 1 or 0,
			totalBars = 1,
			pct = pct,
			color = BigNum.getBarColor(1, palette),
			nextColor = "",
		}
	end

	if current <= 0 then
		return {
			bars = 0,
			totalBars = totalBars,
			pct = 0,
			color = BigNum.getBarColor(1, palette),
			nextColor = "",
		}
	end

	local currentBar = math.ceil(current / barSize)
	local rem = current - ((currentBar - 1) * barSize)
	if rem <= 0 then
		rem = barSize
	end
	local pct = math.max(1, math.min(100, (rem / barSize) * 100))
	local nextColor = currentBar > 1 and BigNum.getBarColor(currentBar - 1, palette) or ""
	return {
		bars = currentBar,
		totalBars = totalBars,
		pct = pct,
		color = BigNum.getBarColor(currentBar, palette),
		nextColor = nextColor,
	}
end
