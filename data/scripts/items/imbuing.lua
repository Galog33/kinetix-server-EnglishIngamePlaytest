-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Shrines where items are imbued, scrolls that do it anywhere and the etcher
-- that takes it all out again.
local SHRINES = { 24964, 25060, 25061, 25174, 25175, 25182, 25183 }
local KNOWLEDGE = "U11_02.ForgottenKnowledge.Tomes"

on.use({
	type = SHRINES,
	run = function(use)
		if setting("toggleImbuementShrineStorage") and use.player:quest(KNOWLEDGE) ~= 1 then
			return use.player:message(
				"You did not collect enough knowledge from the ancient Shapers. Visit the Shaper temple in Thais for help."
			)
		end
		use.player:open("imbuing")
	end,
})

local scrolls = {}
-- Powerful, intricate and basic ones.
for _, row in ipairs({ { 51444, 51467 }, { 51724, 51747 }, { 53751, 53774 } }) do
	for type = row[1], row[2] do
		scrolls[#scrolls + 1] = type
	end
end

on.use({
	type = scrolls,
	run = function(use)
		if not use.target or not use.target:is_item() then
			return false
		end
		local done, reason = use.player:imbue(use.target, use.item)
		if not done then
			use.player:refuse(reason)
		end
	end,
})

on.use({
	type = 51443, -- etcher
	run = function(use)
		local player, item = use.player, use.target
		if not item or not item:is_item() then
			return false
		elseif not player:clear_imbuements(item) then
			return player:refuse("This item has no imbuements to clear.")
		end
		use.item:remove(1)
		world.effect(player:position(), "green magic")
		player:message("You have cleared all imbuements from the item.")
	end,
})
