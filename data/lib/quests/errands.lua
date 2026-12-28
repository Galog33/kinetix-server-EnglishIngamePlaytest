-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What an NPC asks to be brought: it offers the errand, waits and takes the
-- things, all or nothing. It gives the answers to put in the table of the NPC:
--
--     npcHandler:answers(errands.fetch({
--         quest = "MyQuest", from = 1,
--         offers = "Would you bring me ten feathers?",
--         begins = "Thank you! Here is a bag for them.",
--         gives = { { 2853, 1 } },
--         asks = "Do you have the feathers?",
--         wants = { { 31437, 10 } },
--         thanks = "How pretty they are!",
--         missing = "That is not all of it.",
--     }))
--
-- quest   who is at `from` gets the offer, is at one more while looking for the
--         things and at two more once they were brought
-- word    what the player says; "mission" if it does not say
-- wants   { kind, count } of each thing, and as a third what is in it, for
--         vials: { 2874, 5, FLUID_INK }
-- gives   what it hands over with the errand; may be left out
--
-- And what an NPC gives for something, at once and as often as asked. These are
-- the answers after its question:
--
--     { "axe", text = "Shall I bless it for 1,000 gold?", answers = errands.deal({
--         price = 1000, takes = { { 3274, 1 } }, gives = { { 919, 1 } },
--         thanks = "Here we go.", missing = "There is no axe with you.",
--     }) }
--
-- price    gold, also from the bank
-- poor     what it says to who has not that much
-- refuses  what it says after a "no"
-- action   run(player), once it was given
local errands = {}

local known = {
	quest = 1, from = 1, word = 1, offers = 1, begins = 1, gives = 1, asks = 1, wants = 1, thanks = 1, missing = 1,
}

function errands.carries(player, wants)
	for _, want in ipairs(wants) do
		if player:getItemCount(want[1], want[3]) < want[2] then
			return false
		end
	end
	return true
end

function errands.take(player, wants)
	for _, want in ipairs(wants) do
		player:removeItem(want[1], want[2], want[3] or -1)
	end
end

function errands.fetch(given)
	for option in pairs(given) do
		if not known[option] then
			error(("an errand has no option '%s'"):format(tostring(option)), 2)
		end
	end
	local quest, from, word = given.quest, given.from or 1, given.word or "mission"
	local function at(step)
		return function(player)
			return player:own():quest(quest) == step
		end
	end
	return {
		{
			word,
			text = given.offers,
			when = at(from),
			yes = {
				text = given.begins,
				reset = true,
				action = function(player)
					player:own():set_quest(quest, from + 1)
					for _, gift in ipairs(given.gives or {}) do
						player:own():hand(gift[1], gift[2])
					end
				end,
			},
			no = "As you wish.",
		},
		{
			word,
			text = given.asks,
			when = at(from + 1),
			answers = {
				{
					"yes",
					text = given.thanks,
					reset = true,
					when = function(player)
						return errands.carries(player, given.wants)
					end,
					action = function(player)
						errands.take(player, given.wants)
						player:own():set_quest(quest, from + 2)
					end,
				},
				{ "yes", text = given.missing, reset = true },
				{ "no", text = "Then come back when you have it.", reset = true },
			},
		},
	}
end

local terms = {
	price = 1, takes = 1, gives = 1, thanks = 1, missing = 1, poor = 1, refuses = 1, action = 1,
}

function errands.deal(given)
	for option in pairs(given) do
		if not terms[option] then
			error(("a deal has no option '%s'"):format(tostring(option)), 2)
		end
	end
	local takes, price = given.takes or {}, given.price or 0
	return {
		{
			"yes",
			text = given.missing or "You do not have it with you.",
			reset = true,
			when = function(player)
				return not errands.carries(player, takes)
			end,
		},
		{
			"yes",
			text = given.poor or "You do not have enough money.",
			reset = true,
			when = function(player)
				return player:getMoney() + player:getBankBalance() < price
			end,
		},
		{
			"yes",
			text = given.thanks,
			reset = true,
			action = function(player)
				if price > 0 and not player:removeMoneyBank(price) then
					return
				end
				errands.take(player, takes)
				for _, gift in ipairs(given.gives or {}) do
					player:own():hand(gift[1], gift[2])
				end
				if given.action then
					given.action(player)
				end
			end,
		},
		{ "no", text = given.refuses or "As you wish.", reset = true },
	}
end

return errands
