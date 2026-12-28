npc("Wentworth", {
	job = "banker",
	bank = {
		transfers = false,
		guilds = false,
		-- There is little to spend it on in Dawnport.
		most = function(player)
			return player:getLevel() > 8 and 2000 or 1000
		end,
	},
	outfit = { look = 151, head = 97, body = 19, legs = 124, feet = 115, addons = 1 },
	still = true,
	says = {
		"Waste not, want not!",
		"Don't burden yourself with too much cash - store it here!",
		"Don't take the money and run - deposit it and walk instead!",
	},
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
})
