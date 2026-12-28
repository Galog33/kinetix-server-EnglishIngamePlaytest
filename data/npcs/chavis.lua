local oramond = include("quests/oramond")

local ROOTS = 21291
local MISSION, COUNT = "ToTakeRoots.Mission", "ToTakeRoots.Count"

local npcHandler = npc("Chavis", {
	job = "trader",
	outfit = { look = 128, head = 96, body = 43, legs = 20, feet = 76, addons = 2 },
	messages = {
		greet = "Hey there! You don't happen to have some {food} on you, you're willing to share? Well, where are my manners, a warm welcome for now.",
		farewell = "Take care out there!",
	},
})

local function has_begun(player)
	return oramond.get(player:own(), MISSION) >= 1
end

local function harvested_enough(player)
	return has_begun(player) and oramond.get(player:own(), COUNT) >= oramond.ROOTS
end

npcHandler:answers({
	{
		"food", when = harvested_enough,
		text = "Yes? You brought some juicy roots? How nice of you - that's one additional voice in the {magistrate} of {Rathleton} for you! ...",
		answers = {
			{
				"yes", reset = true,
				when = function(player)
					return player:own():carries(ROOTS) >= oramond.ROOTS
				end,
				text = "Spend it wisely, though, put in a word for the poor, will ye? Sure you will.",
				action = function(player)
					local own = player:own()
					if harvested_enough(player) and own:take(ROOTS, oramond.ROOTS) then
						oramond.vote(own, COUNT, oramond.ROOTS)
						oramond.set(own, "ToTakeRoots.Door", 1)
					end
				end,
			},
			{ "yes", text = "You don't have enough roots with you.", reset = true },
			{ "no", text = "Maybe later then.", reset = true },
		},
	},
	{
		"food", when = has_begun, reset = true,
		text = "I am sorry, you didn't harvest enough roots. You need to harvest a bundle of at least five roots - and please try doing it yourself.",
	},
	{
		"food", reset = true,
		text = {
			"Hey there, just to let you know - I am not a man of many words. I prefer 'deeds', you see? The poor of this city will not feed themselves. ...",
			"So in case you've got nothing better to do - and it sure looks that way judging by how long you're already loitering around in front of my nose - please help us. ...",
			"If you can find some of the nutritious, juicy {roots} in the outskirts of Rathleton, bring them here. We will gladly take bundles of five roots each, and hey - helping us, helps you in the long term, trust me.",
		},
		action = function(player)
			oramond.begin(player:own())
			oramond.set(player:own(), MISSION, 1)
		end,
	},
	{
		"root", reset = true,
		text = "They are nutritious, cost nothing and are good for the body hair. If you can bring us bundles of five juicy roots each - we will make it worth your while for the {magistrate}.",
	},
	{
		"magistrate", reset = true,
		text = "They act so important but it is us common people who keep things going. There is a lot you can do in this city to earn a right to vote in the magistrate, though. So keep an eye out for everyone who needs help.",
	},
	{
		"rathleton", reset = true,
		text = {
			"Don't be fooled, we have here masters and servants like everywhere else. The whole system is a scam to subdue the masses, to fool them about what is really happening. ...",
			"The system only ensures that the rich have a better control and the labourers are only used.",
		},
	},
})
