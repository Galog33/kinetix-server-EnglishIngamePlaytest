local grimvale = include("quests/grimvale")
local curse, stage = grimvale.the_curse, grimvale.spread

local function has_notes(player)
	for _, note in ipairs(grimvale.NOTES) do
		if player:carries(note) == 0 then
			return false
		end
	end
	return true
end

-- Whoever lost the blossoms before they were used gets new ones.
local function lost_blossoms(player)
	return grimvale.get(player, "Brew") == 0 and player:carries(grimvale.CRIMSON) == 0 and player:carries(grimvale.DISTILLATE) == 0
end

npc("Milos", {
	outfit = { look = 130, head = 19, body = 3, legs = 3, feet = 2 },
	says = { "What a fascinating idea!" },
	messages = {
		greet = "Oh hello. I hardly noticed you. I'm afraid I am a bit distracted at the moment.",
	},
	-- ASSUMED(15.40): his words about the curse.
	answers = {
		curse.step({
			word = "curse", from = stage.ASK_MILOS, to = stage.NOTES,
			says = {
				"The were-sickness? I wrote down a lot about it, and then I put the notes... somewhere. There are four of them. ...",
				"One must be on the fourth upper floor of the central tower, two on the floor below it, all of them in the bookcases. And the last... I had it with me when I visited Puffels, in the cellar of the southern tower. ...",
				"Please find my {notes}, then I can tell you how to make a cure.",
			},
		}),
		curse.step({
			word = "notes", from = stage.NOTES, to = stage.BREW, also = { "curse" }, when = has_notes,
			run = function(player)
				for _, note in ipairs(grimvale.NOTES) do
					player:take(note, 1)
				end
				player:hand(grimvale.LEY_LINES)
				player:hand(grimvale.CRIMSON)
			end,
			says = {
				"My notes! Now I remember. Take this tablet and these blossoms of the crimson nightshade. You also need silver dust, gold dust and shadow bite berries. ...",
				"The metals are in the mines of the corym near Venore. Grind them on the wooden grinder two floors below me. The shadow bite plant only grows in the caves underneath Edron. ...",
				"Then use everything on the alchemical apparatus in the north of Sinclair's laboratory: first the blossoms, then the silver, then the gold and at last the berries. Bring the {potion} to Daniel Steelsoul.",
			},
		}),
		curse.step({
			word = "notes", from = stage.NOTES, also = { "curse" },
			says = "These are not all of my notes. There are four: three in the bookcases of the central tower, one near Puffels.",
		}),
		curse.step({
			word = "curse", from = stage.BREW, when = lost_blossoms, also = { "notes", "potion" },
			run = function(player) player:hand(grimvale.CRIMSON) end,
			says = "You lost the blossoms of the crimson nightshade? Take these, but be careful with them.",
		}),
		curse.step({
			word = "curse", from = stage.BREW, also = { "notes", "potion" },
			says = "First the blossoms of the crimson nightshade, then silver dust, then gold dust and at last the shadow bite berries. Bring the potion to Daniel Steelsoul.",
		}),
		curse.step({
			word = "curse", from = stage.TELL_MILOS, to = stage.TOTEMS,
			run = function(player) player:hand(grimvale.SUON) end,
			says = {
				"Statues that taint the water? Now I see why the cure does not work everywhere! Three ley lines meet underneath Cormaya, and the were-beasts have cursed them. ...",
				"One goes to Krailos, one to Banuta and one to Vengoth. A dark stone totem marks the other end of each. Take this golden symbol of Suon and use it beside each of the three. ...",
				"Then go back to the Last Sanctum and look whether the water is clean.",
			},
		}),
		curse.step({
			word = "curse", from = stage.TOTEMS, also = { "symbol" },
			when = function(player) return player:carries(grimvale.SUON) == 0 end,
			run = function(player) player:hand(grimvale.SUON) end,
			says = "You lost the symbol of Suon? Here is another one. They are made of gold, you know!",
		}),
		curse.step({
			word = "curse", from = { stage.TOTEMS, stage.WATER },
			says = "Use the golden symbol of Suon beside the dark stone totems of Krailos, Banuta and Vengoth. Then look after the water in the Last Sanctum.",
		}),
		{ "curse", text = "What a strange disease, this were-sickness. It is good that I only have to deal with it in theory.", reset = true },
	},
})
