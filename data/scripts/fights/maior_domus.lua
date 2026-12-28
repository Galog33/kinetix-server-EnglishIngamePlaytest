-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Maior Domus, of Make Believe, at the difficulty that the leader picks. From
-- the wikis: behind the yellow shield each blow heals him. Killing Moonsilver
-- Guardians charges the plates: 20 of those that suffered most from knights or
-- monks for the west one, 30 of those of the other vocations for the east one,
-- and both for the south one. Then the guardians vanish. Who steps on a charged
-- plate opens it: he can be hurt for 20 seconds, whoever is on the plate gets
-- 20 more in the skills, and someone drawn is powerless for 8 seconds, heals a
-- little each second and explodes at the end, which can hurt him. When the time
-- is over he goes back to the middle, and another plate only opens once nobody
-- stands on a used one. After the three, everything starts again.
-- Difficulty 10: guardians come around the plates, two curses at once with a
-- larger explosion, and who enters a plate is rooted. 25: guardians explode as
-- they die, and who enters a charged plate loses a part of the health.
-- One site says that the numbers have to be exact and that the last blow
-- counts; the wiki says at least 20 and 30 and the most damage, as here.
-- ASSUMED(15.40): no source gives the numbers marked here. No level is asked
-- either, and the room is ours: CipSoft only told how many may go and the times.
local bosses, make_believe = include("bosses"), include("quests/make_believe")

local at = world.position
local MIDDLE = at(34400, 32390, 4)

local SHIELD_HEALS = 23000
local HURT_FOR = 20 -- seconds
local NEEDS = { west = 20, east = 30 }
local NAMES = { "west", "east", "south" }
local PLATES = { west = MIDDLE:offset(-10, 0), east = MIDDLE:offset(10, 0), south = MIDDLE:offset(0, 9) }
local EMPTY, CHARGED = 53823, 53832 -- the first of the nine pieces of each
local GUARDIANS = {
	amount = 8, -- ASSUMED(15.40)
	back_in = 4, -- seconds, ASSUMED(15.40)
	heals_every = { 4, 7 }, -- seconds, ASSUMED(15.40)
	heals = { 600, 1200 }, -- ASSUMED(15.40)
	reach = 3, -- ASSUMED(15.40)
	explosion = { reach = 1, part = 0.1 }, -- difficulty 25, ASSUMED(15.40)
}
local CURSE = {
	seconds = 8,
	heals = 1000,
	reach = 2, -- ASSUMED(15.40)
	reach_at_10 = 3, -- ASSUMED(15.40)
	damage = 15000, -- to the boss, ASSUMED(15.40)
}
-- ASSUMED(15.40): "+20 skill bonus" is for every fighting skill and for the
-- magic level, and only on the plate that is open.
local BONUS = { slot = 2815, plus = { fist = 20, melee = 20, distance = 20, shielding = 20, magic = 20 } }
local ROOTED_FOR = 3 -- seconds, difficulty 10, ASSUMED(15.40)
local PLATE_TAKES = 0.15 -- part of the health, difficulty 25, ASSUMED(15.40)

local SHIELD, WEST, EAST, CURSED, ON_PLATE = "domus-shield", "plate-west", "plate-east", "domus-curse", "plate-skill" -- icons
local HANDS_ON = { [4] = true, [8] = true, [9] = true, [10] = true } -- knights and monks, promoted too

local state -- of the fight going on

local function set_plate(name, charged)
	local first = charged and CHARGED or EMPTY
	for index, place in ipairs(bosses.square(PLATES[name], 1)) do
		local tile = world.tile(place)
		local ground = tile and tile:item(tile:types()[1])
		if ground and ground:type() ~= first + index - 1 then
			ground:become(first + index - 1)
		end
	end
end

local function plate_at(place)
	for name, middle in pairs(PLATES) do
		if (place:distance(middle) or 2) <= 1 then
			return name
		end
	end
end

------------------------------------------------------- guardians and charges

local function show_charges(guardian)
	if state.charges.east > 0 then
		guardian:set_icon(EAST, "fire", state.charges.east)
	end
	if state.charges.west > 0 then
		guardian:set_icon(WEST, "blue shield", state.charges.west)
	end
end

local function start_plates()
	state.guards = nil
	for _, guardian in pairs(state.guardians.alive) do
		if bosses.lives(guardian) then
			world.effect(guardian:position(), "poff")
			guardian:vanish()
		end
	end
	state.guardians.alive = {}
end

local function add_charge(side)
	local charges, plates = state.charges, state.plates
	if not state.guards or charges[side] >= NEEDS[side] then
		return
	end
	charges[side] = charges[side] + 1
	if charges[side] == NEEDS[side] then
		plates[side] = "charged"
		set_plate(side, true)
	end
	if plates.west == "charged" and plates.east == "charged" then
		plates.south = "charged"
		set_plate("south", true)
		-- Not as the guardian that brought the last charge still falls.
		local fight = state
		after(0, function()
			if state == fight then
				start_plates()
			end
		end)
		return
	end
	for _, guardian in pairs(state.guardians.alive) do
		if bosses.lives(guardian) then
			show_charges(guardian)
		end
	end
end

local function guardian_fell(event)
	if not state then
		return
	end
	if state.level >= 25 then
		make_believe.explode(event.creature:position(), GUARDIANS.explosion.reach, GUARDIANS.explosion.part)
	end
	local who = event.worst or event.killer
	who = who and (who:master() or who)
	if who and who:is_player() then
		add_charge(HANDS_ON[who:vocation()] and "west" or "east")
	end
end

local function place_for_guardian()
	if state.level >= 10 then
		return make_believe.place_near(PLATES[make_believe.one_of(NAMES)], 3, 3)
	end
	return make_believe.place_near(MIDDLE, 8, 7)
end

local function think_guardians()
	make_believe.keep(state, state.guardians, {
		name = "Moonsilver Guardian", amount = GUARDIANS.amount, back_in = GUARDIANS.back_in,
		places = place_for_guardian,
		born = function(guardian)
			guardian:when("death", guardian_fell)
			state.heals_at[guardian:number()] = make_believe.due(state, GUARDIANS.heals_every)
			show_charges(guardian)
		end,
	})
	for number, guardian in pairs(state.guardians.alive) do
		if state.clock >= state.heals_at[number] then
			state.heals_at[number] = make_believe.due(state, GUARDIANS.heals_every)
			local around = bosses.circle(guardian:position(), GUARDIANS.reach)
			bosses.strike(around, "blue magic")
			local reached = {}
			for _, place in ipairs(around) do
				reached[tostring(place)] = true
			end
			for _, other in pairs(state.guardians.alive) do
				if reached[tostring(other:position())] then
					other:heal(math.random(GUARDIANS.heals[1], GUARDIANS.heals[2]))
				end
			end
		end
	end
end

local function start_guardians()
	state.guards = true
	state.guardians, state.heals_at = { alive = {}, returns = {} }, {}
	state.charges = { west = 0, east = 0 }
	state.plates = { west = "empty", east = "empty", south = "empty" }
	for _, name in ipairs(NAMES) do
		set_plate(name, false)
	end
end

-------------------------------------------------------------------- the curse

local function curse_some()
	local players = {}
	for _, player in ipairs(make_believe.players(state)) do
		if not state.cursed[player:number()] then
			players[#players + 1] = player
		end
	end
	for _ = 1, math.min(#players, state.level >= 10 and 2 or 1) do
		local player = table.remove(players, math.random(#players))
		state.cursed[player:number()] = { player = player, left = CURSE.seconds, next = state.clock + 1 }
		player:afflict("powerless", CURSE.seconds)
		player:set_icon(CURSED, "energy", CURSE.seconds)
	end
end

local function end_curse(number)
	local player = state.cursed[number].player
	state.cursed[number] = nil
	if player:exists() then
		player:set_icon(CURSED)
		player:cure("powerless")
	end
end

-- ASSUMED(15.40): it does not hurt the other characters.
local function explode(player)
	local around = bosses.circle(player:position(), state.level >= 10 and CURSE.reach_at_10 or CURSE.reach)
	bosses.strike(around, "energy area")
	for _, place in ipairs(state.hurt_until and around or {}) do
		if place == state.boss:position() then
			state.boss:wound({ element = "energy", from = CURSE.damage, effect = "energy hit", by = player })
			return
		end
	end
end

local function think_curses(present)
	for number, curse in pairs(state.cursed) do
		if not present[number] then
			end_curse(number)
		elseif state.clock >= curse.next then
			curse.next, curse.left = curse.next + 1, curse.left - 1
			curse.player:heal(CURSE.heals)
			if curse.left > 0 then
				curse.player:set_icon(CURSED, "energy", curse.left)
			else
				end_curse(number)
				explode(curse.player)
			end
		end
	end
end

------------------------------------------------------------------- the plates

local function end_bonus(number)
	local player = state.bonus[number]
	state.bonus[number] = nil
	if player:exists() then
		player:end_strength(BONUS.slot)
		player:set_icon(ON_PLATE)
	end
end

local function enters(player, name)
	if state.level >= 10 then
		player:afflict("roots", ROOTED_FOR)
	end
	if state.level >= 25 and state.plates[name] == "charged" then
		make_believe.agony(player, PLATE_TAKES)
	end
end

local function open(name)
	state.plates[name], state.open = "open", name
	state.hurt_until = state.clock + HURT_FOR
	state.boss:set_icon(SHIELD, "white cross")
	world.effect(state.boss:position(), "blocked hit")
	curse_some()
end

-- Returns who is in the fight, by number.
local function think_plates()
	local present, on_plate, used_is_free = {}, {}, true
	for _, player in ipairs(make_believe.players(state)) do
		local number, name = player:number(), plate_at(player:position())
		present[number], on_plate[number] = player, name
		if name then
			used_is_free = used_is_free and state.plates[name] ~= "used"
			if state.on_plate[number] ~= name then
				enters(player, name)
			end
		end
	end
	state.on_plate = on_plate
	if not state.guards and not state.hurt_until and used_is_free then
		for _, name in pairs(on_plate) do
			if state.plates[name] == "charged" then
				open(name)
				break
			end
		end
	end
	for number, name in pairs(on_plate) do
		if name == state.open and not state.bonus[number] then
			state.bonus[number] = present[number]
			present[number]:strengthen(BONUS)
			present[number]:set_icon(ON_PLATE, "red shield")
		end
	end
	for number in pairs(state.bonus) do
		if not on_plate[number] or on_plate[number] ~= state.open then
			end_bonus(number)
		end
	end
	return present
end

local function close_plate()
	state.hurt_until = nil
	state.boss:teleport(MIDDLE)
	state.boss:set_icon(SHIELD, "yellow shield")
	world.effect(MIDDLE, "teleport")
	state.plates[state.open] = "used"
	set_plate(state.open, false)
	state.open = nil
	for _, name in ipairs(NAMES) do
		if state.plates[name] ~= "used" then
			return
		end
	end
	start_guardians()
end

-------------------------------------------------------------------- the fight

local function think()
	if state.hurt_until and state.clock >= state.hurt_until then
		close_plate()
	end
	if state.guards then
		think_guardians()
	end
	think_curses(think_plates())
end

local function stop()
	if not state then
		return
	end
	make_believe.dismiss(state)
	for number in pairs(state.cursed) do
		end_curse(number)
	end
	for number in pairs(state.bonus) do
		end_bonus(number)
	end
	for _, name in ipairs(NAMES) do
		set_plate(name, false)
	end
	state = nil
end

world.boss_room({
	boss = "Maior Domus", at = MIDDLE,
	lever = at(34328, 32387, 4),
	places = world.between(at(34328, 32388, 4), at(34328, 32392, 4)),
	arrives = at(34400, 32396, 4),
	area = { 34384, 32376, 34416, 32404, 4 }, exit = at(34330, 32393, 4),
	time = 15 * 60, difficulty = true,
	began = function(room, fight)
		state = { cursed = {}, bonus = {}, on_plate = {} }
		fight.boss:set_icon(SHIELD, "yellow shield")
		fight.boss:when("hurt", function(event)
			if state and not state.hurt_until then
				event.creature:heal(SHIELD_HEALS)
				return 0
			end
		end)
		start_guardians()
		make_believe.go_on(room, state, think)
	end,
	fell = stop,
	ended = stop,
})
