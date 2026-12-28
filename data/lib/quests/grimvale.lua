-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Grimvale: when the moon is full.
local grimvale = {}

-- From the 12th to the 14th of every month, as in the calendar of events.
grimvale.FIRST_DAY, grimvale.LAST_DAY = 12, 14

function grimvale.is_full_moon()
	local day = date("*t").day
	return day >= grimvale.FIRST_DAY and day <= grimvale.LAST_DAY
end

return grimvale
