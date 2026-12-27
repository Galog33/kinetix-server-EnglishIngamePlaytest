-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Objects that open a window of the game.
local windows = {
	["market"] = { 12903 },
	["stash"] = { 28750 },
	["forge"] = { 37122, 37128, 37129, 37131, 37132, 37133, 37153, 37157 },
	["daily reward"] = { 25720, 25721, 25722, 25723, 25802, 25803 },
}

for window, types in pairs(windows) do
	on.use({
		type = types,
		run = function(use)
			use.player:open(window, use.item:position())
		end,
	})
end

-- Statues that train a skill while the player is away; shielding always goes
-- along. Free accounts may use them since October of 2024.
local statues = {
	[16198] = "sword",
	[16199] = "axe",
	[16200] = "club",
	[16201] = "distance",
	[16202] = "magic",
	[50296] = "fist",
}
local ALL_SKILLS = 52963 -- the player chooses. ASSUMED(15.40): number of the object

on.use({
	type = { 16198, 16199, 16200, 16201, 16202, 50296, ALL_SKILLS },
	run = function(use)
		if not use.player:may_leave() then
			return false
		end
		local skill = statues[use.item:type()]
		if skill then
			use.player:train_away(skill)
		else
			use.player:open("training", use.item:position())
		end
	end,
})

local BOOK = 11441

on.use({
	type = BOOK,
	run = function(use)
		use.player:show_text(BOOK, table.concat({
			"Information on Offline Training:",
			" 1. Free accounts train more slowly than Premium accounts, up to skill level 50 and magic level 30.",
			" 2. Choose a skill you'd like to train. Shielding is ALWAYS included.",
			" 3. If you're not sure which statue trains what, read the inscriptions.",
			" 4. Use a statue to be logged out of the game and train the skills associated with that statue.",
			" 5. When you log back into the game, your skills will have improved depending on how long you trained.",
			" 6. You have to be logged out of the game for at least 10 minutes in order for the training to take effect.",
			" 7. After 12 hours of constant offline training, your skills will not improve any further. Similar to stamina, your training bar will regenerate if you are not training offline.",
		}, "\n"))
	end,
})
