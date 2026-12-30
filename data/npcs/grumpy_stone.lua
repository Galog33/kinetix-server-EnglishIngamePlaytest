local treasure = include("quests/fairy_treasure")

local function at(stage)
	return function(player) return treasure.get(player:own(), "Stones") == stage end
end

-- ASSUMED(15.40): all of its words; players only tell what it wants.
npc("Grumpy Stone", {
	answers = {
		{
			"mission", also = { "help", "map" }, reset = true,
			when = function(player)
				return at(treasure.ASKED)(player) and treasure.has_all(player:own(), "Scratched", treasure.STONES)
			end,
			text = "Aaah... That was good. Here is my part of the {map}. The last one is hidden in a big fly agaric, somewhere on the Fields of Glory.",
			action = function(player)
				treasure.set(player:own(), "Stones", treasure.DONE)
				player:own():hand(treasure.UPPER_RIGHT)
			end,
		},
		{
			"mission", also = { "help", "map" }, when = at(treasure.ASKED), reset = true,
			text = "It still itches! Take a rake and scratch all five of us!",
		},
		{
			"mission", also = { "help", "map" }, when = at(treasure.DONE), reset = true,
			text = "The last part of the map is hidden in a big fly agaric, somewhere on the Fields of Glory.",
		},
		{
			"mission", also = { "help", "map" },
			text = "Grmpf. We took over these stones, and now our backs itch and we cannot scratch them. Would you do that, with a rake?",
			yes = {
				text = "Finally! There are five of us around here. Come back when you are done.", reset = true,
				action = function(player) treasure.set(player:own(), "Stones", treasure.ASKED) end,
			},
			no = { text = "Grmpf.", reset = true },
		},
	},
})
