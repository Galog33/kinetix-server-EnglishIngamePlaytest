npc("Kais", {
	outfit = { look = 103 },
	messages = {
		greet = "Hmm... surely you are in need of {help} - will you let me? I am {Kais} the Bound and I can lend you a hand in {healing} your body and soul or even grant an {enhanced} blessing!",
		walkaway = "Fare you well... |PLAYERNAME|",
		farewell = "Fare you well... |PLAYERNAME|",
	},
	answers = {
		-- Blood of the Mountain
		{
			"enhanced",
			text = "I have the power to grant you the blood of the mountain's blessing. But I must ask of you to sacrifice |MOUNTAINCOST| gold. Are you prepared for that?",
			yes = { text = "So receive the blood of the mountain, master.", blesses = 8, cost = "|MOUNTAINCOST|" },
			otherwise = "Fine. You are free to decline my offer.",
		},
		-- Healing
		{ "heal", also = { "help" }, text = "You are burning. Let me quench those flames.", cures = "fire", effect = "green magic" },
		{ "heal", also = { "help" }, text = "You are poisoned. Let me soothe your pain.", cures = "poison", effect = "red magic" },
		{ "heal", also = { "help" }, text = "You are electrified, my child. Let me help you to stop trembling.", cures = "energy", effect = "green magic" },
		{
			"heal",
			text = "You are hurt, my child. I will heal your wounds.",
			when = function(player)
				return player:getHealth() < 40
			end,
			action = function(player)
				local health = player:getHealth()
				if health < 40 then
					player:addHealth(40 - health)
				end
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
			end,
		},
		{ "heal", also = { "help" }, text = "You aren't looking that bad. Sorry, I can't help you. But if you are looking for additional protection you should go on the {pilgrimage} of ashes or get the protection of the {twist of fate} here." },
		{ "kais", text = "I am Kais, Kais the Bound. Eternally {fixed} to the wretched place, unless... unless I prove my worth in aiding all those who seek my {help}." },
		{ "pilgrimage", also = { "job" }, text = "Well, as I am quite in a fix currently, my only hope to escape this situation may be to grant you {healing} or an {enhanced} blessing if you wish. You must desire SOMETHING, right? Sure you do." },
		{ "blessing", text = "Besides the {enhanced} blessing available from me, I know of one other, granted by a solitary {nomad} far west of Svargrond. There are also five different other blessings available, each in a sacred place. ...\nThese blessings are: the {spiritual} shielding, the spark of the {phoenix}, the {embrace} of Tibia, the fire of the {suns} and the wisdom of {solitude}." },
		{ "spiritual", also = { "shield" }, text = "You can ask for the blessing of spiritual shielding in the whiteflower temple south of Thais." },
		{ "suns", also = { "fire" }, text = "You can ask for the blessing of the two suns in the suntower near Ab'Dendriel." },
		{ "phoenix", also = { "spark" }, text = "The spark of the phoenix is given by the dwarven priests of earth and fire in Kazordoon." },
		{ "solitude", also = { "wisdom" }, text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." },
		{ "embrace", also = { "tibia" }, text = "The druids north of Carlin will provide you with the embrace of Tibia." },
		{ "nomad", text = "I know everyone and everything. It is certain that there is another enhanced blessing, the 'heart of the mountain'. Talk to a nomad far to the west of Svargrond, hiding slightly above ground." },
	},
})
