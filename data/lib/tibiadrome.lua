-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Rules of the Tibiadrome: rotations, levels, scores, prizes and what drome
-- points buy. By the manual of the game (tibia.com, 5.3.14) and the forum of
-- CipSoft (thread 4875377). The fight is in scripts/fights/tibiadrome.lua.
local words = include("words")

local drome = {}

local FIRST_POTION, LAST_POTION = 36723, 36742 -- types of the concoctions
local CHAMPION = 33 -- title "Reigning Drome Champion"
local BRINGER_OF_RAIN, WAVES_FOR_RAIN = 84, 100 -- title for beating wave 100
local LEVELS_LOST = 5 -- by leaving a fight, by the end of a rotation or by asking
local POINTS_EACH_LEVEL = 10
local CHAMPIONS = 5
local POTIONS = { { last = 5, count = 3 }, { last = 10, count = 2 }, { last = 20, count = 1 } }
local RAFFLED, MOST_RAFFLED = 0.2, 50 -- share of the others who get a potion

-- Rotations take two weeks and end as the server saves. The one of number 141
-- began on 25 November 2026 (TibiaWiki).
local DAYS_EACH = 14
local KNOWN = { number = 141, year = 2026, month = 11, day = 25 }

-- Two of these change every fight of a rotation.
drome.modifiers = {
	{ key = "somersault", name = "Somersault", about = "All melee monsters have a 15% chance to teleport to the furthest player." },
	{ key = "goingdown", name = "Going Down With Me", about = "Upon death, monsters trigger an AoE that hits the last hitter and all players around him for 40% of their current HP." },
	{ key = "corpses", name = "Exploding Corpses", about = "Monsters explode in an AoE upon death, hitting all players around them for 25% of their current HP." },
	{ key = "escalated", name = "That Escalated Quickly", about = "Monsters that drop below 25% increase their power as if they were 5 wave levels higher." },
	{ key = "lava", name = "The Floor is Lava", about = "Every 15 seconds 100 random fields will be marked. After 3 seconds they deal damage equal to 60% of the current HP of players standing on them." },
	{ key = "beam", name = "Beam me Up!", about = "Every 15 seconds 100 random fields will be marked. After 3 seconds all players on them will be teleported to a random position in the arena." },
	{ key = "tanked", name = "Tanked Up", about = "Every 15 seconds 100 random fields will be marked. After 3 seconds all players on them will be superdrunk for 10 seconds. While superdrunk, damage taken is increased by 10%." },
	{ key = "sorrow", name = "Sown Sorrow", about = "A seed will spawn regularly. If no player steps on it within 6 seconds it will explode and fear all players for 2 seconds. While feared, damage taken is increased by 15%." },
	{ key = "roots", name = "Bad Roots", about = "A seed will spawn regularly. If no player steps on it within 6 seconds it will explode and root all players for 3 seconds. While rooted, damage taken is increased by 25%." },
}
local by_key = {}
for _, modifier in ipairs(drome.modifiers) do
	by_key[modifier.key] = modifier
end

-- What drome points buy, by the name players say.
drome.rewards = {
	{ name = "arena badge replica", item = 36833, price = 250 },
	{ name = "brown pit demon", item = 23489, price = 400 },
	{ name = "green pit demon", item = 23490, price = 750 },
	{ name = "blue pit demon", item = 23491, price = 1500 },
	{ name = "drome cube", item = 36827, price = 2500 },
	{ name = "ogre rowdy doll", item = 32944, price = 2500 },
	{ name = "plushie of a domestikion", item = 36869, price = 2500 },
	{ name = "plushie of a hoodinion", item = 36867, price = 2500 },
	{ name = "plushie of a mearidion", item = 36868, price = 2500 },
	{ name = "plushie of a murmillion", item = 36865, price = 2500 },
	{ name = "plushie of a scissorion", item = 36866, price = 2500 },
	{ name = "retching horror doll", item = 32945, price = 2500 },
	{ name = "black pit demon", item = 23492, price = 3000 },
	{ name = "sublime tournament accolade", item = 31472, price = 5000 },
	{ name = "tournament accolade", item = 31470, price = 5000 },
	{ name = "red pit demon", item = 23493, price = 6000 },
	{ name = "phant", mount = "Phant", price = 8000 },
	{ name = "lion of war", outfit = "Lion of War", price = 12500 },
}

------------------------------------------------------------------- rotations

-- What the world remembers. The scores of a rotation and the prizes that wait
-- for their owners have one name each.
local OFFSET, PROCESSED = "tibiadrome.rota-offset", "tibiadrome.processed-rota"
local MODIFIERS = "tibiadrome.modifiers-%d"
local ALL_SCORES, SCORES, SCORE = "tibiadrome.scores.", "tibiadrome.scores.%d.", "tibiadrome.scores.%d.%d"
local PRIZES, PRIZE = "tibiadrome.prizes.%d.", "tibiadrome.prizes.%d.%d"

-- When a rotation begins. Days are counted by the calendar, so that the hour
-- stays the same as clocks change.
local function begins(number)
	local hour, minute, second = tostring(setting("globalServerSaveTime")):match("^(%d+):(%d+):?(%d*)$")
	local passed = number - KNOWN.number - (world.data(OFFSET) or 0)
	return time({
		year = KNOWN.year, month = KNOWN.month, day = KNOWN.day + passed * DAYS_EACH,
		hour = tonumber(hour) or 6, min = tonumber(minute) or 0, sec = tonumber(second) or 0,
	})
end

function drome.rotation()
	local now = time()
	local guess = KNOWN.number + (world.data(OFFSET) or 0)
	guess = guess + math.floor((now - begins(guess)) / (DAYS_EACH * 86400))
	-- An hour more or less in some day may have fooled it.
	while begins(guess) > now do
		guess = guess - 1
	end
	while begins(guess + 1) <= now do
		guess = guess + 1
	end
	return guess
end

-- Seconds until the rotation is over.
function drome.time_left()
	return math.max(0, begins(drome.rotation() + 1) - time())
end

-- ASSUMED(15.40): which two each rotation has. They are drawn from its number,
-- so that they are the same in every world, as the official ones.
local function drawn(rotation)
	local seed = (rotation * 1103515245 + 12345) % 2 ^ 31
	local first = seed % #drome.modifiers + 1
	seed = (seed * 1103515245 + 12345) % 2 ^ 31
	local second = seed % (#drome.modifiers - 1) + 1
	return drome.modifiers[first], drome.modifiers[second >= first and second + 1 or second]
end

-- The modifiers of the rotation going on.
function drome.active()
	local rotation, chosen = drome.rotation(), {}
	for key in tostring(world.data(MODIFIERS:format(rotation)) or ""):gmatch("[^,]+") do
		chosen[#chosen + 1] = by_key[key]
	end
	return #chosen > 0 and chosen or { drawn(rotation) }
end

-- Chooses them instead, by their keys. Those that do not exist are left out.
function drome.choose_modifiers(keys)
	local chosen = {}
	for _, key in ipairs(keys) do
		chosen[#chosen + 1] = by_key[key] and key
	end
	world.set_data(MODIFIERS:format(drome.rotation()), #chosen > 0 and table.concat(chosen, ",") or nil)
end

--------------------------------------------------------------------- players

local function fact(player, name)
	return tonumber(player:data("tibiadrome." .. name)) or 0
end

local function set_fact(player, name, value)
	player:set_data("tibiadrome." .. name, value)
end

-- Follows the rotations that ended while the player was away.
local function follow(player)
	local rotation, known = drome.rotation(), player:data("tibiadrome.rota")
	if known == rotation then
		return
	elseif known and known < rotation then
		set_fact(player, "start-level", math.max(0, fact(player, "start-level") - LEVELS_LOST * (rotation - known)))
		set_fact(player, "drome-level", 0)
	end
	set_fact(player, "rota", rotation)
end

function drome.level(player)
	follow(player)
	return fact(player, "drome-level")
end

function drome.start_level(player)
	follow(player)
	return fact(player, "start-level")
end

function drome.set_start_level(player, level)
	follow(player)
	set_fact(player, "start-level", math.max(0, level))
end

function drome.lower_start_level(player)
	drome.set_start_level(player, drome.start_level(player) - LEVELS_LOST)
end

function drome.points(player)
	return fact(player, "points")
end

function drome.add_points(player, amount)
	set_fact(player, "points", math.max(0, drome.points(player) + amount))
end

-- Seconds until it may fight again.
function drome.wait_left(player)
	return math.max(0, fact(player, "cooldown") - time())
end

function drome.start_wait(player, seconds)
	set_fact(player, "cooldown", seconds > 0 and time() + seconds or nil)
end

-- Kept while it fights, for who comes back after the server went down.
function drome.was_fighting(player)
	return player:data("tibiadrome.fighting") ~= nil
end

function drome.set_fighting(player, fights)
	set_fact(player, "fighting", fights and 1 or nil)
end

-- What beating a wave is worth. The highscore adds up the drome levels of all
-- rotations.
function drome.beat(player, wave)
	local before = drome.level(player)
	if wave > before then
		set_fact(player, "drome-level", wave)
		player:set_data("totals.drome_score", (player:data("totals.drome_score") or 0) + wave - before)
		world.set_data(SCORE:format(drome.rotation(), player:character()), {
			name = player:name(), level = wave, experience = player:experience(), at = time(),
		})
	end
	for _, name in ipairs({ "start-level", "max-wave" }) do
		if wave > fact(player, name) then
			set_fact(player, name, wave)
		end
	end
	if wave >= WAVES_FOR_RAIN then
		player:give_title(BRINGER_OF_RAIN)
	end
end

---------------------------------------------------------------------- scores

-- The best of a rotation first. With the same level, whoever had less
-- experience; with the same of both, whoever got there before.
function drome.scores(rotation)
	local start, list = SCORES:format(rotation), {}
	for _, row in ipairs(world.data_like(start)) do
		local score = row.value
		score.character = tonumber(row.name:sub(#start + 1))
		if score.level > 0 and score.character then
			list[#list + 1] = score
		end
	end
	table.sort(list, function(one, other)
		if one.level ~= other.level then
			return one.level > other.level
		elseif one.experience ~= other.experience then
			return one.experience < other.experience
		elseif one.at ~= other.at then
			return one.at < other.at
		end
		return one.character < other.character
	end)
	return list
end

local function potions_of(rank)
	for _, row in ipairs(POTIONS) do
		if rank <= row.last then
			return row.count
		end
	end
	return 0
end

-- One potion for some of those after the last with a sure one. The higher the
-- drome level, the more likely, and nobody gets two.
local function raffle(prizes, first)
	local pool, total = {}, 0
	for rank = first, #prizes do
		pool[#pool + 1], total = prizes[rank], total + prizes[rank].level
	end
	for _ = 1, math.min(MOST_RAFFLED, math.floor(#pool * RAFFLED)) do
		local drawn, index = math.random() * total, 1
		while index < #pool and drawn >= pool[index].level do
			drawn, index = drawn - pool[index].level, index + 1
		end
		local winner = table.remove(pool, index)
		winner.potions, total = 1, total - winner.level
	end
end

-- What each one won, from the scores of a rotation.
function drome.prizes(scores)
	local prizes = {}
	for rank, score in ipairs(scores) do
		prizes[rank] = {
			character = score.character, rank = rank, level = score.level, points = score.level * POINTS_EACH_LEVEL,
			potions = potions_of(rank), champion = rank <= CHAMPIONS,
		}
	end
	raffle(prizes, POTIONS[#POTIONS].last + 1)
	return prizes
end

local function close(rotation)
	local prizes = drome.prizes(drome.scores(rotation))
	for _, prize in ipairs(prizes) do
		world.set_data(PRIZE:format(prize.character, rotation), {
			rank = prize.rank, points = prize.points, potions = prize.potions, champion = prize.champion,
		})
	end
	-- The one before this is not shown anywhere any more.
	for _, row in ipairs(world.data_like(ALL_SCORES)) do
		if tonumber(row.name:match("^(%d+)", #ALL_SCORES + 1)) < rotation then
			world.set_data(row.name, nil)
		end
	end
	world.set_data(PROCESSED, rotation)
	log.info(("Tibiadrome rotation %d is over, with %d in it"):format(rotation, #prizes))
end

-------------------------------------------------------------- what they get

-- Hands over the potions it won, as many as fit in its inbox of the store.
-- The others wait for room there.
local function hand_potions(player)
	local owed = fact(player, "potions-owed")
	local left = owed
	while left > 0 and player:receive_in_inbox(math.random(FIRST_POTION, LAST_POTION)) do
		left = left - 1
	end
	if left ~= owed then
		set_fact(player, "potions-owed", left > 0 and left or nil)
	end
	if left > 0 then
		player:message(("There is no room in your store inbox for %s you won in the Tibiadrome."):format(words.amount(left, "potion")))
	end
end

-- Everything of a prize is noted in the player at once, and is saved together:
-- the last rotation it got the prize of tells that it is done.
local function give(player, rotation, prize)
	set_fact(player, "taken", rotation)
	drome.add_points(player, prize.points)
	set_fact(player, "potions-owed", fact(player, "potions-owed") + prize.potions)
	if prize.champion then
		set_fact(player, "champion-until", begins(rotation + 2))
		player:give_title(CHAMPION)
	end
	local text = ("Tibiadrome rotation #%d is over. You ranked %d and received %d drome points"):format(rotation, prize.rank, prize.points)
	if prize.potions > 0 then
		text = text .. (" and %s in your store inbox"):format(words.amount(prize.potions, "potion"))
	end
	player:message(text .. (prize.champion and ", and the title Reigning Drome Champion." or "."))
end

-- Gives what waits for a player, and takes back what does not last.
function drome.settle(player)
	follow(player)
	local start, waiting = PRIZES:format(player:character()), {}
	for _, row in ipairs(world.data_like(start)) do
		waiting[#waiting + 1] = { rotation = tonumber(row.name:sub(#start + 1)), prize = row.value, name = row.name }
	end
	table.sort(waiting, function(one, other) return one.rotation < other.rotation end)
	for _, it in ipairs(waiting) do
		if it.rotation > fact(player, "taken") then
			give(player, it.rotation, it.prize)
		else
			-- Taken before, and saved as such.
			world.set_data(it.name, nil)
		end
	end
	hand_potions(player)
	-- By CipSoft the title lasts until the rotation after it ends.
	local ends = fact(player, "champion-until")
	if ends > 0 and ends <= time() then
		set_fact(player, "champion-until", nil)
		player:take_title(CHAMPION)
	end
end

-- Closes the rotations that ended.
function drome.check()
	local rotation = drome.rotation()
	local processed = world.data(PROCESSED)
	if not processed then
		return world.set_data(PROCESSED, rotation - 1)
	elseif processed >= rotation - 1 then
		return
	end
	for number = processed + 1, rotation - 1 do
		close(number)
	end
	for _, player in ipairs(world.players()) do
		drome.settle(player)
	end
end

-- Ends the rotation now, whatever is left of it. Returns its number.
function drome.end_rotation()
	drome.check()
	local rotation = drome.rotation()
	world.set_data(OFFSET, (world.data(OFFSET) or 0) + 1)
	drome.check()
	return rotation
end

------------------------------------------------------------------- the store

-- The reward somebody speaks of, by the longest name that is there.
function drome.reward_in(text)
	local best
	text = text:lower()
	for _, reward in ipairs(drome.rewards) do
		if text:find(reward.name, 1, true) and (not best or #reward.name > #best.name) then
			best = reward
		end
	end
	return best
end

-- Pays with drome points and hands over, or does nothing and tells why:
-- "points", "owned" or "room".
function drome.buy(player, reward)
	if drome.points(player) < reward.price then
		return false, "points"
	elseif reward.mount then
		if not player:give_mount(reward.mount) then
			return false, "owned"
		end
	elseif reward.outfit then
		if player:has_outfit(reward.outfit) then
			return false, "owned"
		end
		player:give_outfit(reward.outfit)
	elseif not player:receive_in_inbox(reward.item) then
		return false, "room"
	end
	drome.add_points(player, -reward.price)
	return true
end

return drome
