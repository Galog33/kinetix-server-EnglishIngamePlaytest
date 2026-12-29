-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Colours of Magic, as the wiki tells: creatures drop envelopes with one of
-- three powders. A player uses it on itself, once, and the rest on somebody of
-- another colour, and follows the wizard of the two colours mixed. The one with
-- the most followers rewards the world for a week.
-- ASSUMED(15.40): the chances, which creatures fight with spells (only the ice
-- witch and the draken spellweaver are named) and the places of the fans.
local magic, gathering = include("events/colours_of_magic"), include("events/gathering")
local rules = system("events/parties").the_colours_of_magic
local quest, at = magic.quest, world.position

local ENVELOPE, LETTER = 12204, 12205
local COLORS = { "red", "yellow", "blue" }
local FANS = {
	Nathaniel = at(32954, 32054, 6), -- Venore, near the boat
	Friedolin = at(32339, 31790, 7), -- Carlin, near the depot
	Paulette = at(32399, 32215, 7), -- Thais, near the knights guild
}
local MONSTERS = {
	"Azure Frog", "Badger", "Bat", "Blue Djinn", "Bonelord", "Crystal Spider", "Dawn Bat", "Deepling Guard", "Deepling Scout",
	"Deepling Spellsinger", "Deepling Worker", "Dragon", "Dragon Hatchling", "Dragon Lord", "Elder Bonelord", "Frost Dragon",
	"Frost Dragon Hatchling", "Frost Giant", "Frost Giantess", "Frost Troll", "Ice Witch", "Island Troll", "Lizard Chosen",
	"Lizard High Guard", "Lizard Legionnaire", "Orchid Frog", "Penguin", "Polar Bear", "Quara Constrictor", "Quara Mantassin",
	"Quara Mantassin Scout", "Sandcrawler", "Squirrel", "Terror Bird", "The Bloodweb", "Thornback Tortoise", "Tortoise",
	"Winter Wolf", "Yeti",
}
local FESTIVE = { 6576, 6572, 2992, 6578 } -- fireworks rocket, party trumpet, snowball, party hat
local CASTERS = {
	"Ice Witch", "Draken Spellweaver", "Acolyte of the Cult", "Adept of the Cult", "Blood Priest", "Dark Apprentice",
	"Dark Magician", "Elf Arcanist", "Enlightened of the Cult", "Infernalist", "Lizard Dragon Priest", "Lizard Snakecharmer",
	"Minotaur Mage", "Necromancer", "Orc Shaman", "Priestess", "Warlock", "Witch",
}
local NAME = "the colours of magic"

on.use({
	type = ENVELOPE,
	run = function(use)
		local powder = magic.powders[COLORS[math.random(#COLORS)]].full
		use.player:exchange({ item = use.item, gives = { { powder, 1 }, { LETTER, 1 } } })
		world.effect(use.player:position(), "gift")
	end,
})

local function answer(player, done, text)
	if done then
		player:message(text)
	else
		player:refuse(text)
	end
	return done
end

local OVER = "The contest of the three wizards is over."
for color, powder in pairs(magic.powders) do
	on.use({
		type = powder.full,
		run = function(use)
			local player = use.player
			if not quest.is_on then
				player:refuse(OVER)
			elseif answer(player, magic.mark(player, color)) then
				use.item:become(powder.rest)
				world.effect(player:position(), "blue magic")
			end
		end,
	})
	on.use({
		type = powder.rest,
		run = function(use)
			local player, target = use.player, use.target
			if not target or not target:is_player() then
				return false
			elseif not quest.is_on then
				player:refuse(OVER)
			elseif answer(player, magic.paint(player, target, color)) then
				use.item:remove(1)
				world.effect(target:position(), "gift")
				world.effect(player:position(), "green magic")
			end
		end,
	})
end

quest:on_open(function(_, is_new)
	if is_new then
		magic.begin()
	end
	gathering.more_loot(MONSTERS, { ENVELOPE }, rules.envelope_chance)
	for name, place in pairs(FANS) do
		gathering.visitor(name, place)
	end
end)

-- What each wizard does for the world.
local rewards = {
	green = function() world.strengthen_potions(rules.potions) end,
	orange = function()
		world.favor_parties(NAME, rules.party_experience)
		gathering.more_loot(MONSTERS, FESTIVE, rules.festive_chance)
	end,
	violet = function()
		world.strengthen_potions(100, rules.potion_points)
		world.give_experience(NAME, { percent = rules.caster_experience, monsters = CASTERS })
	end,
}

quest:on_end(function()
	local winner = magic.winner()
	if winner then
		log.info(("The world has the reward of %s."):format(magic.wizards[winner].name))
		rewards[winner]()
	end
end)
quest:on_over(function()
	world.favor_parties(NAME, 0)
	world.end_experience(NAME)
end)
