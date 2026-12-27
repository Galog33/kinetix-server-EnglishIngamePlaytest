-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Lamps, tables, dolls and decorations that change when they are used. A new
-- one needs only its numbers in one of these lists.

-- From one to the other and back.
local pairs_of_types = {
	{ 2062, 2063 }, { 2064, 2065 }, -- sacred statue
	{ 2108, 2109 }, { 8659, 8660 }, { 8661, 8662 }, { 8663, 8664 }, -- street lamp
	{ 8665, 8666 }, { 17411, 17412 }, { 20498, 20497 }, { 20500, 20499 }, -- street lamp
	{ 2334, 2335 }, { 2336, 2337 }, { 2338, 2339 }, { 2340, 2341 }, -- table
	{ 2535, 2536 }, { 2537, 2538 }, { 2539, 2540 }, { 2541, 2542 }, -- oven
	{ 34272, 34273 }, { 34274, 34275 }, -- oven
	{ 2660, 2661 }, { 2662, 2663 }, -- cuckoo clock
	{ 2772, 2773 }, -- lever
	{ 2907, 2908 }, { 2909, 2910 }, { 2936, 2937 }, { 2938, 2939 }, -- wall lamp, lit wall lamp
	{ 2944, 2945 }, { 38529, 38530 }, { 38531, 38532 }, { 38533, 38534 }, -- wall lamp, lit wall lamp
	{ 38535, 38536 }, { 38623, 38624 }, { 38625, 38626 }, -- wall lamp, lit wall lamp
	{ 2911, 2912 }, -- candelabrum, lit candelabrum
	{ 2914, 2915 }, -- lamp, lit lamp
	{ 2917, 2918 }, -- candlestick, lit candlestick
	{ 2920, 2921 }, { 2922, 2923 }, { 2924, 2925 }, -- torch, lit torch
	{ 2928, 2929 }, { 2930, 2931 }, -- torch bearer, lit torch bearer
	{ 2934, 2935 }, -- table lamp, lit table lamp
	{ 2977, 2978 }, -- pumpkinhead
	{ 3046, 3047 }, -- magic light wand
	{ 5812, 5813 }, -- skull candle
	{ 6488, 6489 }, -- christmas branch
	{ 7058, 7059 }, -- skull pillar, glowing skull pillar
	{ 7856, 7857 }, { 7858, 7859 }, { 7860, 7861 }, { 7862, 7863 }, -- chimney
	{ 8832, 8833 }, { 8834, 8835 }, -- lit wall lamp
	{ 20280, 20281 }, -- nightmare beacon
	{ 20501, 20502 }, { 20503, 20504 }, -- candle
	{ 22153, 22154 }, -- dark wizard's crown
	{ 23434, 23436 }, { 23435, 23437 }, -- predator lamp, lit predator lamp
	{ 23438, 23440 }, { 23439, 23441 }, -- protectress lamp, lit protectress lamp
	{ 23442, 23443 }, -- baby dragon
	{ 23444, 23445 }, -- hamster in a wheel
	{ 23451, 23452 }, -- cat in a basket
	{ 23485, 23486 }, -- explosive barrel
	{ 23708, 23709 }, -- dog house
	{ 24432, 24433 }, -- parrot
	{ 26081, 26083 }, { 26084, 26082 }, -- hrodmiran weapons rack
	{ 27687, 27688 }, -- pile of alchemistic books
	{ 27691, 27692 }, { 27693, 27694 }, -- Ferumbras bust
	{ 27986, 27988 }, { 27987, 27989 }, -- bonelord statue
	{ 27996, 27998 }, { 27997, 27999 }, { 28000, 28002 }, { 28001, 28003 }, -- scholar bust
	{ 28674, 28675 }, -- anglerfish lamp
	{ 28920, 28921 }, -- fluorescent fungi
	{ 28922, 28923 }, -- luminescent fungi
	{ 28924, 28925 }, -- glowing sulphur fungi
	{ 28926, 28927 }, -- gloomy poisonous fungi
	{ 30233, 30234 }, { 30235, 30236 }, -- festive fireplace
	{ 30237, 30238 }, -- festive tree
	{ 30248, 30249 }, -- festive pyramide
	{ 31196, 31197 }, -- crystal lamp
	{ 31213, 31215 }, { 31214, 31216 }, -- idol lamp
	{ 31683, 31684 }, -- exalted sarcophagus
	{ 31695, 31696 }, -- curly hortensis lamp
	{ 31697, 31698 }, -- little big flower lamp
	{ 32784, 32785 }, -- ice chandelier
	{ 32897, 32899 }, -- wall lamp
	{ 32900, 32901 }, -- torch bearer
	{ 32902, 32903 }, -- bamboo wall lamp
	{ 32904, 32905 }, -- wall candle
	{ 34030, 34031 }, { 34032, 34033 }, -- artist shelf
	{ 34034, 34035 }, -- artist table
	{ 34044, 34045 }, { 34046, 34047 }, -- sculptor shelf
	{ 34048, 34049 }, -- sculptor table
	{ 34268, 34269 }, -- baby Munster
	{ 34270, 34271 }, -- glowworms
	{ 34284, 34285 }, { 34286, 34290 }, { 34287, 34288 }, { 34289, 34291 }, -- kitchen table
	{ 34300, 34301 }, -- barrel
	{ 34304, 34305 }, -- kitchen lamp
	{ 35161, 35162 }, -- metal wall lamp
	{ 35163, 35165 }, { 35164, 35166 }, -- workbench
	{ 35177, 35180 }, { 35178, 35179 }, -- grinding wheel
	{ 35181, 35183 }, { 35182, 35184 }, -- pair of bellows
	{ 35185, 35186 }, -- anvil
	{ 35187, 35188 }, -- water bucket
	{ 36618, 36619 }, -- volcanic basin
	{ 36620, 36621 }, -- volcanic sphere
	{ 36622, 36623 }, -- volcanic spire
	{ 36624, 36625 }, -- volcanic bulb
	{ 36626, 36628 }, { 36627, 36629 }, -- volcanic mirror
	{ 36638, 36639 }, -- volcanic table
	{ 36978, 36979 }, -- magic hat
	{ 37015, 37016 }, -- yellow shroom lamp
	{ 37017, 37018 }, -- pink shroom lamp
	{ 37052, 37053 }, -- bonelord tome
	{ 37187, 37519 }, -- kraken buoy lamp
	{ 37188, 37520 }, -- kraken tentacle lamp
	{ 37189, 37191 }, { 37190, 37192 }, -- empty kraken shelf, filled kraken shelf
	{ 37211, 37212 }, -- octoputz
	{ 37543, 37580 }, { 37544, 37581 }, { 37545, 37582 }, -- string of fairy lights
	{ 37749, 37750 }, -- dark oracle
	{ 37806, 37807 }, -- Zaoan wall lamp
	{ 37808, 37809 }, -- Zaoan wall lamps
	{ 38522, 38524 }, { 38523, 38525 }, -- naga lamp
	{ 38526, 38528 }, -- basin with a glowing flower, basin with flower
	{ 38827, 38828 }, -- mushroom lamp
	{ 39423, 39425 }, { 39424, 39426 }, -- knightly table, well-laid knightly table
	{ 39427, 39428 }, -- knightly chess table
	{ 39446, 39447 }, -- knightly wall lamp
	{ 39496, 39497 }, -- knightly sword lamp
	{ 39498, 39499 }, -- knightly candelabra
	{ 39500, 39501 }, -- knightly candle holder
	{ 39697, 39698 }, { 39699, 39700 }, { 39701, 39702 }, -- rainbow torch, lit rainbow torch
	{ 39793, 39794 }, -- turquoise flower lamp
	{ 39795, 39796 }, -- purple flower lamp
	{ 39801, 39802 }, -- wall leaves, flowering wall leaves
	{ 39803, 39804 }, -- tendrils, blooming tendrils
	{ 42271, 42272 }, -- seafarer table
	{ 42291, 42292 }, { 42293, 42294 }, -- seashell lamp
	{ 42295, 42296 }, { 42297, 42298 }, -- tentacle lamp
	{ 42299, 42300 }, -- sea-devil wall lamp
	{ 42301, 42302 }, -- seafood bucket
	{ 42324, 42326 }, { 42325, 42327 }, -- opulent table
	{ 42346, 42347 }, { 42348, 42349 }, -- opulent floor lamp
}

-- To the next one, and from the last to the first.
local rounds = {
	{ 27667, 27668, 27669, 27670 }, -- light of change
	{ 27671, 27673, 27674, 27675 }, -- torch of change
	{ 30229, 30230, 30231 }, -- festive table
	{ 34064, 34065, 34066, 34067 }, { 34068, 34069, 34070, 34071 }, -- sculpture of a noblewoman
	{ 35155, 35157, 35159 }, { 35156, 35158, 35160 }, -- forge
	{ 36640, 36642, 36644 }, { 36641, 36643, 36645 }, -- volcanic shelf
	{ 37185, 37186, 37700 }, -- kraken watcher lamp
	{ 37205, 37206, 37207 }, { 37208, 37209, 37210 }, -- sculpture of an octoputz
	{ 39443, 39444, 39445 }, -- knightly fire bowl
	{ 39772, 39773, 39774 }, -- flower table
}

-- To another that ends by itself after some seconds, if items.xml says so.
local starts = {
	{ 3481, 3482 }, -- closed trap
	{ 24434, 24436 }, -- skull lamp
	{ 24435, 24434 }, -- lit skull lamp
	{ 25212, 25210 }, -- vengothic lamp
	{ 25211, 25212 }, -- lit vengothic lamp
	{ 26078, 26079 }, -- spider in a terrarium
	{ 26171, 26169 }, { 26172, 26170 }, -- terrarium
	{ 26173, 26175 }, { 26174, 26176 }, -- demon
	{ 27683, 27685 }, { 27684, 27686 }, -- alchemistic scales
	{ 28690, 28691 }, { 28692, 28693 }, -- baby rotworm
	{ 28694, 28695 }, -- fennec
	{ 28915, 28916 }, { 28917, 28918 }, -- adamant shield
	{ 30362, 30365 }, -- Badbara
	{ 30363, 30366 }, -- Tearesa
	{ 30364, 30367 }, -- Cryana
	{ 31462, 31463 }, -- jousting eagle baby
	{ 31464, 31465 }, -- cerberus champion puppy
	{ 31674, 31675 }, -- Omniscient Owl
	{ 31681, 31682 }, -- baby hedgehog
	{ 31703, 31704 }, -- baby unicorn
	{ 32760, 32758 }, { 32761, 32759 }, -- mini NabBot
	{ 32788, 32789 }, -- baby seal
	{ 32790, 32791 }, { 32792, 32793 }, -- baby polar bear
	{ 32907, 32910 }, -- guzzlemaw grub
	{ 32908, 32911 }, -- baby vulcongra
	{ 32909, 32912 }, -- baby brain squid
	{ 33026, 33047 }, { 33027, 33026 }, { 33028, 33048 }, { 33029, 33028 }, -- heart lamp
	{ 33030, 33049 }, { 33031, 33030 }, -- heart lamp
	{ 33040, 33042 }, -- bat
	{ 33331, 33332 }, { 33333, 33334 }, -- bard doll
	{ 34026, 34027 }, -- baby bonelord
	{ 34264, 34265 }, { 34266, 34267 }, -- Tibiapedia
	{ 34326, 34327 }, -- wicked witch
	{ 35153, 35154 }, -- baby elephant
	{ 35909, 35910 }, -- chaos critical dice
	{ 36019, 36020 }, -- white lion doll
	{ 36478, 36479 }, { 36480, 36481 }, -- Banor doll
	{ 36646, 36649 }, { 36647, 36650 }, { 36648, 36651 }, { 36653, 36652 }, -- demon baller
	{ 36654, 36646 }, -- demon baller
	{ 36750, 36751 }, { 36754, 36752 }, { 36756, 36753 }, -- falcon pet
	{ 36959, 36960 }, -- megasylvan plant
	{ 36996, 36997 }, { 36998, 36999 }, -- Luna
	{ 37021, 37022 }, -- dragon plant
	{ 37054, 37055 }, { 37056, 37057 }, -- Bella Bonecrusher's doll
	{ 37061, 37062 }, { 37063, 37064 }, -- Evora
	{ 37111, 37112 }, { 37113, 37114 }, -- armillary sphere
	{ 37557, 37558 }, { 37559, 37560 }, -- dragon pinata
	{ 37743, 37744 }, { 37745, 37746 }, -- draptor doll
	{ 37811, 37813 }, { 37812, 37814 }, -- sculpture of a fox
	{ 38677, 38680 }, { 38704, 38705 }, -- beaver of wisdom
	{ 39508, 39509 }, { 39668, 39510 }, -- knightly guard
	{ 39694, 39696 }, -- lucky dragon
	{ 39757, 39758 }, -- yeti doll
	{ 39759, 39760 }, { 39761, 39762 }, -- the gods' twilight doll
	{ 39805, 39806 }, { 39807, 39808 }, { 39810, 39809 }, -- water nymph
	{ 42363, 42364 }, { 42365, 42366 }, -- djinn lamp
}

-- What some of them say.
local voices = {
	[23443] = "Grooaarr!",
	[23708] = "Au au!",
}

local into = {}
for _, row in ipairs(pairs_of_types) do
	into[row[1]], into[row[2]] = row[2], row[1]
end
for _, round in ipairs(rounds) do
	for index, type in ipairs(round) do
		into[type] = round[index + 1] or round[1]
	end
end
for _, row in ipairs(starts) do
	into[row[1]] = row[2]
end

local types = {}
for type in pairs(into) do
	types[#types + 1] = type
end

on.use({
	type = types,
	run = function(use)
		local type = use.item:type()
		if voices[type] then
			use.player:say(voices[type], use.item:position())
		end
		use.item:become(into[type])
	end,
})
