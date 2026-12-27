-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Texts that more than one script writes.
local words = {}

-- "1 minute", "3 hours".
function words.amount(count, name)
	return ("%d %s%s"):format(count, name, count == 1 and "" or "s")
end

-- "2 hours and 5 minutes". Less than a minute goes in seconds.
function words.time(seconds)
	if seconds < 60 then
		return words.amount(math.max(1, math.ceil(seconds)), "second")
	end
	local minutes = math.ceil(seconds / 60)
	local hours, rest = math.floor(minutes / 60), minutes % 60
	if hours == 0 then
		return words.amount(rest, "minute")
	end
	return words.amount(hours, "hour") .. (rest > 0 and " and " .. words.amount(rest, "minute") or "")
end

return words
