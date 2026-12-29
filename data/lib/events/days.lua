-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Days as the game counts them: from one server save to the next.
local days = {}

local DAY = 24 * 60 * 60
days.LONG = DAY

-- When the server save before a moment was, in Unix time.
function days.save_before(now)
	local hour, minute = setting("globalServerSaveTime"):match("^(%d+):(%d+)")
	local clock = date("*t", now)
	local passed = (clock.hour * 60 + clock.min - tonumber(hour) * 60 - tonumber(minute)) % (24 * 60)
	return now - passed * 60 - clock.sec
end

-- The date of that server save, as `date("*t")` tells it.
function days.of(now)
	return date("*t", days.save_before(now))
end

return days
