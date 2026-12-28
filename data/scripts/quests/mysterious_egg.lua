-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Metal eggs that nobody knows how to open.
on.use({
	type = { 19065, 22739 },
	run = function(use)
		use.player:say("This metal egg seems to be locked by a strange mechanism. The time for it to reveal its contents has not yet come.")
	end,
})
