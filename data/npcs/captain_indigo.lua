-- ASSUMED(15.40): her outfit and that the first passage is free. Officially it
-- costs 5,000 gold or a sail pass, which the creatures of Targuna drop: they
-- are not on the map yet, and who comes from Newhaven would be stuck.
npc("Captain Indigo", {
	job = "sailor",
	outfit = { look = 155, head = 114, body = 94, legs = 94, feet = 115 },
	still = true,
	says = { "Passage to Thais here!" },
	messages = {
		greet = "Welcome on board. Where can I {sail} you today?",
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
	answers = {
		{
			"thais",
			text = "You want me to sail you to Thais?",
			cost = 0,
			yes = { travel = Position(32310, 32210, 6) },
			no = "I wish you a pleasant stay here then.",
		},
		{ "name", text = "My name is Captain Indigo from the Royal Tibia Line." },
		{ "job", also = { "captain" }, text = "I'm the captain of this ship." },
		{ "route", also = { "tibia" }, text = "The Royal Tibia Line connects all seaside towns of Tibia." },
		{ "good", text = "We can transport everything you want." },
		{ "passage", also = { "sail" }, text = "If you want I can sail you to {Thais}. It is our capital and the oldest city in Tibia." },
		{ "darashia", text = "I'm not sailing there as this route is afflicted by a {ghost} ship. However, I heard that Captain Fearless sails there from Venore." },
		{ "ghost", text = "Many people who sailed to Darashia never returned because they were attacked by a ghost ship. Thus I'm not sailing there." },
		{ "ice islands", text = "I'm sorry, we don't serve the routes to Senja, Folda or Vega but I could bring you to {Thais}." },
		{ "venore", also = { "carlin", "ab'dendriel", "edron", "port hope", "liberty bay", "svargrond", "yalahar", "ankrahmun", "krailos" }, text = "Sorry, but I'm not sailing there." },
	},
})
