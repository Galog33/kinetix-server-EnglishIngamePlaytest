-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dolls that talk and other things to play with.
local items = include("items")

local HUGS = { "I Need a Hug", 4 }

-- One of `says` is said, with the name of the player for each %s. It turns into
-- `moves`, which becomes still by itself after what items.xml says.
-- ASSUMED(15.40): words and chances are from players (TibiaWiki).
local toys = {
	[5080] = { moves = 6568, hug = "panda teddy", says = { { "Hug me!" } } },
	[5668] = { moves = 5669, effect = "red magic", counts = { "Superstitious", 100 }, says = { -- mysterious voodoo skull
		{ "It's not winning that matters, but winning in style." },
		{ "Today's your lucky day. Probably." },
		{ "Do not meddle in the affairs of dragons, for you are crunchy and taste good with ketchup." },
		{ "That is one stupid question." },
		{ "You'll need more rum for that." },
		{ "Do or do not. There is no try." },
		{ "You should do something you always wanted to." },
		{ "If you walk under a ladder and it falls down on you it probably means bad luck." },
		{ "Never say 'oops'. Always say 'Ah, interesting!'" },
		{ "Five steps east, fourteen steps south, two steps north and seventeen steps west!" },
	} },
	[5791] = { moves = 6566, hug = "stuffed dragon", says = {
		{ "Fchhhhhh!", chance = 978 },
		{ "Zchhhhhh!", chance = 911 },
		{ "Aaa... CHOO!", chance = 93, effect = "fire area" },
		{ "Groaaarrr.... *cough*", chance = 17, effect = "poff" },
		{ "You... will.... burn!!", effect = "explosion hit", hurts = 1 },
	} },
	[6387] = { effect = "yellow sound", says = { { "Merry Christmas %s." } } }, -- christmas card
	[6511] = { moves = 6567, hug = "santa doll", says = {
		{ "Ho ho ho" }, { "Jingle bells, jingle bells..." }, { "Have you been naughty?" }, { "Have you been nice?" },
		{ "Merry Christmas!" }, { "Can you stop squeezing me now... I'm starting to feel a little sick." },
	} },
	[6572] = { moves = 6573, effect = "blue sound", says = { { "TOOOOOOT!" } } }, -- party trumpet
	[7183] = { moves = 7184, hug = "baby seal doll" },
	[8146] = { moves = 8147, says = { { "ARE YOU PREPARED TO FACE YOUR DESTINY?" } } }, -- oracle figurine
	[8149] = { says = {
		{ "Weirdo, you're a weirdo! Actually all of you are!" }, { "Pie for breakfast, pie for lunch and pie for dinner!" },
		{ "All hail the control panel!" }, { "I own, god owns, perfect match!" }, { "Hug me! Feed me! Hail me!" },
	} },
	[8153] = { says = {
		{ "It's news to me." }, { "News, updated as infrequently as possible!" }, { "Extra! Extra! Read all about it!" },
		{ "Fresh off the press!" },
	} },
	[8154] = { says = { { "Hail!" }, { "So cold." }, { "Run, mammoth!" } } },
	[9144] = { moves = 9145, says = { -- Epaminondas doll
		{ "Hail %s! Hail Portal Tibia!" }, { "Hauopa!" }, { "WHERE IS MY HYDROMEL?!" }, { "Yala Boom", effect = "red sound" },
	} },
	[12043] = { says = { { "For zze emperor!" }, { "Hail!" }, { "Hail %s!" } } },
	[12904] = { moves = 12905, says = { -- dread doll
		{ "Mhausheausheu! What a FAIL! Mwahaha!" }, { "Hail %s! You are wearing old socks!" },
		{ "You are so unpopular even your own shadow refuses to follow you." }, { "Have fun with FunTibia.com!" },
	} },
	[14764] = { moves = 14765, says = { { "My powers are limitless!" }, { "Hail!" } } }, -- Durin The Almighty
	[18343] = { says = { { "Hail!" }, { "Shhhhhh, please be quiet!" }, { "Books are great!! Aren't they?" } } },
	[21435] = { moves = 21436, says = { -- black knight doll
		{ "I can hear their whisperings... Revenge!" }, { "You shall feel pain and terror, %s" },
		{ "I do not need a sword to slaughter you" }, { "My sword is broken, but my spirit is not dead" },
		{ "I can say 469 and more..." }, { "My dark magic lies on the world" },
	} },
	[21947] = { says = {
		{ "Hail!" }, { "Don't be afraid of the darkness!" }, { "Feel lucky, %s!" }, { "Purrrrrrr!" },
	} },
	[21962] = { says = {
		{ "Hail! (União&Força)" }, { "Hail %s! (União&Força)" }, { "Only the real killers can touch me!" },
		{ "The path of assassin is found in death, DIE!" }, { "<FART...> Ahhh... silent and deadly..." },
	} },
	[22120] = { moves = 22121, says = { -- little adventurer doll
		{ "Silence! I smell something!" }, { "Let me guide you, %s!" }, { "I have a bad feeling about this." },
		{ "For concrete information visit TibiaGuias.com.br." }, { "Watch your steps - we found the pit latrine." },
	} },
}

on.use({
	type = items.types(toys),
	run = function(use)
		local player, toy, at = use.player, toys[use.item:type()], use.item:position()
		local line = toy.says and items.draw(toy.says) or {}
		if line[1] then
			player:say((line[1]:gsub("%%s", player:name())), at)
		end
		local effect = line.effect or toy.effect
		if effect then
			world.effect(at, effect)
		end
		if toy.moves then
			use.item:become(toy.moves)
		end
		if toy.hug then
			player:collect_toward(HUGS[1], toy.hug, HUGS[2])
		end
		if toy.counts then
			player:count_toward(toy.counts[1], toy.counts[2])
		end
		if line.hurts then
			player:hurt(line.hurts)
		end
	end,
})

------------------------------------------------------------- only while worn

local HEAD, FINGER = 1, 9

on.use({
	type = 6578, -- party hat
	run = function(use)
		if use.player:worn(HEAD) ~= use.item then
			return false
		end
		world.effect(use.player:position(), "gift")
		use.player:count_toward("Party Animal", 200)
	end,
})

on.use({
	type = 21955, -- sweetheart ring
	run = function(use)
		if use.player:worn(FINGER) ~= use.item then
			return false
		end
		world.effect(use.player:position(), "hearts")
	end,
})

------------------------------------------------------------ things that burst

local fireworks = { "yellow fireworks", "red fireworks", "blue fireworks" }

on.use({
	type = 6576, -- fireworks rocket
	run = function(use)
		local player, at = use.player, use.item:position()
		local in_pocket = use.item:carrier() ~= nil
		if not use.item:remove(1) then
			return
		end
		player:count_toward("Fireworks in the Sky", 250)
		if not in_pocket then
			return world.effect(at, fireworks[math.random(#fireworks)])
		end
		world.effect(at, "fire area")
		world.effect(at, "burning")
		player:say("Ouch! Rather place it on the ground next time.")
		player:count_toward("Rocket in Pocket", 3)
		player:hurt(10)
	end,
})

on.use({
	type = 906, -- a present that explodes
	run = function(use)
		if use.item:remove(1) then
			use.player:say("KABOOOOOOOOOOM!")
			world.effect(use.player:position(), "fire area")
			use.player:achieve("Joke's on You")
		end
	end,
})

-- Played with someone; the vessel breaks.
local vessels = {
	[37572] = "gazharagoth",
	[37573] = "ferumbras",
	[37574] = "mad mage",
	[37575] = "horestis",
	[37576] = "devovorga",
}

on.use({
	type = items.types(vessels),
	run = function(use)
		local effect = vessels[use.item:type()]
		if not use.target or not use.target:is_player() then
			return false
		elseif use.item:remove(1) then
			world.effect(use.target:position(), effect)
		end
	end,
})

on.use({
	type = 3002, -- voodoo doll
	run = function(use)
		local player, victim = use.player, use.target
		if not victim or not victim:is_player() then
			return false
		elseif math.random(100) > 5 then
			return player:say("You concentrate on your victim, hit the needle in the doll.......but nothing happens.", nil, player)
		end
		player:say("You concentrate on your victim and hit the needle in the doll.", nil, player)
		world.effect(victim:position(), "blood", player)
		player:achieve("Dark Voodoo Priest")
	end,
})

-- Turns someone into an animal for a moment. When it breaks, a mad sheep may
-- come out, for each character only once in twelve hours.
-- ASSUMED(15.40): how long it lasts and how often it breaks.
local SPELLWAND, SHAPES = 651, { "Rat", "Green Frog", "Chicken" }
local SHAPE_LASTS, BREAKS, SHEEP, SHEEP_WAIT = 10, 10, 75, 12 * 3600 -- seconds and percents

on.use({
	type = SPELLWAND,
	run = function(use)
		local player, target = use.player, use.target
		if not target or target:is_item() then
			return false
		elseif world.tile(player:position()):is_protected() or world.tile(use.at):is_protected() then
			return player:refuse("This action is not permitted in a protection zone.")
		end
		if target:is_player() then
			target:disguise(SHAPES[math.random(#SHAPES)], SHAPE_LASTS)
		end
		world.effect(use.at, "blue magic")
		if math.random(100) > BREAKS or not use.item:remove(1) then
			return
		end
		local at = player:position()
		world.effect(at, "poff")
		player:message("Your spellwand broke.")
		if player:wait_left("spellwand") == 0 and math.random(100) <= SHEEP and world.monster("Mad Sheep", at) then
			player:start_wait("spellwand", SHEEP_WAIT)
		end
	end,
})

-- A golden fish of the sea fits in a bowl, with some luck.
local EMPTY_BOWL, GOLDFISH_BOWL, SMALL_FISH = 5928, 5929, 5553

on.use({
	type = EMPTY_BOWL,
	run = function(use)
		local tile = use.at and world.tile(use.at)
		if not tile or not tile:item(SMALL_FISH) then
			return false
		elseif math.random(10) > 1 then
			return use.player:say("The golden fish escaped.")
		end
		use.player:say("You catch a golden fish in the bowl.")
		use.item:become(GOLDFISH_BOWL)
		use.player:achieve("Silent Pet")
		world.effect(tile.position, "blue magic")
	end,
})

on.use({
	type = { 2974, 2980, 21323 }, -- water pipes
	run = function(use)
		world.effect(use.item:position(), "poff")
	end,
})
