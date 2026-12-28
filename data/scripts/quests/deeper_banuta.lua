-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The secret tunnel under Banuta: an old crest thrown into the well opens it,
-- once for each player.
local quests, passages = include("tools/quests"), include("quests/passages")
local at = world.position

local SHORTCUT = "BanutaSecretTunnel.DeeperBanutaShortcut"
local CREST = 9606

local function knows_it(player)
	return player:quest(SHORTCUT) == 1
end

quests.use_on(CREST, {
	position = world.between(at(32887, 32633, 11), at(32888, 32634, 11)),
	run = function(use)
		if knows_it(use.player) then
			use.player:message("You have already discovered this secret.")
			return
		end
		use.item:remove(1)
		use.player:set_quest(SHORTCUT, 1)
		use.player:message("You discovered a secret tunnel.")
		world.effect(use.at, "water splash")
	end,
})

for mark, to in pairs({
	[50084] = at(32857, 32667, 9), [50085] = at(32892, 32632, 11), [50086] = at(32886, 32632, 11),
}) do
	passages.open({ action_id = mark, to = to, may = knows_it })
end
