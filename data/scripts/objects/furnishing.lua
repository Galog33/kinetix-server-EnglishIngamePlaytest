-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Carpets, balloons and small trees, which are put up and packed again only
-- inside a house.
local items = include("items")

local MOST_CARPETS = 3 -- on each tile (tibia.com, December 2019)

-- As it is carried, and as it lies there.
local carpets = {
	{ 22737, 22736 }, -- rift carpet
	{ 23431, 23453 }, -- yalaharian carpet
	{ 23432, 23454 }, -- white fur carpet
	{ 23433, 23455 }, -- bamboo mat
	{ 23536, 23537 }, -- void carpet
	{ 23707, 23715 }, -- crimson carpet
	{ 23710, 23716 }, -- azure carpet
	{ 23711, 23717 }, -- emerald carpet
	{ 23712, 23718 }, -- light parquet
	{ 23713, 23719 }, -- dark parquet
	{ 23714, 23720 }, -- marble floor
	{ 24416, 24424 }, -- colourful carpet
	{ 24417, 24425 }, -- flowery carpet
	{ 24418, 24426 }, -- striped carpet
	{ 24419, 24427 }, -- fur carpet
	{ 24420, 24428 }, -- diamond carpet
	{ 24421, 24429 }, -- patterned carpet
	{ 24422, 24430 }, -- night sky carpet
	{ 24423, 24431 }, -- star carpet
	{ 26114, 26115 }, -- verdant carpet
	{ 26116, 26117 }, -- shaggy carpet
	{ 26118, 26119 }, -- mystic carpet
	{ 26120, 26121 }, -- stone tiles
	{ 26123, 26122 }, -- wooden planks
	{ 26151, 26150 }, -- wheat carpet
	{ 26152, 26153 }, -- crested carpet
	{ 26154, 26155 }, -- decorated carpet
	{ 31466, 31468 }, -- tournament carpet
	{ 31467, 31469 }, -- sublime tournament carpet
	{ 35887, 35888 }, -- lilac carpet
	{ 35889, 35890 }, -- colourful pom-pom carpet
	{ 35891, 35892 }, -- natural pom-pom carpet
	{ 35893, 35894 }, -- owin rug
	{ 35895, 35896 }, -- midnight panther rug
	{ 35897, 35898 }, -- moon carpet
	{ 35899, 35900 }, -- romantic carpet
	{ 35941, 35942 }, -- grandiose carpet
	{ 36838, 36496 }, -- eldritch carpet
	{ 36951, 36939 }, { 36952, 36941 }, { 36953, 36943 }, { 36954, 36945 }, -- cloth fragment
	{ 36955, 36947 }, { 36956, 36949 }, -- cloth fragment
	{ 37019, 37020 }, -- grass
	{ 37354, 37353 }, -- dragon lord carpet
	{ 37357, 37355 }, -- dragon carpet
	{ 37358, 37356 }, -- elemental carpet
	{ 37360, 37359 }, -- Morgaroth carpet
	{ 37362, 37361 }, -- Ghazbaran carpet
	{ 37364, 37363 }, -- Orshabaal carpet
	{ 37366, 37365 }, -- red cake carpet
	{ 37374, 37367 }, -- orange cake carpet
	{ 37375, 37368 }, -- yellow cake carpet
	{ 37376, 37369 }, -- green cake carpet
	{ 37377, 37370 }, -- sky cake carpet
	{ 37378, 37371 }, -- blue cake carpet
	{ 37379, 37372 }, -- purple cake carpet
	{ 37380, 37373 }, -- pink cake carpet
	{ 37382, 37381 }, -- red Tibia carpet
	{ 37390, 37383 }, -- orange Tibia carpet
	{ 37391, 37384 }, -- yellow Tibia carpet
	{ 37392, 37385 }, -- green Tibia carpet
	{ 37393, 37386 }, -- sky Tibia carpet
	{ 37394, 37387 }, -- blue Tibia carpet
	{ 37395, 37388 }, -- purple Tibia carpet
	{ 37396, 37389 }, -- pink Tibia carpet
	{ 37763, 37764 }, { 37765, 37766 }, { 37767, 37768 }, { 37769, 37770 }, -- Zaoan bamboo tiles
	{ 37771, 37772 }, { 37773, 37774 }, -- Zaoan bamboo tiles
	{ 39797, 39798 }, -- flowery grass
	{ 42336, 42337 }, -- opulent wooden floor
	{ 42338, 42339 }, -- opulent floor intarsia
	{ 42340, 42341 }, -- opulent carpet
}
local balloons = {
	{ 37471, 37414 }, -- blue balloon
	{ 37472, 37416 }, -- green balloon
	{ 37491, 37417 }, -- orange balloon
	{ 37496, 37418 }, -- pink balloon
	{ 37497, 37419 }, -- purple balloon
	{ 37498, 37420 }, -- red balloon
	{ 37499, 37421 }, -- teal balloon
	{ 37500, 37422 }, -- yellow balloon
	{ 37501, 37423 }, -- colourful balloons
	{ 37502, 37424 }, -- bonelord balloon
	{ 37503, 37425 }, -- cyclops balloon
	{ 37504, 37426 }, -- cyclops head balloon
	{ 37505, 37427 }, -- dwarf balloon
	{ 37506, 37428 }, -- hydra balloon
	{ 37507, 37429 }, -- orc balloon
	{ 37508, 37430 }, -- orc head balloon
	{ 37509, 37431 }, -- Tibianus balloon
	{ 37510, 37432 }, -- Eloise balloon
	{ 37511, 37433 }, -- rotworm balloon
	{ 37512, 37434 }, -- rotworm head balloon
	{ 37513, 37435 }, -- yellow 25 years balloon
	{ 37514, 37436 }, -- red 25 years balloon
	{ 37515, 37437 }, -- teal 25 years balloon
	{ 37516, 37438 }, -- green 25 years balloon
	{ 37517, 37439 }, -- orange 25 years balloon
	{ 37518, 37440 }, -- pink 25 years balloon
	{ 39669, 39681 }, -- purple 25 years balloon
	{ 39670, 39682 }, -- blue 25 years balloon
	{ 39671, 39683 }, -- balloon no.0
	{ 39672, 39684 }, -- balloon no.1
	{ 39673, 39685 }, -- balloon no.2
	{ 39674, 39686 }, -- balloon no.3
	{ 39675, 39687 }, -- balloon no.4
	{ 39676, 39688 }, -- balloon no.5
	{ 39677, 39689 }, -- balloon no.6
	{ 39678, 39690 }, -- balloon no.7
	{ 39679, 39691 }, -- balloon no.8
	{ 39680, 39692 }, -- balloon no.9
}
-- Crowns, and the magical trees they turn into.
local trees = {
	{ 26187, 26191 }, -- leaf crown
	{ 26188, 26192 }, -- iron crown
	{ 26189, 26193 }, -- incandescent crown
	{ 26190, 26194 }, -- reflecting crown
	{ 50313, 50314 }, -- sensing crown
}
-- What the carpets of artefacts show turns back into the cloth by itself, or
-- when it is used.
local artefacts = {
	{ 36940, 36939 }, -- the sylvan sapling carpet
	{ 36942, 36941 }, -- the spatial almanach carpet
	{ 36944, 36943 }, -- the book of death carpet
	{ 36946, 36945 }, -- the supreme cube carpet
	{ 36948, 36947 }, -- the ring of ending carpet
	{ 36950, 36949 }, -- the cobra amulet carpet
}

local into, spread, types = {}, {}, {}
local function add(type, other)
	into[type], types[#types + 1] = other, type
end
for _, row in ipairs(carpets) do
	add(row[1], row[2])
	add(row[2], row[1])
	spread[row[2]] = true
end
for _, row in ipairs(artefacts) do
	add(row[1], row[2])
	spread[row[1]] = true
end
for _, list in ipairs({ balloons, trees }) do
	for _, row in ipairs(list) do
		add(row[1], row[2])
		add(row[2], row[1])
	end
end

on.use({
	type = types,
	run = function(use)
		local tile, other = items.tile_below(use.item), into[use.item:type()]
		if not tile or not tile:is_house() then
			return use.player:refuse("You may use this only inside a house.")
		end
		if spread[other] and not spread[use.item:type()] then
			local laid = 0
			for _, type in ipairs(tile:types()) do
				laid = laid + (spread[type] and 1 or 0)
			end
			if laid >= MOST_CARPETS then
				return use.player:refuse("Sorry, not possible.")
			end
		end
		-- Only one of a pile is put up.
		if use.item:count() <= 1 then
			use.item:become(other)
		elseif world.create(other, 1, tile.position) then
			use.item:remove(1)
		end
	end,
})
