-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Mini world changes with something to do for people: the bank robbery, the
-- witch who is bored, the lumberjack, the dog of the King, his day, the thawing
-- of Svargrond, the river in Zao and what is left of Devovorga. What the board
-- and the criers tell, the places and the odds are those on TibiaWiki.
local mini_changes, gathering = include("mini_changes"), include("events/gathering")
local robbery, noodles, essence = include("bank_robbery"), include("noodles"), include("devovorgas_essence")
local at = world.position

--------------------------------------------------------------- the bank robbery

-- ASSUMED(15.40): that all four banks are robbed on the same day, and how soon
-- a thief whose bag was lost is seen again.
local THIEF_BACK = 60 * 60
local thieves = {
	{ city = "Thais", name = "Jesse the Wicked", at = at(32373, 32221, 11) },
	{ city = "Ab'Dendriel", name = "Elvira Hammerthrust", at = at(32511, 31910, 11) },
	{ city = "Carlin", name = "Robby the Reckless", at = at(32199, 31809, 9) },
	{ city = "Venore", name = "Mornenion", at = at(33087, 32157, 7) },
}

local function hide()
	for _, thief in ipairs(thieves) do
		if robbery.is_closed(thief.city) and #gathering.left({ thief.here }) == 0 then
			thief.here = world.monster(thief.name, thief.at)
		end
	end
end

mini_changes.add("bank_robbery", {
	choices = { {
		name = "Four Banks",
		board = "Several banks in major coastal towns are being robbed! The thieves are still on the loose!",
		cry = "Hear ye! Hear ye! Stand and deliver! That's what they shout, robbing banks in main's coastal towns and then hide out. Catch the thieves and make us proud, bring back the gold to please the crowd!",
	} },
	opens = function()
		for _, thief in ipairs(thieves) do
			robbery.rob(thief.city)
		end
		hide()
	end,
})

on.every(THIEF_BACK, hide)

------------------------------------------------------------- the bored witch

-- ASSUMED(15.40): how many spiders she makes up.
local WITCH, SPIDER, SPIDERS, SPIDERS_BACK = "Wyda", "Giant Spider Wyda", 3, 10 * 60
local LOOK_AGAIN = 10 * 1000 -- milliseconds
local FOOT_OF_HER_LADDER = at(32719, 31980, 7) -- the bushes under her hut leave no other way
local made_up = {}

local make_up
function make_up()
	local witch = mini_changes.now("bored") and world.creatures_named(WITCH)[1]
	made_up = gathering.left(made_up)
	if not witch and mini_changes.now("bored") then
		after(LOOK_AGAIN, make_up) -- she comes a while after the server starts
	elseif witch then
		for _, one in ipairs(gathering.monsters(SPIDER, FOOT_OF_HER_LADDER, SPIDERS - #made_up, 8)) do
			made_up[#made_up + 1] = one
		end
	end
end

mini_changes.add("bored", {
	choices = { {
		name = "Wyda",
		board = "Sharpen your sword! The witch Wyda seems to be bored so pay her a visit!",
		cry = "Hear ye! Hear ye! The witch Wyda seems to be bored. Pay her a visit but sharpen your sword. She might come up with a terrible surprise, are you brave enough to believe your eyes?",
	} },
	opens = function()
		after(1000, make_up)
	end,
})

on.every(SPIDERS_BACK, make_up)

--------------------------------------------------------------- the lumberjack

local GONE_AFTER = 10 * 60 -- ASSUMED(15.40): how long the amazons take
local chip

mini_changes.add("lumberjack", {
	choices = { {
		name = "Chip",
		board = "Looks like the Queen's own royal trees are being cut down! The lumberjacks responsible shall be put to justice.",
		cry = "Hear ye! Hear ye! North of the Queen's town, the royal trees are cut down. Will you deal with the suspect or report such kind of disrespect?",
	} },
	opens = function()
		chip = gathering.visitor("Chip", at(32418, 31702, 7))
	end,
})

on.every(GONE_AFTER, function()
	if chip and not mini_changes.now("lumberjack") then
		if chip:exists() then
			world.effect(chip:position(), "poff")
			chip:vanish()
		end
		chip = nil
	end
end)

--------------------------------------------------------- the dog of the King

-- ASSUMED(15.40): that it stays around the place where it was seen first.
local DOG = "Noodles"
local walks = {
	at(32313, 32171, 7), at(32314, 32184, 7), at(32284, 32165, 7), at(32224, 32116, 7), at(32237, 32070, 7), at(32221, 32030, 7),
	at(32362, 32326, 7), at(32287, 32402, 7), at(32402, 32386, 7), at(32361, 32360, 7), at(32458, 32326, 7), at(32487, 32241, 7),
}

mini_changes.add("noodles_is_gone", {
	choices = { {
		name = "Thais",
		board = "Not again! Noodles has taken some royal freedom and left the castle, after him in the name of the king!",
		cry = "Hear ye! Hear ye! Noodles is gone, the King in despair! Find the little rascal, look everywhere. Bring him back to get rewarded for your care!",
	} },
	opens = function()
		after(1000, function()
			for _, dog in ipairs(world.creatures_named(DOG)) do
				dog:vanish()
			end
			gathering.visitor(DOG, walks[math.random(#walks)])
		end)
	end,
})

on.use({
	type = noodles.COLLAR,
	run = function(use)
		local dog = use.target
		if not dog or dog:is_item() or dog:name() ~= DOG or not mini_changes.now("noodles_is_gone") then
			return false
		elseif noodles.bring_home(use.player, use.item) then
			dog:say("Woof! Woof!")
			world.effect(dog:position(), "hearts")
		end
	end,
})

------------------------------------------------------------------- Kingsday

-- ASSUMED(15.40): how many of each come, and that both waves are alike.
local ARENA, ARENA_REACH = at(32395, 32193, 7), 6
local WAVE_AFTER, STAYS, WAVE = 2 * 60, 30 * 60, 6
local LEAST_LATE, MOST_LATE = 2 * 60, 20 * 60
local shows = {
	{ "creatures from the tombs", "Larva", "Scarab", "Ghoul", "Mummy", "Crypt Shambler", "Gargoyle" },
	{ "goblins", "Goblin", "Goblin Scavenger", "Goblin Assassin", "Goblin Leader" },
	{ "creatures from the Tiquanda jungle", "Terramite", "Wasp", "Centipede", "Carniphila", "Slime" },
	{ "dragons", "Dragon", "Dragon Hatchling" },
	{ "dragon lords", "Dragon Lord", "Dragon Lord Hatchling" },
	{ "frost dragons", "Frost Dragon", "Frost Dragon Hatchling" },
	{ "lizards", "Lizard Sentinel", "Lizard Snakecharmer", "Lizard Templar", "Wyvern" },
	{ "minotaurs", "Minotaur", "Minotaur Archer", "Minotaur Mage", "Minotaur Guard" },
	{ "trolls", "Frost Troll", "Swamp Troll", "Troll Champion", "Troll Legionnaire", "Troll Guard", "Furious Troll", "Mechanical Fighter" },
	{ "orcs", "Orc", "Orc Spearman", "Orc Shaman", "Orc Warrior", "Orc Rider", "Orc Berserker", "Orc Leader" },
	{ "elementals", "Earth Elemental", "Energy Elemental", "Fire Elemental", "Water Elemental" },
	{ "dworcs", "Dworc Venomsniper", "Dworc Fleshhunter", "Dworc Voodoomaster" },
}

local function show_wave(show)
	local came = {}
	for _ = 1, WAVE do
		for _, one in ipairs(gathering.monsters(show[math.random(2, #show)], ARENA, 1, ARENA_REACH)) do
			came[#came + 1] = one
		end
	end
	after(STAYS * 1000, function()
		gathering.disperse(came)
	end)
end

mini_changes.add("kingsday", {
	choices = { {
		name = "Thais",
		board = "Hail to the King! It's Kingsday in Thais, join the celebration!",
		cry = "Hear ye! Hear ye! It is Kingsday, people, let us celebrate and sing! Decorate Thais and let the bells ring! Come to the arena to hear the swords cling. Let us rejoice! Hail to the King!",
	} },
	opens = function() end,
})

on.every(60 * 60, function()
	if not mini_changes.now("kingsday") then
		return
	end
	after(math.random(LEAST_LATE, MOST_LATE) * 1000, function()
		local show = shows[math.random(#shows)]
		gathering.announce(("The King's mages have summoned some %s in the knight's arena for your enjoyment."):format(show[1]))
		show_wave(show)
		after(WAVE_AFTER * 1000, function()
			show_wave(show)
		end)
	end)
end)

----------------------------------------------------------------- the thawing

local FLOWER, HARVESTED, SEEDS = 13842, 13843, 13844
local GROWS, SEEDS_IN, HARVESTS = 4 * 60 * 60, 49, 203 -- the odds are what players counted
local flowers = {
	{ 32256, 31079 }, { 32254, 31067 }, { 32204, 31056 }, { 32192, 31049 }, { 32162, 31032 }, { 32152, 31031 }, { 32145, 31037 },
	{ 32135, 31050 }, { 32122, 31062 }, { 32112, 31073 }, { 32120, 31083 }, { 32150, 31061 }, { 32155, 31086 }, { 32185, 31093 },
	{ 32217, 31093 },
}

mini_changes.add("thawing", {
	choices = { {
		name = "Svargrond",
		board = "Judging by the unnerved mammoths in Svargrond, enough snow has melted away to reveal some very special flora.",
		cry = "Hear ye! Hear ye! Mammoths silently watch as the snow melts away. It reveals special flowers which are not meant to stay. Grow their seeds to brighten up your day!",
	} },
	opens = function()
		for _, spot in ipairs(flowers) do
			world.create(FLOWER, 1, at(spot[1], spot[2], 5))
		end
	end,
})

on.use({
	type = FLOWER,
	run = function(use)
		local player, flower = use.player, use.item
		if not flower:become(HARVESTED) then
			return false
		end
		after(GROWS * 1000, function()
			if flower:exists() then
				flower:become(FLOWER)
			end
		end)
		if math.random(HARVESTS) > SEEDS_IN then
			return player:message("You did not find any seeds.")
		end
		player:hand(SEEDS)
		player:message("You have harvested some ice flower seeds.")
		player:count_toward("Ice Harvester", 10)
	end,
})

------------------------------------------------------------- the river in Zao

local DRY, RIVER = 10160, 13988
local bed = world.region({ areas = { { 33083, 31368, 33322, 31488, 7 } } })

mini_changes.add("river_runs_deep", {
	choices = { {
		name = "Zao",
		board = "The river in Zao Steppe runs deep, there may be more fish than usual!",
		cry = "Hear ye! Hear ye! In Zao Steppe the river runs deep. If you catch a strange fish it is yours to keep.",
	} },
	opens = function()
		for _, place in ipairs(bed:tiles()) do
			local tile = world.tile(place)
			local ground = tile and tile:item(DRY)
			if ground then
				ground:become(RIVER)
			end
		end
	end,
})

---------------------------------------------------- what is left of Devovorga

-- ASSUMED(15.40): which of the caves of the Void is whose. Nobody who tells of
-- them says where they are, and these three are the ones the map has.
local GATE, GATE_BACK = at(32950, 31520, 7), at(32949, 31521, 7)
local HALL, GUARD, BACK_UP, LAIR_GATE = at(32895, 31512, 10), at(32898, 31512, 10), at(32894, 31515, 10), at(32903, 31510, 10)
local LAIR, LAIR_EXIT, BOSS_AT = at(32886, 31514, 10), at(32887, 31516, 10), at(32882, 31511, 10)
local lair = world.region({ areas = { { 32874, 31498, 32890, 31524, 10 } }, keeps_monsters = true })

mini_changes.add("devovorgas_essence", {
	choices = { {
		name = "Vengoth",
		board = "In case you have some spare tentacle pieces, you can now use Devovorga's very essence to enter a boss lair!",
		cry = "Hear ye! Hear ye! Use Devovorga's Essence to fight an evil presence! Trade your every tentacle piece, to enter a boss' lair with ease!",
	} },
	opens = function()
		gathering.visitor("Dread Guardian", GUARD)
	end,
})

local function passes(from, run)
	on.step_in({
		position = from,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			end
			local to = run(player, step) or step.from
			player:teleport(to)
			world.effect(to, "teleport")
		end,
	})
end

passes(GATE, function()
	return mini_changes.now("devovorgas_essence") and HALL
end)
passes(BACK_UP, function()
	return GATE_BACK
end)
passes(LAIR_EXIT, function()
	return HALL
end)
passes(LAIR_GATE, function(player)
	local name = essence.paid(player)
	if not name then
		player:refuse("The Dread Guardian has not opened the gate for you.")
	elseif #lair:players() > 0 then
		player:refuse("Someone else is fighting already.")
	else
		lair:remove_monsters()
		if world.monster(name, BOSS_AT) then
			essence.spend(player)
			return LAIR
		end
	end
end)

for name in pairs(essence.PRICES) do
	include("quests/hunts").each({
		monster = name,
		run = function(player)
			player:achieve("Slayer of " .. name)
		end,
	})
end
