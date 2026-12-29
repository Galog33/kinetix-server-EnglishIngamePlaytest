-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Short helpers with text, time and numbers.

-- "1 day, 2 hours and 5 minutes", from a number of seconds.
function string.diff(seconds)
	local parts = {}
	for _, unit in ipairs({ { "day", 86400 }, { "hour", 3600 }, { "minute", 60 }, { "second", 1 } }) do
		local count = math.floor(seconds / unit[2])
		seconds = seconds - count * unit[2]
		if count > 0 then
			parts[#parts + 1] = count .. " " .. unit[1] .. (count ~= 1 and "s" or "")
		end
	end
	local last = table.remove(parts)
	return #parts > 0 and table.concat(parts, ", ") .. " and " .. last or last or ""
end

function string.toPosition(text)
	local x, y, z = text:match("(%d+)%D+(%d+)%D+(%d+)")
	return x and Position(tonumber(x), tonumber(y), tonumber(z)) or nil
end

-- Where something is, when it is not on the ground.
CONTAINER_POSITION = 0xFFFF
