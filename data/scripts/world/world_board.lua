-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The board of the adventurers' guild and the town criers tell of the mini
-- world changes of today.
local mini_changes = include("mini_changes")

local BOARD = 19236

on.use({
	type = BOARD,
	run = function(use)
		local changes = mini_changes.all()
		for _, change in ipairs(changes) do
			use.player:message(change.board)
		end
		if #changes == 0 then
			use.player:message("There are no world changes today.")
		end
	end,
})

-- ASSUMED(15.40): how often they cry it, between what else they say.
local CRY_EVERY = 90

on.every(CRY_EVERY, function()
	local changes = mini_changes.all()
	if #changes == 0 then
		return
	end
	for _, crier in ipairs(world.creatures_named("Towncryer")) do
		crier:say(changes[math.random(#changes)].cry)
	end
end)
