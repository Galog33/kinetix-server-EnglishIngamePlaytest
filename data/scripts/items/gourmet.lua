-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dishes that do more than feed, and cupcakes.
-- ASSUMED(15.40): what they do and say was told by players (TibiaWiki).
local items = include("items")

local MINUTE, HOUR, DAY = 60, 3600, 86400
local EATING = 2803 -- sound
-- Dishes of the same slot take the place of each other.
local MAGIC, MELEE, DISTANCE, SHIELDING, FISHING = 4, 5, 6, 7, 8

local function strength(slot, plus)
	return function(player)
		player:strengthen({ slot = slot, lasts = HOUR, plus = plus })
	end
end

local function health(part)
	return function(player)
		player:heal(math.floor(player:max_health() * part))
	end
end

local function mana(part)
	return function(player)
		player:fill_mana(math.floor(player:max_mana() * part))
	end
end

-------------------------------------------------------- dishes of their own

local helmets = { [5460] = true, [11585] = true, [13995] = true }

-- Walking under water, movements/drowning.lua asks for this wait.
local function shrimp_bake(player)
	local helmet = player:worn(1)
	if not helmet or not helmets[helmet:type()] then
		player:message("You should only eat this dish when wearing a helmet of the deep or a depth galea and walking underwater.")
		return false
	end
	player:start_wait("coconut-shrimp-bake", DAY)
	player:message(("Your underwater walking speed while wearing a %s has increased for twenty-four hours."):format(helmet:name()))
end

local GULPS = 4

-- Each player counts its own gulps; the pot is empty after the last one.
local function blackjack(player)
	local left = player:data("pot-of-blackjack") or 0
	left = (left > 0 and left or GULPS) - 1
	player:heal(5000)
	player:set_data("pot-of-blackjack", left > 0 and left or nil)
	if left > 0 then
		player:message("You take a gulp from the large bowl, but there's still some blackjack in it.")
		return "keep"
	end
	player:message("You take the last gulp from the large bowl. No leftovers!")
end

-- Rings as they are worn, and as ten more of them are given.
local rings = {
	[3086] = 3049, [3087] = 3050, [3088] = 3051, [3089] = 3052, [3090] = 3053, -- stealth, power, energy, life, time
	[3094] = 3091, [3095] = 3092, [3096] = 3093, -- sword, axe, club
	[3099] = 3097, [3100] = 3098, -- dwarven, healing
	[6300] = 6299, [12670] = 12669, [16264] = 16114, -- death, star, prismatic
}

local function mangonaise(player, item)
	local ring = player:worn(9)
	local plain = ring and rings[ring:type()]
	if not plain then
		player:message("You can only drink this elixir while wearing a time-based ring you'd like to charge.")
		return false
	end
	if not items.trade(player, { item = item, gives = { { plain, 10 } } }) then
		return false
	end
	player:message(("Your %s multiplied!"):format(ring:name()))
	return "paid"
end

-- Little by little, 364 of health in all.
local function ill(name)
	local hits = {}
	for index = 1, 14 do
		hits[index] = 26
	end
	return function(player)
		player:sicken({ ill = name, hits = hits, every = 4 })
	end
end

-- ASSUMED(15.40): players tell what it may do; how often is a guess, except
-- that harm is rare and the pumpkin rarer.
local candy = {
	{ chance = 1650, run = strength(MELEE, { melee = 3 }) },
	{ chance = 1650, run = strength(DISTANCE, { distance = 3 }) },
	{ chance = 1650, run = strength(SHIELDING, { shielding = 6 }) },
	{ chance = 1650, run = strength(MAGIC, { magic = 3 }) },
	{ chance = 1650, run = function(player) player:hasten({ plus = 50, lasts = HOUR }) end },
	{ chance = 1650, run = function(player) player:hide(10 * MINUTE) end },
	{ chance = 10, run = function(player)
		player:disguise("The Mutated Pumpkin", HOUR)
		player:shine({ level = 6, color = 198, lasts = HOUR })
	end },
	{ chance = 15, hurts = true, run = ill("poison") },
	{ chance = 15, hurts = true, run = ill("curse") },
	{ chance = 15, hurts = true, run = ill("dazzle") },
	{ chance = 15, hurts = true, run = ill("fire") },
	{ chance = 15, hurts = true, run = ill("freezing") },
	{ chance = 15, hurts = true, run = ill("drowning") },
}

local function candy_ball(player)
	local effect = items.draw(candy)
	effect.run(player)
	player:message(effect.hurts and "OUCH! That had somewhat undesired effects. Tasted great though!"
		or "You're not exactly sure what it did, but you feel different. Tasted great though!")
end

------------------------------------------------------------------- the menu

-- `run` does what the dish does. It returns false to refuse, "keep" if there
-- is some left and "paid" if it took the dish itself.
local dishes = {
	-- Jean Pierre's
	[9079] = { says = "Gulp.", text = "You were healed completely.", run = health(1) },
	[9080] = { says = "Chomp.", text = "You were cured from all negative conditions.", run = function(player) player:cure() end },
	[9081] = { says = "Chomp.", text = "Your shielding is improved for one hour.", effect = "fire attack", run = strength(SHIELDING, { shielding = 10 }) },
	[9082] = { says = "Chomp.", text = "Your magic level increases for one hour.", run = strength(MAGIC, { magic = 5 }) },
	[9083] = { says = "Slurp.", text = "You don't really know what this did to you, but suddenly you feel very happy.", effect = "hearts", run = function() end },
	[9084] = { says = "Yum.", text = "Your melee skills increase for one hour.", run = strength(MELEE, { melee = 10 }) },
	[9085] = { says = "Munch.", text = "This hot and spicy meal makes you run really fast for one hour.", run = function(player) player:hasten({ plus = 100, lasts = HOUR }) end },
	[9086] = { says = "Chomp.", text = "Your mana was refilled completely.", run = mana(1) },
	[9087] = { says = "Mmmm.", text = "Your distance skill is improved for the next hour.", run = strength(DISTANCE, { distance = 10 }) },
	[9088] = { says = "Smack.", text = "You suddenly feel like the best fisherman in the whole world.", run = strength(FISHING, { fishing = 50 }) },
	[11584] = { says = "Yum.", run = shrimp_bake },
	[11586] = { says = "Gulp.", run = blackjack },
	[11587] = { says = "Smack.", run = candy_ball },
	[11588] = { says = "Slurp.", run = mangonaise },
	-- of hirelings
	[29408] = { says = "Chomp.", hireling = true, run = strength(0, { shielding = 7 }) },
	[29409] = { says = "Yummm.", hireling = true, run = strength(0, { distance = 7 }) },
	[29410] = { says = "Munch.", hireling = true, run = strength(0, { magic = 3 }) },
	[29411] = { says = "Munch.", hireling = true, run = strength(0, { melee = 3 }) },
	[29412] = { says = "Yummm.", hireling = true, run = function(player) player:hasten({ plus = 80, lasts = HOUR }) end },
	[29413] = { says = "Mmmmm.", hireling = true, run = strength(0, { fishing = 30 }) },
	[29414] = { says = "Munch.", hireling = true, run = health(0.3) },
	[29415] = { says = "Chomp.", hireling = true, run = mana(0.3) },
	[29416] = { says = "Blurg.", hireling = true, run = function() end },
	-- cupcakes, each with a wait of its own
	[28484] = { says = "Mmmm.", text = "Your mana has been refilled.", wait = "blueberry-cupcake-cooldown", run = mana(1) },
	[28485] = { says = "Mmmm.", text = "Your health has been refilled.", wait = "strawberry-cupcake-cooldown", run = health(1) },
	[28486] = { says = "Mmmm.", text = "You feel more focused.", wait = "lemon-cupcake-cooldown", run = strength(0, { distance = 10 }) },
}

on.use({
	type = items.types(dishes),
	run = function(use)
		local player, kind = use.player, use.item:type()
		local dish = dishes[kind]
		local wait = dish.wait or "special-foods-cooldown"
		if player:wait_left(wait) > 0 then
			return player:refuse(dish.hireling and "You're still too full to eat any gourmet dishes for a while."
				or "You need to wait before using it again.")
		end
		local result = dish.run(player, use.item)
		if result == false then
			return
		end
		if result ~= "keep" and result ~= "paid" then
			use.item:remove(1)
		end
		player:start_wait(wait, 10 * MINUTE, { food = kind })
		if dish.text then
			player:message(dish.text)
		end
		player:say(dish.says)
		if not dish.hireling and not dish.wait then
			world.effect(player:position(), dish.effect or "green magic")
		end
		world.sound(player:position(), EATING)
	end,
})

on.use({
	type = 8194, -- garlic bread
	run = function(use)
		use.player:say("After taking a small bite you decide that you don't want to eat that.")
	end,
})
