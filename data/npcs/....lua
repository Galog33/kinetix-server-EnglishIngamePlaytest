local Ascension = Storage.Quest.U10_90.FerumbrasAscension

-- His soul is back, see `scripts/quests/ferumbras_ascension.lua`.
local function has_soul(player)
	return player:getStorageValue(Ascension.DesperateSoul) >= 1
end

-- ASSUMED(15.40): what he says; only the words of the player are known.
npc("...", {
	description = "...",
	outfit = { look = 294 },
	walks = { every = 1.5 },
	messages = { greet = "...", farewell = "...", walkaway = "..." },
	answers = {
		{
			"mission",
			when = has_soul,
			text = "My soul... it is back. But I still do not know... Who am I? What is my name?",
			answers = {
				{
					"tevon",
					when = function(player)
						return player:getStorageValue(Ascension.TarbazNotes) >= 2
					end,
					text = "Tevon... Yes! Tevon, that is my name! I thank you. The way to the north is open to you now.",
					reset = true,
					action = function(player)
						player:setStorageValue(Ascension.TarbazDoor, 1)
					end,
				},
				{ "", text = "...", reset = true },
			},
		},
		{ "mission", text = "..." },
	},
})
