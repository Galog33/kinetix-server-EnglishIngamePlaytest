local toolGear = Action()

-- Only what quests want: data/scripts/tools/agent.lua does the rest.
function toolGear.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	return onUseRope(player, item, fromPosition, target, toPosition, isHotkey)
		or onUseShovel(player, item, fromPosition, target, toPosition, isHotkey)
		or onUsePick(player, item, fromPosition, target, toPosition, isHotkey)
		or onUseCrowbar(player, item, fromPosition, target, toPosition, isHotkey)
		or (item.itemid == 9594 and onUseSpoon(player, item, fromPosition, target, toPosition, isHotkey))
		or (item.itemid == 9596 and onUseScythe(player, item, fromPosition, target, toPosition, isHotkey))
		or onUseKitchenKnife(player, item, fromPosition, target, toPosition, isHotkey)
end

toolGear:id(9594, 9596, 9598)
toolGear:register()
