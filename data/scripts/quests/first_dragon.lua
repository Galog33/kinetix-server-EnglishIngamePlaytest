-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The First Dragon: the four trials that open the lairs of its descendants,
-- what they leave to be burnt in the lava, and the chests of whoever beat it.
-- The fights are in `fights/first_dragon.lua`.
local findings, hunts = include("quests/findings"), include("quests/hunts")
local passages = include("quests/passages")
local at = world.position
local DAY = 24 * 3600
local QUEST = "U11_02.TheFirstDragon."

local function has_begun(player)
	return player:quest(QUEST .. "Questline") > 0
end

local function add(player, name)
	local value = player:quest(QUEST .. name) + 1
	player:set_quest(QUEST .. name, value)
	return value
end

------------------------------------------------ the power: two hundred dragons

local DRAGONS = 200

hunts.each({
	monster = "Dragon",
	party = true,
	run = function(player)
		if has_begun(player) and player:quest(QUEST .. "DragonCounter") < DRAGONS then
			add(player, "DragonCounter")
		end
	end,
})

------------------------------------------------- the treasure: twenty chests

local CHESTS = {
	{ at(32809, 32546, 6), 281, 1, "a giant shimmering pearl" },
	{ at(32765, 31019, 9), 3040, 2, "2 gold nuggets" },
	{ at(32046, 32894, 10), 16119, 1, "a blue crystal shard" },
	{ at(32808, 31580, 3), 16120, 1, "a violet crystal shard" },
	{ at(33260, 32228, 10), 16122, 2, "2 green crystal splinters" },
	{ at(33016, 32614, 6), 3039, 1, "a red gem" },
	{ at(33054, 32393, 10), 22193, 3, "3 onyx chips" },
	{ at(32208, 31849, 10), 3035, 3, "3 platinum coins" },
	{ at(32024, 32602, 10), 16126, 2, "2 red crystal fragments" },
	{ at(33224, 31647, 7), 3037, 1, "a yellow gem" },
	{ at(32701, 31458, 5), 3034, 3, "3 talons" },
	{ at(32647, 32091, 8), 3026, 2, "2 white pearls" },
	{ at(32577, 31896, 7), 9058, 1, "a gold ingot" },
	{ at(33676, 31753, 6), 22194, 3, "3 opals" },
	{ at(32242, 31390, 5), 3028, 2, "2 small diamonds" },
	{ at(33613, 31811, 9), 16121, 1, "a green crystal shard" },
	{ at(32873, 32900, 9), 3027, 3, "3 black pearls" },
	{ at(32171, 32974, 7), 3010, 1, "an emerald bangle" },
	{ at(32960, 31461, 3), 3038, 1, "a green gem" },
	{ at(33340, 31411, 7), 281, 1, "a giant shimmering pearl" },
}
local ALL_CHESTS = #CHESTS

for chest, treasure in ipairs(CHESTS) do
	local opened = "first_dragon.chest." .. chest
	findings.add({
		position = treasure[1],
		may = function(player) return player:data(opened) == nil end,
		gives = { { treasure[2], treasure[3] } },
		found = ("You have found %s."):format(treasure[4]),
		empty = "The chest is empty.",
		taken = function(player)
			player:set_data(opened, 1)
			if add(player, "ChestCounter") == ALL_CHESTS then
				player:achieve("Treasure Hunter")
			end
		end,
	})
end

------------------------------------------------- the life: three sacred sites

for _, site in ipairs({
	{
		name = "DesertTile", at = { at(33135, 32652, 7), at(33128, 32654, 7) },
		text = "You enter the beautiful oasis. By visiting this sacred site you're infused with the power of water bringing life to the desert.",
	},
	{
		name = "StoneSculptureTile", at = { at(32348, 31691, 7), at(32343, 31694, 7) },
		text = "You enter the circle of trees and flowers. By visiting this sacred site you're infused with the power of nature and plants.",
	},
	{
		name = "SuntowerTile",
		at = { at(32696, 31720, 7), at(32697, 31720, 7), at(32698, 31720, 7), at(32691, 31724, 7) },
		text = "You entered the suntower of Ab'dendriel. By visiting this sacred site you're infused with the power of the life-giving sun.",
	},
}) do
	on.step_in({
		position = site.at,
		run = function(step)
			local player = step.creature
			if player:is_player() and has_begun(player) and player:quest(QUEST .. site.name) == 0 then
				player:set_quest(QUEST .. site.name, 1)
				add(player, "SecretsCounter")
				player:message(site.text)
			end
		end,
	})
end

---------------------------------------- what the descendants leave, in the lava

local POOL, WORTHY = 25160, 4
local OUTSIDE, INSIDE = at(33047, 32712, 3), at(31994, 32390, 9)
local PARTS = { [24939] = "Scale", [24940] = "Tooth", [24941] = "Horn", [24942] = "Bones" }

for kind_of, part in pairs(PARTS) do
	on.use({
		type = kind_of,
		run = function(use)
			local player, target = use.player, use.target
			if not target or not target:is_item() or target:type() ~= POOL or target:position() ~= OUTSIDE then
				return false
			elseif player:quest(QUEST .. part) > 0 then
				return player:message("You already sacrificed this item to pass.")
			end
			local name = use.item:name()
			use.item:remove(1)
			player:set_quest(QUEST .. part, 1)
			world.effect(OUTSIDE, "fire area")
			local text = ("You're plunging the %s into the lava."):format(name)
			if add(player, "AccessCave") >= WORTHY then
				text = text .. " You are now worthy to enter The First Dragon's Lair. Touch the lava pool again."
			end
			player:message(text)
		end,
	})
end

for pool, to in pairs({ [OUTSIDE] = at(31994, 32391, 9), [INSIDE] = at(33047, 32713, 3) }) do
	on.use({
		position = pool,
		run = function(use)
			if use.item:type() ~= POOL then
				return false
			elseif use.player:quest(QUEST .. "AccessCave") < WORTHY then
				return use.player:message("You are not worthy to enter The First Dragon's Lair yet.")
			end
			use.player:teleport(to)
			world.effect(to, "teleport")
		end,
	})
end

------------------------------------------------------- the way to the lever

local BOSS = "The First Dragon"

-- From January 14 to February 12.
local function is_season()
	local now = date("*t")
	return now.month == 1 and now.day >= 14 or now.month == 2 and now.day <= 12
end

passages.open({
	position = at(33597, 30996, 14),
	to = at(33585, 30990, 14),
	may = function(player)
		if not is_season() then
			return false, "This teleport is only available between January 14 and February 12."
		elseif player:boss_wait_left(BOSS) > 0 then
			return false, "You have to wait to challenge The First Dragon again!"
		end
		return true
	end,
})

------------------------------------------------------------------ the rewards

for _, chest in ipairs({
	{ at = at(33616, 31015, 13), name = "mask", days = 5, gives = { { 25088, 1 } }, found = "You have found a porcelain mask." },
	{ at = at(33618, 31015, 13), name = "feathers", days = 1, gives = { { 25089, 3 } }, found = "You have found 3 colourful feathers." },
	{
		at = at(33617, 31015, 13), name = "backpack", days = 365, inside = 2854, found = "You have found a backpack.",
		gives = {
			{ 24390, 1 }, -- ancient coin
			{ 11658, 1 }, -- draken sulphur
			{ 21801, 2 }, -- seacrest hair
			{ 9660, 2 }, -- mystical hourglass
			{ 22721, 3 }, -- gold token
			{ 3041, 1 }, -- blue gem
			{ 3037, 1 }, -- yellow gem
			{ 3039, 1 }, -- red gem
			{ 5954, 2 }, -- demon horn
			{ 21194, 2 }, -- slime heart
			{ 23508, 2 }, -- energy vein
			{ 10420, 2 }, -- petrified scream
			{ 11703, 2 }, -- brimstone shell
			{ 14012, 2 }, -- deepling warts
			{ 9665, 2 }, -- wyrm scale
			{ 10304, 2 }, -- hellspawn tail
		},
	},
}) do
	local wait = "first_dragon." .. chest.name
	findings.add({
		position = chest.at,
		may = function(player) return player:quest(QUEST .. "Feathers") == 2 and player:wait_left(wait) <= 0 end,
		inside = chest.inside, gives = chest.gives, found = chest.found,
		empty = "The chest is empty.",
		taken = function(player) player:start_wait(wait, chest.days * DAY) end,
	})
end
