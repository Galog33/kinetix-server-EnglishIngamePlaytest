-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Loads the content of the game, in the order its parts need each other.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes

-- The part of `debug` that scripts use to name the file they are in.
debug = {
	getinfo = function()
		return { source = "@" .. (kinetix.file() or "?"), short_src = kinetix.file() or "?", currentline = 0 }
	end,
	traceback = function(text)
		return tostring(text or "")
	end,
	sethook = function() end,
}

-- One choice in place of the two that Canary has for the pouch of the store.
parts.settings.TOGGLE_GOLD_POUCH_ALLOW_ANYTHING = nil
parts.settings.TOGGLE_GOLD_POUCH_QUICKLOOT_ONLY = nil
parts.settings.GOLD_POUCH_MODE = { "goldPouchMode", "gold" }
-- What the engine reads is by kinetix-data/src/rules.rs, with the same values
-- for what is not said.
parts.settings.STARTING_TOWN = { "startingTown", "Newhaven" }
parts.settings.PROTECTION_LEVEL = { "protectionLevel", 8 }
parts.settings.PREMIUM_BONUS_EXP = { "premiumBonusExp", 0 }
parts.settings.PREMIUM_BONUS_LOOT = { "premiumBonusLoot", 0 }
parts.settings.PREMIUM_BONUS_SKILL = { "premiumBonusSkill", 0 }
parts.settings.PREMIUM_FAMILIAR_COOLDOWN_REDUCTION = { "premiumFamiliarCooldownReduction", 0 }

-- They were in settings.toml once. The server opens with them and tells that
-- they do nothing, or what took their place.
local RETIRED = {
	depotBoxes = true,
	experienceDisplayRates = true,
	forgeAmountMultiplier = true,
	forgeInfluencedLimit = true,
	lowLevelBonusExp = "helps_beginners, in config.toml",
	loyaltyBonusPercentageMultiplier = true,
	loyaltyEnabled = true,
	maxDamageReflection = true,
	maxElementalResistance = true,
	minElementalResistance = true,
	pzLocked = true,
	rateBossHealth = true,
	skulledDeathLoseStoreItem = true,
	sortLootByChance = true,
	staminaGreenDelay = true,
	staminaPzGain = "[resting], in systems/daily-reward/daily-reward.toml",
	staminaTrainer = true,
	staminaTrainerDelay = true,
	staminaTrainerGain = true,
	timeBetweenExActions = true,
	toggleCyclopediaHouseAuction = true,
	vipBonusExp = "premiumBonusExp",
	vipBonusLoot = "premiumBonusLoot",
	vipBonusSkill = "premiumBonusSkill",
	vipFamiliarTimeCooldownReduction = "premiumFamiliarCooldownReduction",
	vipStayOnline = true,
	vipSystemEnabled = true,
}

local function told_retired(path, name)
	local instead = RETIRED[name]
	if not instead then
		return false
	end
	native.log("warn", instead == true and ("%s: '%s' does nothing any more and may be taken out"):format(path, name)
		or ("%s: '%s' does nothing any more; use %s"):format(path, name, instead))
	return true
end

local function choose_pouch(path)
	local function chosen(setting)
		local value = parts.config[setting[1]]
		return value == nil and setting[2] or value
	end
	local mode, most = chosen(parts.settings.GOLD_POUCH_MODE), chosen(parts.settings.LOOTPOUCH_MAXLIMIT)
	local problem = native.set_pouch(mode, most)
	if problem then
		error(("%s: %s"):format(path, problem), 0)
	end
end

local function read_settings(folder)
	local path = folder .. "/settings.toml"
	local kinds = {}
	for _, setting in pairs(parts.settings) do
		kinds[setting[1]] = type(setting[2])
	end
	for name, value in pairs(native.read_settings(path, false)) do
		local kind = kinds[name]
		if told_retired(path, name) then
			goto continue
		elseif not kind then
			error(("%s: there is no setting '%s'"):format(path, name), 0)
		elseif type(value) ~= kind then
			error(("%s: '%s' is a %s, not a %s"):format(path, name, kind, type(value)), 0)
		end
		parts.config[name] = value
		::continue::
	end
	native.keep_potions(parts.config.removeChargesFromPotions == false)
	native.share_prey_luck(parts.config.partyShareLootBoosts and parts.config.partyShareLootBoostsDimishingFactor or nil)
	choose_pouch(path)
end

-- What needs the quests and the rules to be known.
local function follow_rules()
	parts.hazard.after_library()
	parts.soulpit.after_library()
	parts.feats.after_library()
end

return function(folder)
	read_settings(folder)
	-- Scripts ask for the events of today as they are read.
	parts.boards.follow_server_save()
	parts.folder = folder

	-- Scripts read what is in the folder and leave it as it is. They have no
	-- way to run programs.
	local open = io.open
	io = {
		close = function(file)
			return file and file:close()
		end,
		open = function(path, mode)
			if mode and mode:find("[wa+]") then
				return nil, "scripts do not write files"
			end
			if not path:match("^%a:") and path:sub(1, 1) ~= "/" then
				path = folder .. "/" .. path
			end
			local place = path:gsub("\\", "/")
			local inside = place:sub(1, #folder + 1):lower() == folder:lower() .. "/"
			if not inside or place:find("..", 1, true) then
				return nil, "scripts read only what is in their folder"
			end
			return open(path, mode)
		end,
	}
	os = { time = os.time, date = os.date, clock = os.clock, difftime = os.difftime }
	-- `require` would give the ones that were there before.
	package.loaded.io, package.loaded.os = io, os
	-- What was compiled elsewhere is not checked by anyone.
	local read_text = loadstring
	local function text_only(source, name)
		if type(source) ~= "string" or source:sub(1, 1) == "\27" then
			return nil, "only the text of a script can be loaded"
		end
		return read_text(source, name)
	end
	loadstring = text_only
	load = function(source, name, _, scope)
		if type(source) == "function" then
			local pieces = {}
			for piece in source do
				if piece == "" then
					break
				end
				pieces[#pieces + 1] = piece
			end
			source = table.concat(pieces)
		end
		local chunk, reason = text_only(source, name)
		return chunk and scope and setfenv(chunk, scope) or chunk, reason
	end

	local function short(path)
		return path:sub(1, #folder + 1) == folder .. "/" and path:sub(#folder + 2) or path
	end

	local function compile(path)
		if not path:match("^%a:") and path:sub(1, 1) ~= "/" then
			path = folder .. "/" .. path
		end
		return kinetix.compile(path, short(path))
	end

	loadfile = compile

	function dofile(path)
		local chunk, reason = compile(path)
		if not chunk then
			error(reason, 0)
		end
		return chunk()
	end

	local function run(path)
		local chunk, reason = compile(path)
		kinetix.run_file(chunk, reason, short(path))
	end

	local function run_folder(path, is_library)
		for _, file in ipairs(native.files(path)) do
			local parent, name = file:match("([^/]+)/([^/]+)$")
			local other = not is_library and parent == "lib"
			if name:sub(1, 1) ~= "#" and not other then
				run(file)
			end
		end
	end

	package.path = folder .. "/?.lua"

	parts.achievements.read(folder)
	parts.feats.read(folder)
	parts.difficulty.read(folder)
	parts.soulpit.read(folder)
	parts.storages.read(folder)
	for _, problem in ipairs(native.mark_places(folder .. "/systems")) do
		native.log("warn", "map: " .. problem)
	end
	classes.close()
	math.randomseed(os.time())
	follow_rules()
	parts.boards.after_modules()
	parts.monsters.reading(function()
		run_folder(folder .. "/monsters")
	end)
	parts.npcs.reading(function()
		run_folder(folder .. "/npcs/lib", true)
		run_folder(folder .. "/npcs")
	end)
	parts.records.after_scripts()
	parts.soulpit.after_scripts()
	parts.echoes.after_scripts()
	parts.hirelings.after_scripts()
	parts.follow_arrivals()
	table.insert(kinetix.after_loading, parts.monsters.finish)
	table.insert(kinetix.after_loading, parts.npcs.finish)
	table.insert(kinetix.after_loading, kinetix.check_monsters)
	classes.loading = false
end
