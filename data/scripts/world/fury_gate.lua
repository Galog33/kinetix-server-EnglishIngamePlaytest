-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A fury gate opens near one of ten cities, on about one day of three.
local mini_changes = include("mini_changes")
local at = world.position

local rules = mini_changes.rules("fury_gate")
local MAPS = "world/world_changes/fury_gates/"
local WAY_IN, WAY_OUT = 9710, 9715 -- action ids
local INSIDE = at(33290, 31786, 13)

local BOARD = "A fiery fury gate has opened near one of the major cities somewhere in Tibia."
local CRY = "Hear ye! Hear ye! A fiery gate has opened, threatening a city! Guard the people frightened, their death would be a pity!"
local gates = {
	{ name = "Ab'Dendriel", map = "abdendriel", outside = at(32680, 31720, 7) },
	{ name = "Ankrahmun", map = "ankrahmun", outside = at(33269, 32841, 7) },
	{ name = "Carlin", map = "carlin", outside = at(32263, 31848, 7) },
	{ name = "Darashia", map = "darashia", outside = at(33304, 32371, 7) },
	{ name = "Edron", map = "edron", outside = at(33221, 31923, 7) },
	{ name = "Kazordoon", map = "kazordoon", outside = at(32575, 31981, 7) },
	{ name = "Liberty Bay", map = "libertybay", outside = at(32348, 32693, 7) },
	{ name = "Port Hope", map = "porthope", outside = at(32530, 32712, 7) },
	{ name = "Thais", map = "thais", outside = at(32265, 32164, 7) },
	{ name = "Venore", map = "venore", outside = at(32834, 32082, 7) },
}
for _, gate in ipairs(gates) do
	gate.board, gate.cry = BOARD, CRY
end

mini_changes.add("fury_gate", {
	choices = gates,
	opens = function(gate) world.lay_map(MAPS .. gate.map .. ".otbm") end,
})

local function go(player, to)
	world.effect(player:position(), "teleport")
	player:teleport(to)
	world.effect(to, "teleport")
end

local function is_promoted(player)
	return world.vocation(player:vocation()).base ~= player:vocation()
end

local function may_pass(player)
	return (not rules.premium or player:is_premium())
		and (not rules.promoted or is_promoted(player))
		and player:level() >= rules.level
end

on.step_in({
	action_id = WAY_IN,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif may_pass(player) then
			return go(player, INSIDE)
		end
		player:teleport(step.from)
		world.effect(step.from, "teleport")
		player:say(("Only %splayers of level %d or higher are able to enter this portal."):format(
			(rules.premium and "Premium " or "") .. (rules.promoted and "promoted " or ""), rules.level
		), step.from, player)
	end,
})

on.step_in({
	action_id = WAY_OUT,
	run = function(step)
		if step.creature:is_player() then
			-- Whoever stayed inside until a day without a gate goes home.
			local gate = mini_changes.now("fury_gate")
			go(step.creature, gate and gate.outside or step.creature:temple())
		end
	end,
})
