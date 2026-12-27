-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tells everyone when there were never so many players here.
-- ASSUMED(15.40): the words are those of Canary.
local RECORD = "online-record"

on.login(function()
	local players = world.players()
	if #players > (world.data(RECORD) or 0) then
		world.set_data(RECORD, #players)
		-- Someone alone has nobody to tell it to.
		for _, player in ipairs(#players > 1 and players or {}) do
			player:message(("New record: %d players are logged in."):format(#players), "login")
		end
	end
end)
