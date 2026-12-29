-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bewitched: the brew of the witches, and the favour that Minzy trades. The
-- cauldron is in scripts/events/bewitched.lua.
local world_quest, gathering = include("events/world_quest"), include("events/gathering")
local rules = system("events/parties").bewitched

local bewitched = {}

local PHASE = 8 * 60 * 60 -- seconds
local PHASES = 12 -- four days
bewitched.EACH, bewitched.RAVEN_COST = rules.each, rules.raven

-- { item, name, favour points }. The first one is always the lump of dirt.
local INGREDIENTS = {
	{ 9692, "lump of dirt", 5 }, { 11539, "goblin ear", 5 }, { 8031, "spider fangs", 5 },
	{ 5894, "bat wing", 10 }, { 10301, "centipede leg", 10 }, { 9651, "scorpion tail", 10 }, { 17461, "marsh stalker beak", 10 },
	{ 11472, "minotaur horn", 15 }, { 10281, "tarantula egg", 15 }, { 10315, "sulphurous stone", 15 }, { 18925, "lancet", 15 },
	{ 11512, "small flask of eyedrops", 15 },
}
local WOOD_FAVOUR, BEWITCHER = 1, 750

-- { name, item, favour points }, the longer names first: "mana" is in others.
bewitched.potions = {
	{ "distilled ultimate mana", 53164, 56 }, { "distilled superior mana", 53163, 29 }, { "superior mana", 53162, 19 },
	{ "ultimate mana", 23373, 37 }, { "great mana", 238, 12 }, { "strong mana", 237, 8 }, { "mana", 268, 5 },
	{ "supreme health", 23375, 51 }, { "ultimate health", 7643, 31 }, { "great health", 239, 19 },
	{ "strong health", 236, 10 }, { "health", 266, 5 }, { "ultimate spirit", 23374, 35 }, { "great spirit", 7642, 19 },
}
bewitched.ravens = { white = 30373, grey = 30372, black = 30371 }

bewitched.quest = world_quest.new("bewitched", {
	event = "Bewitched", needed = PHASES, days = rules.days, experience = { percent = rules.experience },
})
local quest = bewitched.quest

----------------------------------------------------------------- the cauldron

-- From 1 on, or nothing when the witches are done.
function bewitched.phase()
	local phase = quest.is_on and math.floor((time() - quest:get("began")) / PHASE) + 1
	return phase and phase <= PHASES and phase or nil
end

function bewitched.begin()
	quest:set("began", time())
	for phase = 1, PHASES do
		quest:set("ingredient." .. phase, phase == 1 and 1 or math.random(#INGREDIENTS))
		quest:set("brewed." .. phase, 0)
	end
end

-- What is asked for in a phase, and how much of it is in the cauldron.
function bewitched.wanted(phase)
	local ingredient = INGREDIENTS[quest:get("ingredient." .. phase)]
	return { item = ingredient[1], name = ingredient[2], favour = ingredient[3], brewed = quest:get("brewed." .. phase) }
end

---------------------------------------------------------------- the favour

function bewitched.favour(player)
	return quest:total(player, "favour")
end

local function favour(player, points)
	quest:add_total(player, "favour", points)
	if quest:add_total(player, "earned", points) >= BEWITCHER then
		player:achieve("Bewitcher")
	end
	player:achieve("I Did My Part")
end

local function award(player, total, honours)
	for _, honour in ipairs(honours) do
		if total >= honour[1] then
			player:achieve(honour[2])
		end
	end
end

-- Puts up to `count` of an item in the cauldron. Returns how many it took.
function bewitched.brew(player, item, count)
	local phase = bewitched.phase()
	local wanted = phase and bewitched.wanted(phase)
	if not wanted or wanted.item ~= item then
		return 0
	end
	local taken = math.min(count, rules.each - wanted.brewed)
	if taken <= 0 then
		return 0
	end
	quest:set("brewed." .. phase, wanted.brewed + taken)
	favour(player, taken * wanted.favour)
	award(player, quest:add_total(player, "ingredients", taken), {
		{ 1, "Witches Lil' Helper" }, { 50, "Banebringers' Bane" }, { 500, "Honorary Witch" },
	})
	if wanted.brewed + taken >= rules.each then
		quest:add(1)
		gathering.announce(("The witches have enough of the %s for their brew."):format(wanted.name))
	end
	return taken
end

function bewitched.burn(player)
	favour(player, WOOD_FAVOUR)
	award(player, quest:add_total(player, "wood", 1), { { 1, "Fire Lighter" }, { 100, "Fire Devil" }, { 500, "Pyromaniac" } })
end

-- Trades favour for items, all or nothing. Tells what Minzy says.
local function trade(player, item, count, cost)
	if bewitched.favour(player) < cost then
		return "You do not have enough favour for that."
	elseif not player:give(item, count) then
		return "You have no room for that."
	end
	quest:add_total(player, "favour", -cost)
end

function bewitched.trade_potions(player, potion, amount)
	return trade(player, potion[2], amount, potion[3] * amount) or "Here you are, dear."
end

function bewitched.trade_raven(player, color)
	local year = date("*t", time()).year
	if quest:total(player, "raven") == year then
		return "Only one raven each year, dear."
	end
	local refused = trade(player, bewitched.ravens[color], 1, rules.raven)
	if refused then
		return refused
	end
	quest:set_total(player, "raven", year)
	return "Take good care of it, dear."
end

return bewitched
