-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Plants in flower pots. A pot has to be watered whenever its earth is dry: it
-- grows from a planted pot to a sprout, a young and a grown plant. The items
-- themselves tell how long the earth stays moist.
local tools, pots = include("tools/common"), include("items/flower_pots")

return function(use)
	local pot, player = tools.item_of(use), use.player
	local type = pot and pot:type()
	if pots.moist[type] then
		player:refuse("Your plant doesn't need water.")
		return true
	end
	local into, how = pots.watered(type)
	if not into or not pot:become(into) then
		return false
	end
	world.effect(player:position(), "water splash")
	if how == "recovers" then
		player:message("You finally remembered to water your plant and it recovered.")
	elseif how == "grows" then
		player:message("Your plant has grown to the next stage!")
	else
		player:message("You watered your plant.")
	end
	if pots.is_grown[into] and how == "grows" then
		player:count_toward("Green Thumb", 100)
	end
	return true
end
