-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Kilmaresh: the treason of the Ambassador, the midnight rituals and the tasks
-- of Alyxo. The crypt of the ogres is in `kilmaresh_crypt.lua`, the fights in
-- `scripts/fights/kilmaresh.lua` and what is said in the files of the NPCs.
-- ASSUMED(15.40): how long a web takes to grow back, how long it holds who
-- cuts it, and that who has no errand cannot gather anything.
local findings, hunts = include("quests/findings"), include("quests/hunts")
local passages, tools = include("quests/passages"), include("tools/quests")
local places = include("quests/places")
local at = world.position
local QUEST = "U12_20.KilmareshQuest."

---------------------------------------------------------- the Ambassador's house

local INVESTIGATING = QUEST .. "Second.Investigating"

for unique_id, clue in pairs({
	[40029] = { 1, "You examine the scrolls carefully. Those are orders from Rathleton for the Ambassador. No sign of treason here." },
	[40030] = { 2, "Documents were burnt here recently. Only a part of one scroll still lies in front of the chimney, but it's too sooted to read." },
	[40031] = { 3, "Paper scraps lie scattered on the floor. It takes some time to put them back together. But it's only a badly written poem." },
}) do
	findings.add({
		unique_id = unique_id,
		quest = INVESTIGATING, from = clue[1],
		found = clue[2],
		empty = "There is nothing more to learn here.",
	})
end

on.step_in({
	action_id = 50307,
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(INVESTIGATING) == 4 then
			player:set_quest(INVESTIGATING, 5)
			player:message("You find nothing in the Ambassador's house. If he's in fact a traitor he got rid of any evidence that could incriminate him.")
		end
	end,
})

------------------------------------------------------------ the travel of the mind

local MEMORIES, SHARDS_SEEN = QUEST .. "Fifth.Memories", QUEST .. "Fifth.MemoriesShards"
local HALLUCINOGEN, CHARGED_RING, RING_SLOT = 31350, 31306, 9
local temple = world.region({ areas = { { 33857, 31526, 33873, 31540, 7 } } })
local BRAIN = { at(33913, 31653, 9), at(33921, 31650, 9) }

on.use({
	type = HALLUCINOGEN,
	run = function(use)
		local player = use.player
		local ring = player:worn(RING_SLOT)
		if not ring or ring:type() ~= CHARGED_RING or not temple:contains(player:position()) then
			return player:refuse("Sorry, not possible.")
		elseif use.item:remove(1) then
			player:teleport(BRAIN[math.random(#BRAIN)])
			world.effect(player:position(), "energy area")
			player:message("You feel shaky and dizzy, the world turns dark around you. Then your sight clears again - and you are somewhere else.")
		end
	end,
})

for unique_id, side in pairs({ [57505] = { at(33936, 31648, 9), "right" }, [57506] = { at(33899, 31644, 9), "left" } }) do
	passages.open({
		unique_id = unique_id,
		to = side[1], effect = "energy area",
		passed = function(player)
			player:message(("You were moved to the %s brain side."):format(side[2]))
		end,
	})
end

local ENLIGHTENER = 57507
local SHARDS = { [31354] = 1, [31355] = 2, [31356] = 4 } -- the bit of each
local VISIONS = {
	"The Ambassador tells another dignitary: Rathleton must never be surpassed! I will procure that the Empire falters!",
	"Through a dimensional gate you can see the Ambassador of Rathleton wearing a cloak with a black sphinx on it.",
	"Through a dimensional gate you can see the Ambassador of Rathleton talking to Fafnar cultists in a quite familiar way. The Ambassador is a traitor!",
}

on.use({
	type = { 31354, 31355, 31356 },
	run = function(use)
		local player, bit_of = use.player, SHARDS[use.item:type()]
		if not use.target or not use.target:is_item() or use.target:unique_id() ~= ENLIGHTENER then
			return false
		end
		local step, seen = player:quest(MEMORIES), math.max(0, player:quest(SHARDS_SEEN))
		if not VISIONS[step] or bit.band(seen, bit_of) ~= 0 then
			return player:refuse("Sorry, not possible.")
		end
		player:say(VISIONS[step])
		player:set_quest(MEMORIES, step + 1)
		player:set_quest(SHARDS_SEEN, seen + bit_of)
		world.effect(use.at, "energy area")
	end,
})

-- The fields of energy make one forget.
on.step_in({
	action_id = 40004,
	run = function(step)
		local player, carried = step.creature, {}
		if not player:is_player() then
			return
		end
		for kind in pairs(SHARDS) do
			if player:carries(kind) > 0 then
				carried[#carried + 1] = kind
			end
		end
		if #carried > 0 then
			player:take(carried[math.random(#carried)])
		end
	end,
})

------------------------------------------------------------------ the four masks

local STAGE, FOUND = QUEST .. "Sixth.Favor", QUEST .. "Sixth.FourMasks"
-- The favor counts the masks found: from this on, none is missing.
local ALL_FOUND = 5

-- Each has a bit among those found.
local function lacks(player, mask)
	local stage = player:quest(STAGE)
	return stage >= 1 and stage < ALL_FOUND and bit.band(math.max(0, player:quest(FOUND)), mask) == 0
end

local function count_mask(player, mask, name)
	player:set_quest(FOUND, math.max(0, player:quest(FOUND)) + mask)
	player:set_quest(STAGE, player:quest(STAGE) + 1)
	player:set_quest(QUEST .. "Sixth." .. name, 1)
end

for unique_id, mask in pairs({
	[40033] = { 1, "GryphonMask", 31369, "You have found a gryphon mask.", "The gryphon nest is empty." },
	[40034] = { 2, "SilverMask", 31370, "You have found a silver mask.", "This palm is empty." },
	[40035] = { 8, "MirrorMask", 31372, "You have found a mirror mask.", "The sarcophagus is empty." },
}) do
	findings.add({
		unique_id = unique_id,
		may = function(player)
			return lacks(player, mask[1])
		end,
		gives = { { mask[3], 1 } },
		found = mask[4],
		empty = mask[5],
		taken = function(player)
			count_mask(player, mask[1], mask[2])
		end,
	})
end

-- A small emerald completes the ankh mosaic in the library of Issavi.
local IVORY, SMALL_EMERALD, MOSAIC, IVORY_MASK = 4, 3032, 31269, 31371

tools.want("gem", {
	position = at(33879, 31490, 6),
	run = function(use, mosaic)
		local player = use.player
		if use.item:type() ~= SMALL_EMERALD or not mosaic or mosaic:type() ~= MOSAIC or not lacks(player, IVORY) then
			return false
		elseif not use.item:remove(1) then
			return
		end
		count_mask(player, IVORY, "IvoryMask")
		player:hand(IVORY_MASK)
		player:message("You hear a *click*. You can now lift the floor tile and discover a secret compartment. A mask made of ivory lies in it.")
	end,
})

-------------------------------------------------------- the statues of the cult

local BLESSED = QUEST .. "Sixth.BlessedStatues"
local SCEPTRE = 31414
local STATUES = {
	[40036] = 1, [40037] = 2, [40038] = 4, [40039] = 8, [40040] = 16,
}

on.use({
	type = SCEPTRE,
	run = function(use)
		local player = use.player
		local statue = use.target and use.target:is_item() and STATUES[use.target:unique_id()]
		if not statue then
			return false
		end
		local blessed = math.max(0, player:quest(BLESSED))
		if player:quest(STAGE) < ALL_FOUND then
			return player:message("The enchantment is still too strong.")
		elseif bit.band(blessed, statue) ~= 0 then
			return player:message("You already blessed this statue.")
		end
		player:set_quest(BLESSED, blessed + statue)
		player:set_quest(STAGE, player:quest(STAGE) + 1)
		world.effect(use.at, "holy area")
		player:message("You bless the statue.")
	end,
})

--------------------------------------------------------------- the ingredients

local RITUAL = QUEST .. "Set.Ritual"

for name, tool in pairs({
	Scissors = { { at(33872, 31446, 8), at(33873, 31446, 8) }, 31327, "You have found ritual scissors.", "The sarcophagus is empty." },
	Peeler = { { at(33896, 31477, 7) }, 31328, "You have found a bark peeler.", "The crate is empty." },
}) do
	for _, position in ipairs(tool[1]) do
		findings.add({
			position = position,
			quest = QUEST .. "Tools." .. name,
			may = function(player)
				return player:quest(RITUAL) >= 1
			end,
			gives = { { tool[2], 1 } },
			found = tool[3],
			empty = tool[4],
		})
	end
end

local GATHERING = 2 -- who took the list of ingredients
local WEB_GROWS_IN, WEB_HOLDS_FOR = 15 * 60, 5
local cut_webs = {} -- when each piece may be cut again, by its place

local webs = {}
for kind = 12747, 12781 do
	if kind < 12763 or kind > 12764 then
		webs[#webs + 1] = kind
	end
end

-- Cuts a piece of the web, unless someone just did.
local function cut_web(player, place)
	local key = ("%d %d %d"):format(place.x, place.y, place.z)
	if (cut_webs[key] or 0) > time() then
		player:refuse("The web has to grow back first.")
		return false
	end
	cut_webs[key] = time() + WEB_GROWS_IN
	player:afflict("roots", WEB_HOLDS_FOR)
	return true
end

-- The enchantment of the pick is good for some stones and then has to rest.
local PICK_STONES, PICK_RESTS = 3, 5 * 60
local STONES_CUT, RESTED_AT = "kilmaresh.pick.stones", "kilmaresh.pick.rested"

local function quarry(player)
	local cut, rested = player:data(STONES_CUT) or 0, player:data(RESTED_AT) or 0
	if rested > time() then
		player:message("The enchantment of the pick is exhausted. Give it some time.")
		return false
	elseif cut >= PICK_STONES then
		cut = 0
	end
	cut = cut + 1
	player:set_data(STONES_CUT, cut)
	if cut == PICK_STONES then
		player:set_data(RESTED_AT, time() + PICK_RESTS)
	end
	return true
end

local veined = { 30446, 30447 }
for kind = 30434, 30443 do
	veined[#veined + 1] = kind
end

-- tool -> { used on, errand, what it gives, what is read, may(player, place) }
for tool, uses in pairs({
	[31327] = { -- ritual scissors
		{ { 30426 }, "Eighth.Yonan", 31325, "You are cutting some veldt flowers." },
		{ { 30422 }, "Eighth.Shimun", 31336, "You are cutting some snake maw." },
		{ { 30427 }, "Eighth.Tefrit", 31330, "You are cutting some desert rose blossoms." },
		{ webs, "Eighth.Tefrit", 31339, "You are gathering some spiderweb cloud shreds. But you become entangled.", cut_web },
	},
	[31328] = { { { 31375, 31376 }, "Eighth.Tefrit", 31329, "You are peeling a piece of bark off the palm tree." } }, -- bark peeler
	[31334] = { -- hand auger
		{ { 22298, 22299, 31377, 31378 }, "Eighth.Narsai", 31335, "You are gathering some cactus milk." },
	},
	[31613] = { { veined, "Eighth.Yonan", 31333, "You are quarrying some tagralt.", quarry } }, -- enchanted pick
	[31331] = { -- empty honey glass, filled only once
		{
			{ 31375, 31376 }, "Eighth.Narsai", 31332,
			"You are gently squeezing some of the honey palm blossoms and golden honey is dripping into the glass.",
			fills = true,
		},
	},
}) do
	local by_target = {}
	for _, one in ipairs(uses) do
		for _, kind in ipairs(one[1]) do
			by_target[kind] = one
		end
	end
	on.use({
		type = tool,
		run = function(use)
			local player = use.player
			local one = use.target and use.target:is_item() and by_target[use.target:type()]
			if not one then
				return false
			elseif player:quest(QUEST .. one[2]) ~= GATHERING then
				return player:refuse("Sorry, not possible.")
			elseif one[5] and not one[5](player, use.at) then
				return
			elseif one.fills and not use.item:remove(1) then
				return
			end
			player:hand(one[3])
			player:message(one[4])
		end,
	})
end

---------------------------------------------------------- the midnight pilgrimage

local OWL, BLEEDS, BASIN = QUEST .. "Nine.Owl", QUEST .. "Tem.Bleeds", QUEST .. "Eleven.Basin"
local GOANNA = QUEST .. "Omens.Goanna"
local owl_tree = at(33817, 31458, 7)
local SYMBOL = 31431 -- symbol of sun and sea

for dx = -2, 2 do
	for dy = -2, 2 do
		on.step_in({
			position = owl_tree:offset(dx, dy),
			run = function(step)
				local player = step.creature
				if player:is_player() and player:quest(OWL) == 1 then
					player:set_quest(OWL, 2)
					player:message("You discover an owl resting in a tree. That's special, because you have never seen an owl in all of Kilmaresh.")
				end
			end,
		})
	end
end

local function on_pilgrimage(player)
	return player:quest(OWL) >= 1
end

findings.add({
	position = at(33862, 31616, 7),
	quest = BLEEDS, may = on_pilgrimage,
	found = "You discover an arrow sticking in a tree. Mysteriously, fresh blood is trickling from the spot where the arrow hit the trunk.",
	empty = "The arrow is still sticking in the tree.",
})

findings.add({
	position = at(33865, 31442, 9),
	quest = BASIN, may = on_pilgrimage,
	gives = { { SYMBOL, 1 } },
	found = "You find a golden symbol at the bottom of the blood-filled basin.",
	empty = "The basin is filled with blood.",
})

hunts.each({
	monster = "Sun-Marked Goanna",
	run = function(player)
		if on_pilgrimage(player) and player:quest(GOANNA) == 0 then
			player:set_quest(GOANNA, 1)
			player:message("The hide of this goanna bears the symbol of the sun.")
		end
	end,
})

------------------------------------------------------------- the tasks of Alyxo

for boss, name in pairs({ Bragrumol = "Bragrumol", Mozradek = "Mozradek", Xogixath = "Xogixath" }) do
	hunts.advance({ monster = boss, quest = QUEST .. "Twelve." .. name, from = 1, to = 2 })
end

local CULTISTS = QUEST .. "Thirteen.Fafnar"
-- One is where the count begins.
local CULTISTS_ASKED = 300

hunts.each({
	monster = { "Priestess of the Wild Sun", "Burning Gladiator" },
	party = true,
	run = function(player)
		local slain = player:quest(CULTISTS)
		if slain < 1 or slain > CULTISTS_ASKED then
			return
		end
		player:set_quest(CULTISTS, slain + 1)
		if slain == CULTISTS_ASKED then
			player:message("You have slain enough cultists of Fafnar. Alyxo will be pleased.")
		elseif slain % 25 == 0 then
			player:message(("You have slain %d of %d cultists of Fafnar."):format(slain, CULTISTS_ASKED))
		end
	end,
})

-- The lyre is behind a door that Moe left open.
local LYRE = QUEST .. "Thirteen.Lyre"
local MOES_DOOR, moes_door = 46990, at(33793, 31474, 9)

on.startup(function()
	local door = places.find(9558, moes_door)
	if door then
		door:set_attribute("action_id", MOES_DOOR)
	end
end)

include("doorway").guard(MOES_DOOR, {
	{
		moes_door,
		function(player)
			return player:quest(LYRE) >= 2 or player:position().y < moes_door.y
		end,
		"The door is locked.",
	},
})

findings.add({
	position = at(33792, 31472, 9),
	quest = LYRE, from = 2, to = 3,
	gives = { { 31447, 1 } },
	found = "You have found an ivory lyre.",
	empty = "The bag is empty.",
})
