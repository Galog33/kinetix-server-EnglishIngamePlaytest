-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tibia Tales, The Exterminator: Padreia's flask against the slimes in the
-- water below Carlin. The same flask gathers what A Foolish Quest asks for.
local quests = include("tools/quests")

local EXTERMINATOR = "U8_1.TibiaTales.TheExterminator"
local FLASK, EMPTY_VIAL = 135, 2874

quests.use_on(FLASK, {
	action_id = 4207, -- the water
	run = function(use)
		if use.player:quest(EXTERMINATOR) ~= 1 then
			return false
		end
		use.player:set_quest(EXTERMINATOR, 2)
		use.item:become(EMPTY_VIAL)
		world.effect(use.at, "green rings")
	end,
})

for from, gathers in pairs({
	[2127] = { 107, "This mission stinks ... and now you do as well!" },
	[6065] = { 9149, "You carefully gather the quara ink" },
	[18230] = { 125, "You carefully gather the stalker blood." },
}) do
	quests.use_on(FLASK, {
		type = from,
		run = function(use)
			use.item:become(gathers[1])
			use.player:say(gathers[2])
			world.effect(use.player:position(), "poison hit")
		end,
	})
end
