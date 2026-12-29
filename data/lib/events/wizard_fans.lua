-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the fans of the three wizards have in common. The topics are those that
-- players wrote down of Nathaniel.
-- ASSUMED(15.40): the wording, and that the other two answer in the same way.
local magic = include("events/colours_of_magic")

local PIECES = { "king", "bishop", "knight", "rook", "pawn" }

local function bought(kind, choice)
	return function(player) return magic.buy(player:own(), kind, choice) end
end

local function choices(kind, names)
	local answers = {}
	for index, name in ipairs(names) do
		answers[index] = { name, text = bought(kind, name), reset = true }
	end
	return answers
end

local function exchange(wizard)
	return function(player)
		local own = player:own()
		local gained = magic.exchange(own)
		if gained > 0 then
			return ("Thank you! That makes %d bonus points for you. You have %d now."):format(gained, magic.points(own))
		end
		return ("Bring me %d %s or %s powders for a bonus point. I take them %d times in each contest."):format(
			magic.EXCHANGED, wizard.mix[1], wizard.mix[2], magic.EXCHANGES
		)
	end
end

-- How one of them is, for `npc`: { color, name, element, others, outfit }.
return function(fan)
	local color = fan.color
	local wizard = magic.wizards[color]
	local function is_stranger(player)
		return magic.wizard_of(player:own()) ~= color
	end
	local not_ours = ("You are not of %s colour. Either you have not joined a wizard yet or you chose a different colour. You can claim rewards here once you joined %s."):format(color, color)

	return {
		outfit = fan.outfit,
		messages = {
			greet = "Greetings, |PLAYERNAME|. I bring {news} about the {contest} of the three wizards. We can also talk about your {bonus} first.",
			farewell = "Farewell friend.",
			walkaway = "Farewell friend.",
		},
		answers = {
			{
				"status",
				text = function()
					local ranking = magic.ranking()
					return ("Currently %s is winning and %s is the runner-up."):format(ranking[1], ranking[2])
				end,
			},
			-- Only who follows the wizard gets anything.
			{ "exchange", also = { "luck", "select", "queen", "chess", "spend", "bonus" }, when = is_stranger, text = not_ours },
			{ "exchange", text = exchange(wizard) },
			{ "luck", text = bought("luck") },
			{
				"select",
				text = ("For %d bonus points you can choose a {king}, {bishop}, {knight}, {rook} or {pawn}. Which one do you want?"):format(magic.PRICES.select),
				answers = choices("select", PIECES),
			},
			{
				"queen",
				text = ("A queen costs %d bonus points. Do you want the {jade} or the {obsidian} one?"):format(magic.PRICES.queen),
				answers = choices("queen", { "jade", "obsidian" }),
			},
			{
				"chess",
				text = function(player)
					return magic.give_box(player:own()) and "Here is your Zaoan chess box. It has room for all 32 pieces."
						or "You already have your chess box, or you cannot carry it now."
				end,
			},
			{
				"spend",
				also = { "bonus" },
				text = function(player)
					return ("You have %d bonus points. Try your {luck} for %d points, {select} a figurine for %d or take a {queen} for %d. You can also {exchange} powders and ask for your {chess} box."):format(
						magic.points(player:own()), magic.PRICES.luck, magic.PRICES.select, magic.PRICES.queen
					)
				end,
			},
			{ "name", text = ("I'm %s, a friend of everything %s."):format(fan.name, color) },
			{ "job", also = { "fan" }, text = ("I'm a fan of %s and promote the best colour of all: %s. %s"):format(wizard.name, color, fan.others) },
			{ "envelope", text = "The three wizards dropped envelopes all over the world. Many creatures carry them now." },
			{
				"powder",
				also = { "join" },
				text = "Use a powder from an envelope on yourself and the rest of it on someone who has a different colour and did not join a wizard yet. Yellow and red make orange, yellow and blue make green, red and blue make violet.",
			},
			{
				"wizard",
				also = { "contest", "news" },
				text = "Three wizards compete for followers: Furb of Fun is orange, Fern of Nature is green and Feiz of Power is violet. I can tell you the {status} of the contest.",
			},
			{
				"points",
				also = { "explain" },
				text = "Marking yourself with a colour gives 10 bonus points, joining a wizard gives 10 more, and for powders you hand in you get up to another 10. Ask me how to {spend} them.",
			},
			{
				"rewards",
				text = "I have Zaoan chess figurines: a surprise for 5 points, a figurine of your choice for 20 and a queen for 60. The {chess} box is free if you joined us.",
			},
			{
				color,
				also = { fan.element, wizard.name:match("^%a+"):lower() },
				text = ("%s is the wizard of %s, and %s is the colour to choose."):format(wizard.name, fan.element, color),
			},
		},
	}
end
