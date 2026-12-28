local npcHandler = npc("Saideh", {
	outfit = { look = 330 },
	messages = {
		greet = "Hello, I am Saideh. This was once the way to the crypt of our heroes. Nowadays it is not a good idea to go there.",
		walkaway = "Well, bye then.",
	},
})

-- Who has the bijou from an older visit is past the last step.
local REMAINS, BIJOU = "U12_20.KilmareshQuest.Fourteen.Remains", 31575

local function at(first, last)
	return function(player)
		local step = player:own():quest(REMAINS)
		return step >= first and step <= (last or first)
	end
end

npcHandler:answers({
	{
		"mission",
		text = "I would like you to visit the grave of our hero Dayyan, for a horde of ogres controls the crypt now. Will you see whether it is still untouched?",
		when = at(1),
		yes = {
			text = "I appreciate that. The ogres took a key to the lower cells and keep it in one of their boxes. Good luck!",
			reset = true,
			action = function(player)
				player:own():set_quest(REMAINS, 2)
			end,
		},
		no = "It is a dangerous place. I cannot blame you.",
	},
	{ "mission", text = "Did you not find the grave yet? It lies deep in the crypt, behind the riddles of its builders.", when = at(2, 4) },
	{
		"mission",
		text = "So Dayyan still rests in peace! You lifted a burden from my heart. Please, take this golden bijou. It belonged to his family.",
		when = at(5),
		reset = true,
		action = function(player)
			player:own():set_quest(REMAINS, 6)
			player:own():hand(BIJOU)
		end,
	},
})
