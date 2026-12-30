-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Chip, who cuts down the royal trees north of Carlin, and who tells the Queen.
-- The words are those on TibiaWiki.
local mini_changes = include("mini_changes")

local woods = {}
local met, reported = {}, false -- until the server starts again

function woods.meet(player)
	met[player:own():number()] = true
end

function woods.is_reported()
	return reported
end

function woods.has_met(player)
	return woods.is_there() and met[player:own():number()] == true
end

function woods.is_there()
	return mini_changes.now("lumberjack") ~= nil
end

function woods.report(player)
	if woods.is_there() then
		reported = true
		mini_changes.close("lumberjack")
		player:own():achieve("Whistle-Blower")
	end
end

return woods
