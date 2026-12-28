-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The tools of secret agents do the work of many, until they jam.
-- They are no weapons: they do not break things as a machete does.
local JAMS = 5 -- in a hundred. ASSUMED(15.40): from Canary
local JAMMED = "Oh no! Your tool is jammed and can't be used for a minute."

local quests = include("tools/quests")

local common = { "rope", "shovel", "pick", "machete" }
local only_quests = { crowbar = true, spoon = true }
-- The type that follows each is the jammed one.
local tools = {
	[9594] = { "kitchen_knife", "spoon" }, -- sneaky stabber of eliteness
	[9596] = { "scythe", "sickle", "juice_squeezer" }, -- squeezing gear of girlpower
	[9598] = { "kitchen_knife", "crowbar" }, -- whacking driller of fate
}

for type, others in pairs(tools) do
	local names, works = {}, {}
	for _, list in ipairs({ common, others }) do
		for _, name in ipairs(list) do
			names[#names + 1] = name
			if not only_quests[name] then
				works[#works + 1] = include("tools/" .. name)
			end
		end
	end

	on.use({
		type = type,
		run = function(use)
			if math.random(100) <= JAMS then
				use.item:become(type + 1)
				use.player:say(JAMMED)
				use.player:count_toward("Bad Timing", 10)
				return true
			end
			for _, name in ipairs(names) do
				if quests.serve(name, use) then
					return true
				end
			end
			for _, work in ipairs(works) do
				if work(use) then
					return true
				end
			end
			return false
		end,
	})

	on.use({
		type = type + 1,
		run = function(use)
			use.player:say(JAMMED)
		end,
	})
end
