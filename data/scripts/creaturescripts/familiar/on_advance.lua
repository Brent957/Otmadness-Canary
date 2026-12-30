local familiarOnAdvance = CreatureEvent("FamiliarAdvance")

function familiarOnAdvance.onAdvance(player, skill, oldLevel, newLevel)
	local playerVoc = player:getVocation()
	if not playerVoc or playerVoc:getId() > 10 then
		return true
	end
	local vocation = FAMILIAR_ID[playerVoc:getBaseId()]
	if newLevel < 200 and not player:isPremium() then
		return true
	end

	if vocation then
		if player:getFamiliarLooktype() == 0 then
			player:setFamiliarLooktype(vocation.id)
		end
		if not player:hasFamiliar(vocation.id) then
			player:addFamiliar(vocation.id)
		end
	end
	return true
end

familiarOnAdvance:register()
