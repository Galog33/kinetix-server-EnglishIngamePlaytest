-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Mini world changes: what is different in the world from one server save to
-- the next. How often each comes is in systems/events/mini-changes.toml.
local days = include("events/days")
local rules = system("events/mini-changes")

local mini_changes = {}

local TODAY = "mini_changes.today"
local changes = {} -- in the order they were added
local open = {} -- the name of what was drawn, by the name of the change

-- { choices = { { name, board, cry, ... } }, opens(choice) }: one of the
-- choices is drawn. The board of the adventurers' guild tells `board`, and the
-- town criers `cry`.
function mini_changes.add(name, given)
	assert(rules[name] and type(rules[name].chance) == "number", "mini-changes.toml has no chance for " .. name)
	assert(#given.choices > 0, name .. " needs something to choose from")
	changes[#changes + 1] = { name = name, choices = given.choices, opens = given.opens }
end

function mini_changes.rules(name)
	return rules[name]
end

-- What was drawn of a change, or nothing if it is not there today.
function mini_changes.now(name)
	return open[name]
end

-- What is there today, in the order it was added.
function mini_changes.all()
	local list = {}
	for _, change in ipairs(changes) do
		list[#list + 1] = open[change.name]
	end
	return list
end

-- Brings one of the choices, by its name. The map keeps it until the server
-- starts again.
function mini_changes.open(name, wanted)
	for _, change in ipairs(changes) do
		for _, choice in ipairs(change.name == name and change.choices or {}) do
			if choice.name == wanted then
				open[name] = choice
				change.opens(choice)
				log.info(("World change: %s, %s."):format(name:gsub("_", " "), choice.name))
				return choice
			end
		end
	end
end

-- Ends one before the day does.
function mini_changes.close(name)
	open[name] = nil
end

local function draw(change)
	if math.random() * 100 < rules[change.name].chance then
		return change.choices[math.random(#change.choices)].name
	end
	return false
end

-- A server that starts twice in a day has the same twice.
on.startup(function()
	local day = date("%Y-%m-%d", days.save_before(time()))
	local kept = world.data(TODAY) or {}
	local drawn = kept.day == day and kept.drawn or {}
	for _, change in ipairs(changes) do
		if drawn[change.name] == nil or rules[change.name].chance <= 0 then
			drawn[change.name] = draw(change)
		end
		if drawn[change.name] then
			mini_changes.open(change.name, drawn[change.name])
		end
	end
	world.set_data(TODAY, { day = day, drawn = drawn })
end)

return mini_changes
