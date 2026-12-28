-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Things found once: in a chest, a corpse, a bookcase.
--
--     findings.add({
--         position = world.position(100, 100, 7), -- or an action_id or unique_id
--         quest = "MyQuest", from = 2, to = 3,
--         gives = { { 3219, 1 } },
--         found = "You have found a posthorn.",
--         empty = "The dead human is empty.",
--     })
--
-- quest   who is at `from`, 0 if it does not say, finds it and gets to `to`,
--         one more if it does not say
-- may     may(player) in place of the quest, for other rules
-- gives   { kind, count } of each thing, or a function that tells them.
--         Either all of it fits or nothing is taken
-- inside  the type of a container that comes with it all inside
-- found   what the player reads then
-- empty   what everyone else reads; without it the common use goes on
-- taken   run(player, items), once it was given
local findings = {}

local known = {
	position = 1, action_id = 1, unique_id = 1, quest = 1, from = 1, to = 1, may = 1, gives = 1, inside = 1,
	found = 1, empty = 1, taken = 1,
}

-- Tells whether it was given.
function findings.take(player, given)
	local gives, items, reason = given.gives, {}, nil
	if type(gives) == "function" then
		gives = gives(player)
	end
	if given.inside then
		items, reason = player:give_filled(given.inside, gives)
	elseif gives and #gives > 0 then
		items, reason = player:give(gives)
	end
	if not items then
		player:refuse(reason)
		return false
	end
	if given.quest then
		player:set_quest(given.quest, given.to or (given.from or 0) + 1)
	end
	if given.found then
		player:message(given.found)
	end
	if given.taken then
		given.taken(player, items)
	end
	return true
end

function findings.add(given)
	for option in pairs(given) do
		if not known[option] then
			error(("a finding has no option '%s'"):format(tostring(option)), 2)
		end
	end
	assert(given.quest or given.may, "a finding needs a quest or a rule")
	on.use({
		position = given.position,
		action_id = given.action_id,
		unique_id = given.unique_id,
		run = function(use)
			local player = use.player
			local waits = not given.quest or player:quest(given.quest) == (given.from or 0)
			if waits and (not given.may or given.may(player)) then
				findings.take(player, given)
			elseif given.empty then
				player:message(given.empty)
			else
				return false
			end
		end,
	})
end

return findings
