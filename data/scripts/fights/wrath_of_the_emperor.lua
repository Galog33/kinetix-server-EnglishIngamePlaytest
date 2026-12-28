-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Who one fights in Wrath of the Emperor: the Keeper of the gardens, the four
-- parts of the emperor's will and what became of Zalamon.
local fights, places = include("fights"), include("quests/places")
local emperor = include("quests/emperor")
local at = world.position

-------------------------------------------------------------------- the keeper

-- He comes once enough poison was given to his plants.
local KEEPER, LAIR, PLANT = "The Keeper", at(33171, 31058, 11), 8026
local DOSES = 6
local doses = 0

-- The bright fields of his lair take a fifth of his health, once. Another
-- time will come for each of them.
local BRIGHT, PALE, BURN = 11378, 11379, 8000
local FADES_FOR = { 10, 30 }

local function burns(step)
	if places.change(BRIGHT, PALE, step.to) then
		step.creature:wound({ from = BURN, to = BURN, effect = "big plants" })
		after(math.random(FADES_FOR[1], FADES_FOR[2]) * 1000, places.change, PALE, BRIGHT, step.to)
	end
end

on.use({
	type = emperor.PLANT_POISON,
	run = function(use)
		local target = use.target and use.target:is_item() and use.target
		if not target or target:action_id() ~= PLANT then
			return false
		elseif world.creatures_named(KEEPER)[1] then
			return use.player:message("The keeper is already here.")
		end
		doses = doses + 1
		if doses < DOSES then
			return use.player:say(
				"The plant twines and twiggles even more than before, it almost looks as it would scream great pain."
			)
		elseif not use.item:remove(1) then
			return
		end
		doses = 0
		world.effect(use.at, "yellow rings")
		local keeper = world.monster(KEEPER, LAIR)
		if keeper then
			keeper:when("steps", burns)
			world.effect(keeper:position(), "teleport")
		end
	end,
})

------------------------------------------------------- the will of the emperor

-- Each crystal has a room of its own. One breaks it with the replica of the
-- sceptre and then uses the replica again on what is left of who comes out.
local CRYSTAL, BROKEN, REMAINS = 11427, 10797, 11361
local BELOW = at(33072, 31151, 15)
local ALL_DONE = 5

local rooms = {
	{
		boss = "Fury of the Emperor", crystal = at(33048, 31085, 15), portal = 3189, inside = at(33041, 31086, 15),
		area = { 33033, 31078, 33070, 31096, 15 },
	},
	{
		boss = "Wrath of the Emperor", crystal = at(33094, 31087, 15), portal = 3190, inside = at(33091, 31083, 15),
		area = { 33079, 31078, 33112, 31099, 15 },
	},
	{
		boss = "Scorn of the Emperor", crystal = at(33095, 31110, 15), portal = 3191, inside = at(33094, 31118, 15),
		area = { 33079, 31102, 33112, 31127, 15 },
	},
	{
		boss = "Spite of the Emperor", crystal = at(33048, 31111, 15), portal = 3192, inside = at(33038, 31119, 15),
		area = { 33033, 31102, 33070, 31127, 15 },
	},
}

for number, room in ipairs(rooms) do
	room.region = world.region({ areas = { room.area } })
	room.fight = fights.new({
		region = room.region,
		warning = 0,
		stages = {
			{
				clears = true,
				monsters = {
					{
						room.boss,
						at = { room.crystal:offset(4, 0) },
						when = {
							death = function()
								-- Only once he is gone, for the end takes every monster away.
								after(0, function() room.fight:stop(true) end)
							end,
						},
					},
				},
				waits = true,
			},
		},
		ended = function() places.change(BROKEN, CRYSTAL, room.crystal) end,
	})

	-- Clockwise, from the north-west. Who has seen the end of the emperor may
	-- come back to any of them, but nobody comes to a fight that has begun.
	on.step_in({
		unique_id = room.portal,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			end
			local status, to = emperor.get(player, "BossStatus"), step.from
			if status == ALL_DONE and emperor.get(player, "TeleportAccess.Wote10") == 0 then
				to = BELOW
			elseif room.fight:is_on() then
				player:message("Someone is already fighting the emperor behind this portal.")
			elseif status == number or emperor.get(player, "TeleportAccess.Wote10") > 0 then
				to = room.inside
			else
				player:message("The crystals have to be realigned clockwise, beginning in the north-west.")
			end
			player:teleport(to)
			world.effect(to, "teleport")
		end,
	})
end

local function banishes(player)
	for number, room in ipairs(rooms) do
		if room.region:contains(player:position()) and emperor.get(player, "BossStatus") == number then
			emperor.set(player, { BossStatus = number + 1, Mission10 = number + 2 })
			player:say("The sceptre is almost torn from your hand as you banish the presence of the emperor.")
		end
	end
end

------------------------------------------------------------------ the snake god

local ARENA = world.region({ areas = { { 33352, 31399, 33367, 31415, 10 } } })
local CHAMBER = world.region({ areas = { { 33357, 31404, 33362, 31409, 9 } } })
local BEFORE_THE_ARENA, INSIDE, LEVER = at(33360, 31397, 9), at(33359, 31406, 10), 3198
local GODLY_REMAINS = 11429

-- ASSUMED(15.40): how long a group may take.
local IN_ALL = 30 * 60

local forms = {
	{ "Snake God Essence", "IT'S NOT THAT EASY MORTALS! FEEL THE POWER OF THE GOD!" },
	{ "Snake Thing", "NOOO! NOW YOU HERETICS WILL FACE MY GODLY WRATH!" },
	{ "Lizard Abomination", "YOU ... WILL ... PAY WITH ETERNITY ... OF AGONY!" },
	{ "Mutated Zalamon" },
}
local snake

-- Each form dies into the next one.
local function appears(number, place)
	local god = world.monster(forms[number][1], place)
	if not god then
		return snake:stop()
	end
	if number > 1 then
		god:say(forms[number - 1][2])
	end
	god:when("death", function(event)
		local fell_at = event.creature:position()
		after(0, function()
			if not snake:is_on() then
				return
			elseif forms[number + 1] then
				appears(number + 1, fell_at)
			else
				snake:stop(true)
			end
		end)
	end)
end

snake = fights.new({
	region = ARENA,
	warning = 0,
	exit = BEFORE_THE_ARENA,
	stages = {
		{
			clears = true,
			monsters = {
				{
					"Plaguethrower",
					at = { at(33355, 31403, 10), at(33364, 31403, 10), at(33355, 31410, 10), at(33364, 31410, 10) },
				},
			},
			run = function(fight)
				appears(1, at(33365, 31407, 10))
				fight:later(IN_ALL, function() fight:stop() end)
			end,
			waits = true,
		},
	},
	ended = function(fight, won)
		if not won then
			fight:send_out(0)
		end
	end,
})

on.use({
	unique_id = LEVER,
	run = function(use)
		if snake:is_on() then
			return use.player:message("The arena is already in use.")
		elseif #ARENA:players() > 0 then
			return use.player:message("Someone is still in the arena.")
		end
		local lever = use.item
		lever:become(lever:type() == places.LEVER and places.PULLED or places.LEVER)
		for _, player in ipairs(CHAMBER:players()) do
			world.effect(player:position(), "teleport")
			player:teleport(INSIDE)
		end
		world.effect(INSIDE, "teleport")
		snake:start()
	end,
})

----------------------------------------------------------- what the sceptre does

on.use({
	type = emperor.REPLICA,
	run = function(use)
		local player, target = use.player, use.target and use.target:is_item() and use.target
		if not target then
			return false
		elseif target:type() == CRYSTAL then
			for _, room in ipairs(rooms) do
				if use.at == room.crystal and not room.fight:is_on() then
					target:become(BROKEN)
					return room.fight:start()
				end
			end
		elseif target:type() == REMAINS then
			return banishes(player)
		elseif target:type() == GODLY_REMAINS then
			if emperor.at(player) == 31 then
				emperor.set(player, { Questline = 32, Mission11 = 2 })
			end
			player:say("NOOOoooooooo...!", use.at)
			return player:say("This should have dealt the deathblow to the snake things' ambitions.")
		end
		return false
	end,
})
