-- He lost someone, in a ruin of Vengoth.
-- ASSUMED(15.40): that any talk with him counts for the achievement. Players had
-- it in the mission in the castle of Vengoth, which is not here yet.
npc("A Wandering Soul", {
	outfit = { look = 48 },
	says = { "Ooooh... the sadness...", "Leave me alone in my mourning..." },
	messages = {
		greet = "Is that you...? No... it's not... she never woke up again... the pain... cursed... to wander... Leave me alone in my mourning...",
	},
	answers = {
		{
			"mourning", also = { "she", "pain", "name", "job" }, reset = true,
			text = "No... I don't think I can help you... leave me alone in my mourning...",
			action = function(player) player:own():collect_toward("Ghostwhisperer", "wandering soul", 3) end,
		},
	},
})
