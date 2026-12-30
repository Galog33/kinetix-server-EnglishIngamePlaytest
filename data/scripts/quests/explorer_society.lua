-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Explorer Society. Every mission is a step of the same count, and most
-- are kept twice: by the mission and by the quest.
local quests, findings, passages = include("tools/quests"), include("quests/findings"), include("quests/passages")
local at = world.position

local SOCIETY = "U7_6.ExplorerSociety."
local QUESTLINE = SOCIETY .. "QuestLine"

local function is_at(player, mission, step)
	return player:quest(SOCIETY .. mission) == step and player:quest(QUESTLINE) == step
end

local function advance(player, mission, step, place)
	player:set_quest(SOCIETY .. mission, step)
	player:set_quest(QUESTLINE, step)
	world.effect(place, "blue magic")
end

------------------------------------------------------- something to be found

-- `joined` is the step of the quest, which stays behind for some of them.
for _, it in ipairs({
	{ at(32598, 31934, 15), "JoiningTheExplorers", 1, 3, joined = 3, gives = 4834, name = "a family brooch" },
	{ at(32957, 32834, 8), "TheLizardUrn", 27, 28, joined = 27, gives = 4847, name = "a funeral urn" },
	{ at(33308, 32279, 12), "TheBonelordSecret", 30, 31, joined = 30, gives = 173, name = "a wrinkled parchment" },
	{ at(32967, 31719, 2), "TheOrcPowder", 33, 34, joined = 33, gives = 13974, name = "a strange powder" },
	{ at(32704, 31605, 14), "TheElvenPoetry", 36, 37, joined = 36, gives = 4844, name = "an elven poetry book" },
	{ at(33152, 31640, 11), "TheMemoryStone", 39, 40, joined = 39, gives = 4841, name = "a memory stone" },
	{ at(32259, 31949, 14), "TheSpectralDress", 48, 49, joined = 48, gives = 4836, name = "a spectral dress" },
	{ at(31937, 32771, 13), "CalassaQuest", 1, 2, gives = 21378, name = "a damaged logbook" },
}) do
	findings.add({
		position = it[1],
		quest = SOCIETY .. it[2], from = it[3], to = it[4],
		gives = { { it.gives, 1 } },
		found = ("You have found %s."):format(it.name),
		empty = "It is empty.",
		taken = function(player)
			if it.joined then
				player:set_quest(QUESTLINE, it.joined)
			end
		end,
	})
end

-- A tooth of the frozen dragon.
local FROZEN = "TheIslandofDragons"

findings.add({
	position = at(32321, 31455, 9),
	may = function(player)
		return is_at(player, FROZEN, 57)
	end,
	gives = { { 7314, 1 } },
	taken = function(player)
		advance(player, FROZEN, 58, at(32321, 31455, 9))
	end,
})

------------------------------------------- something to be collected in a jar

for _, plant in ipairs({
	{ 3874, step = 18, sample = 4868 },
	{ 3885, step = 21, sample = 4869 },
	{ 3878, step = 24, sample = 4870 },
}) do
	quests.want("botanist's container", {
		type = plant[1],
		run = function(use, _, tile)
			local player = use.player
			if not is_at(player, "ThePlantCollection", plant.step) or not use.item:become(plant.sample) then
				return false
			end
			advance(player, "ThePlantCollection", plant.step + 1, tile.position)
		end,
	})
end

local butterflies = {
	[4992] = { step = 9, sample = 4864 },
	[4993] = { step = 12, sample = 4865 },
	[4991] = { step = 15, sample = 4866 },
}

-- What a tool of the society is used on, by type or by place.
local function use_on(tool, run)
	on.use({
		type = tool,
		run = function(use)
			if not use.target or not use.target:is_item() then
				return false
			end
			return run(use, use.player, use.target)
		end,
	})
end

use_on(4863, function(use, player, target)
	local wanted = butterflies[target:type()]
	if not wanted or not is_at(player, "TheButterflyHunt", wanted.step) or not target:remove() then
		return false
	end
	use.item:become(wanted.sample)
	advance(player, "TheButterflyHunt", wanted.step + 1, use.at)
end)

local ICICLE = 4994
use_on(4872, function(use, player, target)
	if target:type() ~= ICICLE or not is_at(player, "TheIceDelivery", 6) then
		return false
	end
	findings.take(player, {
		gives = { { 4837, 1 } },
		taken = function()
			advance(player, "TheIceDelivery", 7, use.at)
		end,
	})
end)

local runes = at(32754, 32559, 9)
use_on(4842, function(use, player)
	if use.at ~= runes or not is_at(player, "TheRuneWritings", 42) or not use.item:become(4843) then
		return false
	end
	advance(player, "TheRuneWritings", 43, runes)
end)

local music = at(32078, 31217, 7)
use_on(7242, function(use, player)
	if use.at ~= music or not is_at(player, "TheIceMusic", 60) or not use.item:become(7315) then
		return false
	end
	advance(player, "TheIceMusic", 61, music)
	player:say("You recorded the ice music.")
end)

--------------------------------------------------------- the astral portals

local port_hope, northport = at(32665, 32736, 6), at(32497, 31622, 6)

-- The spectral stone goes to both, first to that of who gave the mission.
local routes = { { port_hope, northport }, { northport, port_hope } }

use_on(4840, function(use, player)
	local route = routes[player:quest(SOCIETY .. "SpectralStone")]
	for number, portal in ipairs(route or {}) do
		if use.at == portal and is_at(player, "TheSpectralStone", 52 + number) then
			if number == #route and not use.item:remove(1) then
				return false
			end
			advance(player, "TheSpectralStone", 53 + number, portal)
			return
		end
	end
	return false
end)

-- Each trip costs an orichalcum pearl.
local PEARL = 5021

for _, portal in ipairs({
	{ port_hope, to = at(32498, 31622, 6), mission = "TheAstralPortals", from = 56 },
	{ northport, to = at(32665, 32735, 6), mission = "TheAstralPortals", from = 56 },
	{ at(32358, 32807, 6), to = at(32320, 31137, 6), mission = "TheIceMusic", from = 62 },
	{ at(32321, 31137, 6), to = at(32359, 32807, 6), mission = "TheIceMusic", from = 62 },
}) do
	passages.open({
		position = portal[1],
		to = portal.to,
		may = function(player)
			return player:quest(SOCIETY .. portal.mission) >= portal.from
				and player:quest(QUESTLINE) >= portal.from
				and player:carries(PEARL) >= 1
				and player:take(PEARL, 1)
		end,
	})
end

------------------------------------------------------------------- Calassa

local HEAD, helmets = 1, { [5460] = true, [11585] = true, [13995] = true }

-- Calassa, from the ship of the captain, and the Frozen Trench, from the one
-- of the hunters at Tyrsung.
for _, dive in ipairs({
	{ { at(31914, 32716, 6), at(31915, 32716, 6) }, to = at(31914, 32713, 12), says = "You enter the realm of Calassa." },
	-- ASSUMED(15.40): where in the trench one arrives.
	{ { at(32365, 31372, 6), at(32366, 31372, 6) }, to = at(32366, 31375, 11) },
}) do
	passages.open({
		position = dive[1],
		to = dive.to,
		effect = "water splash",
		may = function(player)
			local helmet = player:worn(HEAD)
			return helmet ~= nil and helmets[helmet:type()] == true,
				"You must wear an underwater exploration helmet in order to dive."
		end,
		passed = function(player)
			if dive.says then
				player:message(dive.says)
			end
		end,
	})
end

-- ASSUMED(15.40): the light in the trench takes back up to the ship.
passages.open({ position = at(32367, 31374, 11), to = at(32366, 31370, 6), effect = "water splash" })

------------------------------------------------------------- the ectoplasm

local CONTAINER, ECTOPLASM, DEAD_GHOST = 4852, 4853, 4094

quests.use_on(CONTAINER, {
	type = DEAD_GHOST,
	run = function(use, ghost)
		local player = use.player
		if player:quest(SOCIETY .. "TheEctoplasm") ~= 45 or player:quest(QUESTLINE) ~= 45 then
			return false
		end
		player:set_quest(SOCIETY .. "TheEctoplasm", 46)
		player:set_quest(QUESTLINE, 46)
		use.item:become(ECTOPLASM)
		world.effect(use.at, "blue magic")
		ghost:remove()
	end,
})

------------------------------------------------------------ the frozen trench

local trench = include("quests/frozen_trench")

on.step_in({
	position = world.position(32358, 31393, 12),
	run = function(step)
		if step.creature:is_player() and trench.find(step.creature) then
			-- ASSUMED(15.40): the words.
			step.creature:message("You have found a frozen human. You should report this to Lurik.")
		end
	end,
})
