-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the four dead bureaucrats of Pumin have in common. The way through
-- their forms is one quest value that goes from 0 to 9.
local FEMALE = 0 -- what `getSex` tells
local FORMS = "U7_9.ThePitsOfInferno.ThronePumin"

local bureaucrats = {}

-- How one of them is, for `npc`.
function bureaucrats.looks()
	return {
		name = "A Dead Bureaucrat",
		outfit = { look = 33 },
		says = { "Now where did I put that form?", "Hail Pumin. Yes, hail." },
		messages = {
			walkaway = "Good bye and don't forget me!",
			farewell = "Good bye and don't forget me!",
		},
	}
end

-- How they greet: strangers, and whom they know from `known` on.
function bureaucrats.greeting(player, known, again)
	if player:own():quest(FORMS) >= known then
		return again
	end
	local who = player:getSex() == FEMALE and "beautiful lady" or "handsome gentleman"
	return ("Hello %s, welcome to the atrium of Pumin's Domain. We require some information from you before we can let you pass. Where do you want to go?"):format(who)
end

function bureaucrats.on_step(step)
	return function(player)
		return math.max(player:own():quest(FORMS), 0) == step
	end
end

function bureaucrats.goes_to(step)
	return function(player)
		player:own():set_quest(FORMS, step)
	end
end

-- A form that is asked for: at which step, what he tells and what comes next.
function bureaucrats.form(number, step, text, next_step)
	return {
		number, when = bureaucrats.on_step(step), text = text, action = bureaucrats.goes_to(next_step), reset = true,
	}
end

-- The whole interview, for who is at `step`: he asks the name with `asks`, the
-- vocation, tells `about` it, a function of the vocation, and with the right
-- `reason` tells `ends` and goes on to the next step.
function bureaucrats.interview(given)
	local function calling(player)
		return player:getVocation():getBase():getName():lower()
	end
	return {
		"pumin",
		when = bureaucrats.on_step(given.step),
		text = given.asks,
		answers = {
			{
				"",
				when = function(player, _, message)
					return message:find(player:getName():lower(), 1, true)
				end,
				text = "Alright |PLAYERNAME|. Vocation?",
				answers = {
					{
						"",
						when = function(player, _, message)
							return message:find(calling(player), 1, true)
						end,
						text = function(player)
							return given.about(calling(player))
						end,
						answers = {
							{
								given.reason,
								text = given.ends,
								action = bureaucrats.goes_to(given.step + 1),
								reset = true,
							},
						},
					},
				},
			},
		},
	}
end

return bureaucrats
