local dreams = include("quests/threatened_dreams")

local npcHandler = npc("Maelyrra", {
	job = "banker",
	outfit = { look = 989 },
	messages = {
		greet = "Nature's blessings! Welcome to the land of dreams.",
		farewell = "May your path always be even.",
		walkaway = "May your path always be even.",
	},
})

local intruders, couple = dreams.intruders, dreams.couple
local BLOSSOM_BAG = 25780

-- Asks and, after a "yes", goes on only if it is `done`.
local function report(from, asks, done, thanks, missing)
	return intruders.step({
		from = from, says = asks,
		answers = {
			{ "yes", when = function(player) return not done(player:own()) end, text = missing, reset = true },
			thanks,
			{ "no", text = "Then not.", reset = true },
		},
	})
end

local TAINTED = {
	text = {
		"Some of our siblings are tainted by the destructive energies that threaten Feyrist. They are darker now, more aggressive, twisted ... I'm sure you already met them. ...",
		"They are living in tunnels and caves but at night they surface, even attacking their own siblings. They kidnapped some fairies, holding them prisoner in their mouldy dens. ...",
		"And as if this wasn't enough they stole an ancient and precious artefact, the moon mirror. Please seek out the tainted fae, retrieve the artefact and free the captured fairies. ...",
		"You may discover the entrance to the tainted caves somewhere in the deep forest. The tainted fae like to hide their treasures in hollow logs or trumps, so have a closer look at them.",
	},
	reset = true, action = intruders.moves({ to = 3 }),
}
local VESSELS = {
	text = {
		"You have to find three vessels that are able to hold three different types of light: starlight, sunlight and moon rays. You have already found the moon mirror but we also need the starlight vial and the sun catcher. ...",
		"Ask the mermaid {Aurita} for the starlight vial and the faun {Taegen} for the sun catcher.",
	},
	reset = true, action = intruders.moves({ to = 5 }),
}

npcHandler:answers({
	intruders.step({
		from = 0,
		says = "Some annoying nightmarish creatures rove about in the tunnels underneath this island. They are threatening the members of my court and devastate the flora and fauna. They also threaten the natural balance. Would you go and fight them for me?",
		yes = {
			reset = true,
			text = "I knew you would be willing to help us. Kill two hundred of them as well as the terrible demon Kroazur who's leading them. That should bring some relief for the fae.",
			action = intruders.moves({
				to = 1, sets = { KroazurAccess = 1, EnfeebledCount = 0, FrazzlemawsCount = 0 },
				run = function(player) player:set_quest(dreams.QUEST .. "QuestLine", 2) end,
			}),
		},
		no = "Then not.",
	}),
	report(1, "Have you defeated the nightmare monsters?", dreams.nightmares_are_over, {
		"yes",
		text = "Thank you! You rendered a great favour to the fae courts and Feyrist alike. Would you help us with another problem?",
		action = intruders.moves({ to = 2 }), yes = TAINTED, no = "Then not.",
	}, "You have to kill two hundred of nightmare creatures and the terrible demon Kroazur who's leading them. That should bring some relief for the fae."),
	intruders.step({
		from = 2, says = "You rendered a great favour to the fae courts and Feyrist alike. Would you help us with another problem?",
		yes = TAINTED, no = "Then not.",
	}),
	report(3, "Have you found the moon mirror and freed the captured fairies?", dreams.fairies_are_free, {
		"yes",
		text = "Thank you, mortal being! Please keep the mirror. I think you may need it soon, because there is another problem. Would you help us again?",
		action = intruders.moves({ to = 4 }), yes = VESSELS, no = "Then not.",
	}, "Please seek out the tainted fae, retrieve the artefact and free the captured fairies."),
	intruders.step({
		from = 4, says = "Please keep the mirror. I think you may need it soon, because there is another problem. Would you help us again?",
		yes = VESSELS, no = "Then not.",
	}),
	report(5, "Have you already found the starlight vial and the sun catcher?", function(player)
		return couple.get(player, "EmptyStarlightVial") >= 1 and couple.get(player, "DarkSunCatcher") >= 1
	end, {
		"yes",
		text = {
			"Very good, mortal being! Now you have to catch the respective light and store it in the corresponding vessel. You can gather moon rays by night but this will only work on one special sacred glade on Feyrist. ...",
			"You can find this glade in the deep forest, east of our village. The starlight must also be gathered by night. There is a rock plateau high in the mountains at the border to Roshamuul where you can catch the starlight in the vial. ...",
			"You will recognise the place by the elemental energy shrine there. You have to gather the sunlight by day, of course. There is a beach in the north of Feyrist, shaped like a snake's head. There you may gather Suon's light with the sun catcher.",
		},
		reset = true, action = intruders.moves({ to = 6 }),
	}, "Ask the mermaid {Aurita} for the starlight vial and the faun {Taegen} for the sun catcher."),
	report(6, "Could you already gather the three lights?", dreams.has_all_lights, {
		"yes",
		text = {
			"That's wonderful! Now you will be able to repair the magical barrier. You have to strengthen the arcane sources that power this mystic shield. There are three different arcane sources: the moon sculptures, the dream bird trees and the sun mosaics. ...",
			"There are five of each of them and you have to find them all to repair the barrier. Spread the gathered moon rays on the moon sculptures. Pour out the starlight over the dream bird trees and let the sunlight shine on the mosaics. ...",
			"If you charge all fifteen arcane sources with the respective light, Feyrist's protection will be ensured again.",
		},
		reset = true, action = intruders.moves({ to = 7 }),
	}, "You have to catch the respective lights and store it in the corresponding vessel."),
	report(7, "Have you repaired the magical barrier? Is Feyrist safe?", dreams.barrier_holds, {
		"yes",
		text = "Thank you, mortal being! The fae will be forever grateful. Take this blossom bag as a little thank-you gift. Such blossoms grow on our trees just once in a decade, so they are quite rare.",
		reset = true, action = intruders.moves({ to = 8, run = function(player) player:hand(BLOSSOM_BAG, 1) end }),
	}, "If you charge all fifteen arcane sources with the respective light, Feyrist's protection will be ensured again."),
	intruders.step({ from = 8, says = "Thank you again, mortal being! The fae will be forever grateful." }),
})
