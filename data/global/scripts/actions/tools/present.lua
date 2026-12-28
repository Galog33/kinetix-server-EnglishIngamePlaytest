local present = Action()

function present.onUse(cid, item, fromPosition, itemEx, toPosition)
	if item.itemid == 12171 then
		if itemEx.itemid == 12172 then
			if cid:getStorageValue(Storage.Quest.U8_7.RottinWoodAndTheMarriedMen.Mission03) == 1 then
				item:remove(1)
				itemEx:remove(1)
				cid:addItem(12173, 1)
			end
		end
	end
	return true
end

present:id(12171)
present:register()
