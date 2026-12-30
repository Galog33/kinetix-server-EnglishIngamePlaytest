-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Mummy's Curse: five jars, one on each floor, hold the curse in the tomb
-- of Horestis. The day after a jar is broken its floor has lost its undead. Once
-- all are broken the wall of bones falls and he rises in his crypt. Only those
-- who broke a jar can face him there, once for each jar, and what they did not
-- use stays theirs (tibia.com, October 2013). The day after he is
-- killed the whole tomb is in the hands of robbers and vermin, and his Honour
-- Guards walk the desert; once enough of them have fallen, all is as before.
-- ASSUMED(15.40): that one try in ten breaks a jar; players tell of ten to
-- eighty tries. Also how many guards it takes, or else how many days, and who
-- takes the place of whom, and that he rises again for whoever comes after he
-- fell, while the wall is open. The other rules are those told on TibiaWiki.
local changes = include("world_changes")
local places, passages = include("quests/places"), include("quests/passages")
local at = world.position

local WHOLE, BROKEN, BONES = 12511, 12506, 1603
local ONE_IN, SCARED_FOR = 10, 3600 -- seconds
local SCARED = "mummys_curse"
local GUARDS, MOST_DAYS = 100, 5

local jars = {
	at(32991, 32721, 8), at(32940, 32778, 9), at(32985, 32772, 10), at(32936, 32752, 11), at(32979, 32737, 12),
}
local wall = world.between(at(32941, 32754, 12), at(32944, 32754, 12))
local BEFORE_WALL, RISES_AT = at(32943, 32753, 12), at(32943, 32791, 12)

-- The portals into his crypt and out of it, and where they lead.
local WAYS_IN, WAYS_OUT = { at(32942, 32782, 12), at(32943, 32782, 12) }, { at(32942, 32784, 12), at(32943, 32784, 12) }
local INSIDE, OUTSIDE = at(32943, 32786, 12), at(32943, 32780, 12)
local PORTAL, NOWHERE = 1949, at(0, 0, 0)
local crypt = world.region({ areas = { { 32928, 32785, 32952, 32800, 12 } } })
local CHANCES, STAYS = "mummys_curse.chances", 10 * 60 -- of each player; and seconds in there
local horestis

-- Each bit is a jar that was broken.
local broken = changes.counter("mummys_curse.broken")
local desecrated = changes.counter("mummys_curse.desecrated") -- 1 once he is killed, 2 from the next day on
local guards = changes.counter("mummys_curse.guards")
local passed = changes.counter("mummys_curse.days")

local ALL = 2 ^ #jars - 1

local function is_broken(index)
	return math.floor(broken.get() / 2 ^ (index - 1)) % 2 == 1
end

---------------------------------------------------------------- who lives there

local undead = {
	["ghoulish hyaena"] = true, ["tomb servant"] = true, ["sacred spider"] = true, ["clay guardian"] = true,
	["grave guard"] = true, ["elder mummy"] = true, ["sandstone scorpion"] = true, ["death priest"] = true,
}
local floors = {}
for index, robbers in ipairs({
	{ "Skeleton", "Insect Swarm", "Larva", "Scorpion", "Nomad", "Grave Robber" },
	{ "Skeleton", "Insect Swarm", "Larva", "Scorpion", "Honour Guard", "Nomad", "Grave Robber", "Crypt Defiler", "Dark Apprentice" },
	{ "Insect Swarm", "Larva", "Honour Guard", "Grave Robber", "Crypt Defiler", "Dark Apprentice", "Squidgy Slime" },
	{ "Larva", "Honour Guard", "Grave Robber", "Crypt Defiler", "Dark Apprentice", "Squidgy Slime" },
	{ "Honour Guard", "Grave Robber", "Crypt Defiler", "Stalker", "Dark Apprentice", "Squidgy Slime" },
}) do
	local z = 7 + index
	floors[index] = { robbers = robbers, region = world.region({ areas = { { 32900, 32700, 33010, 32820, z } } }) }
end
local EMPTY_ONE_IN = 3 -- there are fewer of them

local desert = world.region({ areas = { { 32980, 32400, 33330, 32700, 7 } } })
local GUARD_IN = 3

local function people()
	for index, floor in ipairs(floors) do
		local lost, place, there = is_broken(index) or desecrated.get() == 2, 0, 0
		floor.region:change_births(function(name)
			if not lost or not undead[name] then
				return nil
			end
			place = place + 1
			if place % EMPTY_ONE_IN == 0 then
				return false
			end
			there = there + 1
			return floor.robbers[there % #floor.robbers + 1]
		end)
	end
	desert:change_births(function(name, nth)
		if desecrated.get() == 2 and name == "sandcrawler" and nth % GUARD_IN == 0 then
			return "Honour Guard"
		end
	end)
end

on.death({
	monster = "Honour Guard",
	run = function()
		if desecrated.get() == 2 then
			guards.add()
		end
	end,
})

------------------------------------------------------------ the jars and the king

local function awaken()
	if not (horestis and horestis:exists()) then
		horestis = world.monster("Horestis", RISES_AT)
	end
end

local function rise()
	for _, place in ipairs(wall) do
		if places.take(BONES, place) then
			world.effect(place, "poff")
		end
	end
	awaken()
end

local function close()
	for _, place in ipairs(wall) do
		places.clear(place, BEFORE_WALL)
		places.put(BONES, place)
	end
	if horestis and horestis:exists() then
		horestis:vanish()
	end
	horestis = nil
	for _, player in ipairs(crypt:players()) do
		player:teleport(BEFORE_WALL)
	end
end

local entered = {} -- when each player did, by its number

on.startup(function()
	-- The map lets everyone through; these ask first.
	for _, ways in ipairs({ WAYS_IN, WAYS_OUT }) do
		for _, place in ipairs(ways) do
			local tile = world.tile(place)
			local portal = tile and tile:item(PORTAL)
			if portal then
				portal:lead_to(NOWHERE)
			end
		end
	end
end)

passages.open({
	position = WAYS_IN, to = INSIDE,
	may = function(player)
		return broken.get() == ALL and (player:data(CHANCES) or 0) > 0,
			"Only those who destroyed a canopic jar can face Horestis, once for each of them."
	end,
	passed = function(player)
		local left, now, number = player:data(CHANCES) - 1, time(), player:number()
		player:set_data(CHANCES, left > 0 and left or nil)
		entered[number] = now
		awaken()
		after(STAYS * 1000, function()
			if entered[number] ~= now then
				return
			end
			entered[number] = nil
			if player:exists() and crypt:contains(player:position()) then
				player:teleport(OUTSIDE)
				world.effect(OUTSIDE, "teleport")
			end
		end)
	end,
})

passages.open({
	position = WAYS_OUT, to = OUTSIDE,
	passed = function(player) entered[player:number()] = nil end,
})

-- Who logged out in there comes back before the wall.
on.login(function(player)
	if crypt:contains(player:position()) and not entered[player:number()] then
		player:teleport(BEFORE_WALL)
	end
end)

on.use({
	position = jars,
	run = function(use)
		local player, jar = use.player, use.item
		if jar:type() ~= WHOLE then
			return false
		elseif player:wait_left(SCARED) > 0 then
			return player:say("You are too afraid to destroy this object")
		elseif math.random(ONE_IN) > 1 then
			player:start_wait(SCARED, SCARED_FOR)
			player:say("Waaaaaah")
			return world.effect(player:position(), "death area")
		end
		world.effect(jar:position(), "explosion")
		for index, place in ipairs(jars) do
			if place == jar:position() and not is_broken(index) then
				broken.add(2 ^ (index - 1))
			end
		end
		jar:become(BROKEN)
		player:set_data(CHANCES, (player:data(CHANCES) or 0) + 1)
		player:count_toward("Fearless", 50)
		if broken.get() == ALL then
			rise()
		end
	end,
})

on.death({
	monster = "Horestis",
	run = function()
		if desecrated.get() == 0 then
			desecrated.set(1)
		end
	end,
})

changes.daily("mummys_curse", {
	judge = function()
		if desecrated.get() == 1 then
			desecrated.set(2)
			guards.set(0)
			passed.set(0)
		elseif desecrated.get() == 2 and (guards.get() >= GUARDS or passed.add() >= MOST_DAYS) then
			desecrated.set(0)
			broken.set(0)
		end
	end,
	apply = function()
		for index, jar in ipairs(jars) do
			if is_broken(index) then
				places.change(WHOLE, BROKEN, jar)
			else
				places.change(BROKEN, WHOLE, jar)
			end
		end
		if broken.get() == ALL and desecrated.get() == 0 then
			rise()
		else
			close()
		end
		people()
	end,
})

changes.tell("Horestis", function()
	if desecrated.get() == 2 and guards.get() >= GUARDS then
		return "Horestis's body has been desecrated. By now, his curse has ended though. His minions are recovering slowly."
	elseif desecrated.get() > 0 then
		return "Horestis's body has been desecrated. His curse now hangs over Ankrahmun like the shadow of the vulture and his tomb is almost empty."
	elseif broken.get() == ALL then
		return "The great Pharaoh Horestis near Ankrahmun has risen from his slumber to crush all intruders."
	end
	return "Horestis near Ankrahmun is slumbering in his tomb. I wouldn't disrupt his sleep if I were you - this might be better for us all. Seriously."
end)
