-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Short helpers with text, time and numbers.

-- One more flag in a number, each flag being a power of two.
function testFlag(flags, flag)
	return bit.band(flags, flag) ~= 0
end

function setFlag(flags, flag)
	return bit.bor(flags, flag)
end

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

-- The name of a boss as zones and records have it.
function toKey(text)
	return (text:lower():gsub(" ", "-"):gsub("%s+", ""))
end

function Player:getPossessivePronoun()
	local pronoun = self:getPronoun()
	if pronoun == PLAYERPRONOUN_NAME then
		return self:getName() .. "'s"
	end
	local own = { [PLAYERPRONOUN_THEY] = "their", [PLAYERPRONOUN_SHE] = "her", [PLAYERPRONOUN_HE] = "his", [PLAYERPRONOUN_ZE] = "zir" }
	return own[pronoun] or "their"
end

-- Where something is, when it is not on the ground.
CONTAINER_POSITION = 0xFFFF

SCARLETT_MAY_TRANSFORM, SCARLETT_MAY_DIE = 0, 0
