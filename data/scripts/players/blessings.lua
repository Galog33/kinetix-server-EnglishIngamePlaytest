-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Those of low level are blessed each time they enter, up to the level in
-- settings.toml. There is no Twist of Fate in the retro worlds (tibia.com).
local TWIST_OF_FATE = 1
local retro = { ["retro-open-pvp"] = true, ["retro-hardcore-pvp"] = true }

on.login(function(player)
	local level = setting("adventurersBlessingLevel")
	if player:level() > level then
		return
	end
	player:bless_all({ [TWIST_OF_FATE] = retro[world.realm()] })
	player:message(("You have adventurer's blessings for being level lower than %d!"):format(level))
	world.effect(player:position(), "holy")
end)
