-- OtMadness 8-Tier Mana Runes (RevScriptSys)
-- Ported from Aries 0.4 data/spells/scripts/manarune*.lua

local MANARUNES = {
	{ id = 3156, name = "depleted manarune", charges = 1, level = 0, mana = 1500 },
	{ id = 3162, name = "manarune", charges = 2, level = 0, mana = 5500 },
	{ id = 3163, name = "rich manarune", charges = 3, level = 0, mana = 75000 },
	{ id = 3168, name = "huge ass manarune", charges = 4, level = 0, mana = 250000 },
	{ id = 3169, name = "massive ass manarune", charges = 5, level = 0, mana = 700000 },
	{ id = 3170, name = "big muthafukin manarune", charges = 6, level = 0, mana = 1500000 },
	{ id = 3171, name = "big bad muthafukin huge ass manarune", charges = 7, level = 0, mana = 3000000 },
	{ id = 3167, name = "big ass muthafawking huge ass gigantic enormous mana muthafuckin rune period", charges = 8, level = 777777, mana = 5000000 },
}

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
combat:setParameter(COMBAT_PARAM_TARGETCASTERORTOPMOST, true)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

for idx, def in ipairs(MANARUNES) do
	local rune = Spell("rune")
	local manaGain = def.mana

	function rune.onCastSpell(creature, variant, isHotkey)
		local target = Creature(variant:getNumber()) or creature
		local recipient = (target and target:isPlayer()) and target or (creature:isPlayer() and creature or nil)
		if recipient then
			local sb = OtMadness and OtMadness.StackedBars
			if sb and sb.processManaDelta then
				local engineDelta, handled = sb.processManaDelta(recipient, manaGain, COMBAT_HEALING)
				if not handled and engineDelta ~= 0 then
					recipient:addMana(engineDelta)
				end
			else
				recipient:addMana(manaGain)
			end
		end
		return combat:execute(creature, variant)
	end

	rune:id(200 + idx)
	rune:name(def.name)
	rune:group("healing")
	rune:runeId(def.id)
	rune:level(def.level)
	rune:magicLevel(1)
	rune:charges(0) -- infinite use: keeps hasCharges = false so manarunes never disappear on use
	rune:allowFarUse(true)
	rune:needTarget(true)
	rune:isAggressive(false)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	rune:register()
end
