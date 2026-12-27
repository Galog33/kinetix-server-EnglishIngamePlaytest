-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Fights that go through stages, in a room of the map.
--
--     local fight = fights.new({
--         region = room,
--         stages = {
--             { clears = true },
--             { says = "Prepare yourself!", lasts = 3 },
--             { monsters = { { "Rat", amount = 3, when = { death = fell } } }, waits = true },
--         },
--     })
--     fight:start()
--
-- A stage does what it says and gives way to the next one: at once, after
-- `lasts` seconds, or with `waits` only as `fight:advance()` is called. After
-- the last one the fight is won. It also ends, without being won, once nobody
-- is left in the room.
--
-- region     the room; everything ends there
-- stages     clears = true: no monster is left. says: a message for everyone.
--            run: a function that receives the fight. monsters: see `spawn`.
-- spawns_in  where monsters without a place of their own come, if not anywhere
-- warning    seconds of effects before monsters come; 0 for none
-- every      { { 4, run } }: runs every 4 seconds until the fight ends
-- exit       where whoever is in the room goes with `fight:send_out()`
-- ended      run(fight, won), as it ends
local fights = {}

local known = { region = 1, stages = 1, spawns_in = 1, warning = 1, every = 1, exit = 1, ended = 1 }
local DEFAULT_WARNING = 3
local methods = {}

function fights.new(given)
	for option in pairs(given) do
		if not known[option] then
			error(("a fight has no option '%s'"):format(tostring(option)), 2)
		end
	end
	local fight = { stage = nil, stage_timers = {}, timers = {} }
	for name, value in pairs(given) do
		fight[name] = value
	end
	for name, method in pairs(methods) do
		fight[name] = method
	end
	fight.warning = fight.warning or DEFAULT_WARNING
	given.region:on_leave(function(creature)
		if fight.stage and creature:is_player() then
			after(0, function()
				if fight.stage and #fight.region:players() == 0 then
					fight:stop()
				end
			end)
		end
	end)
	return fight
end

local function cancel_all(timers)
	for index = #timers, 1, -1 do
		cancel(timers[index])
		timers[index] = nil
	end
end

function methods.is_on(fight)
	return fight.stage ~= nil
end

-- Runs something later, unless the stage ends before.
function methods.later(fight, seconds, run)
	table.insert(fight.stage_timers, (after(math.floor(seconds * 1000), run)))
end

-- Begins from the first stage, whatever was going on.
function methods.start(fight)
	if fight.stage then
		fight:stop()
	end
	cancel_all(fight.timers)
	fight.stage = 0
	for index, row in ipairs(fight.every or {}) do
		local seconds, run = row[1], row[2]
		local function again()
			fight.timers[index] = after(seconds * 1000, again)
			run(fight)
		end
		fight.timers[index] = after(seconds * 1000, again)
	end
	fight:advance()
end

-- Goes on to the next stage. After the last one the fight is won.
function methods.advance(fight)
	if not fight.stage then
		return
	end
	cancel_all(fight.stage_timers)
	fight.stage = fight.stage + 1
	local number, stage = fight.stage, fight.stages[fight.stage]
	if not stage then
		return fight:stop(true)
	end
	if stage.clears then
		fight.region:remove_monsters()
	end
	if stage.says then
		fight.region:message(stage.says)
	end
	for _, row in ipairs(stage.monsters or {}) do
		fight:spawn(row)
	end
	if stage.run then
		stage.run(fight)
	end
	-- What it ran may have ended it already.
	if fight.stage ~= number then
		return
	elseif stage.lasts then
		fight:later(stage.lasts, function() fight:advance() end)
	elseif not stage.waits then
		fight:advance()
	end
end

function methods.stop(fight, won)
	if not fight.stage then
		return
	end
	fight.stage = nil
	cancel_all(fight.stage_timers)
	cancel_all(fight.timers)
	fight.region:remove_monsters()
	if fight.ended then
		fight:ended(won == true)
	end
end

-- Once the fight ended, sends out everyone who is still there after a while.
-- Another fight in the same room keeps this from happening.
function methods.send_out(fight, seconds)
	fight.timers[1] = after(seconds * 1000, function()
		fight.timers[1] = nil
		for _, player in ipairs(fight.region:players()) do
			player:teleport(fight.exit)
		end
	end)
end

local function bring(name, at, row)
	local monster = world.monster(type(name) == "table" and name[math.random(#name)] or name, at)
	if not monster then
		return log.warn(("no monster %s could come to %s"):format(tostring(name), tostring(at)))
	end
	for event, run in pairs(row.when or {}) do
		monster:when(event, run)
	end
	if row.born then
		row.born(monster)
	end
end

-- Brings monsters: { "Rat", amount = 3 }, or { "Rat", at = { place, place } }.
-- With a list of names, each one is drawn. `when` has what to run as something
-- happens to it (see `creature:when`) and `born` runs with each one.
function methods.spawn(fight, row)
	for _, at in ipairs(row.at or (fight.spawns_in or fight.region):places(row.amount)) do
		if fight.warning == 0 then
			bring(row[1], at, row)
		else
			for second = 1, fight.warning do
				fight:later(second, function() world.effect(at, "teleport") end)
			end
			fight:later(fight.warning, function() bring(row[1], at, row) end)
		end
	end
end

-- How many monsters with a name are left, without one that is dying.
function methods.count(fight, name, except)
	local count = 0
	for _, monster in ipairs(fight.region:monsters(name)) do
		if monster ~= except then
			count = count + 1
		end
	end
	return count
end

return fights
