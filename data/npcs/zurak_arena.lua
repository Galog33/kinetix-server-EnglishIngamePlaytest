local farmine = include("quests/farmine")

npc("Zurak (Arena)", {
	name = "Zurak",
	job = "sailor",
	outfit = { look = 114 },
	still = true,
}):answers({
	{
		"trip",
		also = { "passage" },
		when = function(player) return farmine.at(player:own()) >= 24 end,
		text = "You want trip to Izzle of Zzao?",
		yes = { text = "It'zz done your travel to.", travel = Position(33158, 31227, 7) },
		no = "Zzoftzzkinzz zzo full of fear.",
	},
	{ "trip", also = { "passage" }, text = "You need permission to travel to." },
	{ "hurry", also = { "job" }, text = "Me zzimple ferryman. I arrange {trip} to Izzle of Zzao." },
})
