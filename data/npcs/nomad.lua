npc("Nomad", {
	outfit = { look = 143, head = 115, body = 116, legs = 59, feet = 116 },
	messages = {
		greet = "Ah, another diciple of the extreme... surviving the icy outdoors? Let me {help}! If you need some first aid out here, I can provide {healing} or grant you an {enhanced} blessing!",
		walkaway = "Keep a stiff upper lip!",
		farewell = "Keep a stiff upper lip!",
	},
	answers = {
		-- Heart of the Mountain
		{
			"enhanced",
			text = "I am able to grant you the heart of the mountain's blessing. But I must ask of you to sacrifice |MOUNTAINCOST| gold. Are you willing to part with that amount of wealth?",
			yes = { text = "Receive the heart of the mountain then.", blesses = 7, cost = "|MOUNTAINCOST|" },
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
		{ "blessing", text = "Besides the {enhanced} blessing available from me, I know of one other, granted by a solitary {nomad} far west of Svargrond. There are also five different other blessings available, each in a sacred place. ...\nThese blessings are: the {spiritual} shielding, the spark of the {phoenix}, the {embrace} of Tibia, the fire of the {suns} and the wisdom of {solitude}." },
		{ "pilgrimage", also = { "job" }, text = "Well, as I am quite in a {fix} currently, my only hope to escape this situation may be to grant you {healing} or an {enhanced} blessing if you wish. You must desire SOMETHING, right? Sure you do." },
		{ "spiritual", also = { "shield" }, text = "You can ask for the blessing of spiritual shielding in the whiteflower temple south of Thais." },
		{ "suns", also = { "fire" }, text = "You can ask for the blessing of the two suns in the suntower near Ab'Dendriel." },
		{ "phoenix", also = { "spark" }, text = "The spark of the phoenix is given by the dwarven priests of earth and fire in Kazordoon." },
		{ "solitude", also = { "wisdom" }, text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." },
		{ "embrace", also = { "tibia" }, text = "The druids north of Carlin will provide you with the embrace of Tibia." },
		{ "djinn", text = "I know of a mysterious djinn, bound to an existence of slavery far to the north of Tiquanda's jungles. He is bound to tell you his secrets and offer you the 'blood of the mountain'. ...\nI do not know where exactly but I guess you must first dig that one out to actually talk to him." },
		{ "nomad", text = "I am one with nature, one with the ice and the cold. Names are of no worth out here. Out here, you face isolation and loneliness. Only your strength, willpower and {training} can keep you alive." },
		{ "training", text = "My life is one of hardship, hardship I chose freely. Endurance, strength and the power of the will are my only companions in this frigid wilderness. My strength comes from disciplined training and knowledge of the outdoors." },
	},
})
