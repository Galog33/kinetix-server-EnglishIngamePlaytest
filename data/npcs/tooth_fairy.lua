local treasure = include("quests/fairy_treasure")

local function teeth(stage)
	return function(player) return treasure.get(player:own(), "Teeth") == stage end
end

-- ASSUMED(15.40): all of her words; players only tell what she wants.
local rows = {
	{
		"mission", also = { "help", "present" },
		when = function(player)
			return teeth(treasure.ASKED)(player) and treasure.visited_all(player:own())
		end,
		text = "You have been to all three of them? Wonderful! Take this as a thank you, it is a part of an old {map}. And if you find other {teeth}, I collect them.",
		reset = true,
		action = function(player) treasure.finish_teeth(player:own()) end,
	},
	{
		"mission", also = { "help", "present" }, when = teeth(treasure.ASKED), reset = true,
		text = "The daughter of Quero in Thais, the son of Allen in Venore and the daughter of Rowenna in Carlin are waiting. Take the tooth from the drawers and leave a present on the bed.",
		action = function(player)
			-- One for each child that has none yet.
			player = player:own()
			local missing = 0
			for number = 1, treasure.CHILDREN do
				missing = missing + (treasure.has(player, "Presents", number) and 0 or 1)
			end
			missing = missing - player:carries(treasure.PRESENT)
			if missing > 0 then
				player:hand(treasure.PRESENT, missing)
			end
		end,
	},
	{
		"mission", also = { "help", "present" }, when = teeth(treasure.DONE), reset = true,
		text = "The children are happy, thanks to you. But I still collect other {teeth}.",
	},
	{
		"mission", also = { "help", "present" },
		text = "Three children have lost a milk tooth, but this part of the world is so strange that I dare not go there. Would you take their teeth and leave a present for each of them?",
		yes = {
			text = "How kind! Go to the daughter of Quero in Thais, the son of Allen in Venore and the daughter of Rowenna in Carlin. Take the tooth from the drawers and leave a present on the bed.",
			reset = true,
			action = function(player)
				treasure.set(player:own(), "Teeth", treasure.ASKED)
				player:own():hand(treasure.PRESENT, treasure.CHILDREN)
			end,
		},
		no = { text = "Oh. The poor children...", reset = true },
	},
	{ "name", text = "They call me the {Tooth Fairy}." },
	{ "job", text = "I collect the {teeth} that children lose and leave them a {present}." },
	{ "map", text = "It is a part of the way to a treasure of my kind. A tired tree and a grumpy stone have others." },
}

for index, tooth in ipairs(treasure.teeth) do
	rows[#rows + 1] = {
		tooth[2], reset = true,
		when = function(player) return treasure.has(player:own(), "Collected", index) end,
		text = "I already have some of these, thank you.",
	}
	rows[#rows + 1] = {
		tooth[2], text = ("Do you have %s for me? I give you a white pearl for it."):format(tooth[2]),
		yes = {
			text = function(player)
				return treasure.collect(player:own(), index) and "What a beauty! Here is your pearl." or "But you have none with you."
			end,
			reset = true,
		},
		no = { text = "Then keep it.", reset = true },
	}
end

rows[#rows + 1] = {
	"teeth", also = { "tooth" },
	text = function(player)
		local missing = {}
		for index, tooth in ipairs(treasure.teeth) do
			if not treasure.has(player:own(), "Collected", index) then
				missing[#missing + 1] = "{" .. tooth[2] .. "}"
			end
		end
		return #missing == 0 and "My collection is complete, thanks to you!"
			or "For my collection I still look for: " .. table.concat(missing, ", ") .. ". A white pearl for each!"
	end,
}

npc("Tooth Fairy", {
	outfit = { look = 223 },
	says = {
		"I have to ... No, I don't dare ...",
		"This is a very strange part of the world.",
		"The children are waiting for their presents.",
	},
	answers = rows,
})
