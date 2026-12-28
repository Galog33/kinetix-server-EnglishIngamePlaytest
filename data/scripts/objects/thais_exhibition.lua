-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The exhibition below Thais: what fans of the game made, each with a lever
-- that wakes it up for some seconds.
--
--   shows   what it looks like while it is awake
--   other   what it turns into with every use, there and back
--   says    one of these, with "%s" for the name of the player
local at = world.position

local LEVER, PULLED, RESTS = 2772, 2773, 6 -- seconds

local exhibits = {
	{ -- friendship amulet
		lever = at(32399, 32209, 9), stands = at(32399, 32208, 9), type = 9802,
		says = {
			"Hail %s, my friend!",
			"Friends forever!",
			"Look, how our friendship shines!",
			"Hail Tibiafriends!",
		},
	},
	{ -- hand puppets
		lever = at(32412, 32204, 9), stands = at(32411, 32204, 9), type = 9189,
		says = {
			"Why so serious?",
			"These are not the puppets you are looking for...",
			"May the roleplay be with you.",
			"An age of roleplay, and all will know, that three hundred puppets gave their last breath to defend it!",
			"They stoles it! Sneaky little puppetses!",
			"There was a dream that was roleplay. You could only whisper it. Anything more than a whisper and it would vanish.",
		},
	},
	{ -- epaminondas doll
		lever = at(32414, 32201, 9), stands = at(32414, 32200, 9), type = 9144, shows = 9145,
		says = {
			"Hauopa!",
			{ text = "Yala Boom", effect = "red sound" },
			"Hail Portal Tibia!",
		},
	},
	{ -- norseman doll
		lever = at(32435, 32197, 9), stands = at(32434, 32197, 9), type = 8154,
		says = {
			"Hail TibiaNordic!",
			"So cold...",
			"Run, mammoth!",
		},
	},
	{ -- bookworm doll
		lever = at(32438, 32191, 9), stands = at(32438, 32190, 9), type = 18343,
		says = {
			"Hail Tibia Library!",
			"Shhhhhh, please be quiet!",
			"Books are great!! Aren't they?",
		},
	},
	{ -- golden newspaper
		lever = at(32430, 32191, 9), stands = at(32430, 32190, 9), type = 8153,
		says = {
			"It's news to me.",
			"News, updated as infrequently as possible!",
			"Extra! Extra! Read all about it!",
			"Fresh off the press!",
		},
	},
	{ -- tibiacity encyclopedia
		lever = at(32404, 32195, 9), stands = at(32403, 32195, 9), type = 8149,
		says = {
			"I own, Tibiacity owns, perfect match!",
			"Weirdo, you're a weirdo! Actually all of you are!",
			"All hail the control panel!",
			"Pie for breakfast, pie for lunch and pie for dinner!",
			"Hug me! Feed me! Hail me!",
		},
	},
	{ -- golden falcon
		lever = at(32399, 32200, 9), stands = at(32399, 32199, 9), type = 8148, shows = 8175,
		says = {
			"Oh, when I get my claws on you...",
			"Let's hunt, %s!",
			"Hail TibiaBR.com! Flap! Flap!",
		},
	},
	{ -- dragon goblet
		lever = at(32440, 32201, 10), stands = at(32440, 32200, 10), type = 10477,
		says = {
			"I WILL PROTECT YOUR KNOWLEDGEZZZ.",
			"FCHHH - FEEEEED ME AT TIBIAVENEZUELA.COM",
			"I SENSE WISDOM...HUMILITY...AND...PERSEVERANCE!!!",
			"MAY MY ETERNAL FLAME BE YOUR SHIELD AND PATH OF SUCCESS, %s!",
		},
	},
	{ -- ferumbras doll
		lever = at(32456, 32201, 10), stands = at(32456, 32200, 10), type = 10798,
		says = {
			"Mwahaha!",
			"NO ONE WILL STOP ME THIS TIME!",
			"THE POWER IS IN TIBIOPEDIA!",
			"THE POWER IS MINE!",
		},
	},
	{ -- frozen heart
		lever = at(32468, 32201, 10), stands = at(32468, 32200, 10), type = 12041, shows = 12042,
		says = {
			"Could a dead, frozen heart beat again? It felt like mine was about to.",
			"The world was born from Tibiasula's love.",
			"Look after TibiaTR's frozen heart. I've left it with you.",
			"Hail TibiaTR.net!",
		},
	},
	{ -- draken doll
		lever = at(32476, 32201, 10), stands = at(32476, 32200, 10), type = 12043,
		says = {
			"For zze emperor!",
			"Hail TibiaJourney.com!",
			"Hail %s!",
		},
	},
	{ -- music box
		lever = at(32484, 32201, 10), stands = at(32484, 32200, 10), type = 12045, other = 12046,
	},
	{ -- durin the almighty
		lever = at(32496, 32201, 10), stands = at(32496, 32200, 10), type = 14764,
		says = {
			"My powers are limitless!",
			"Hail Tibia Bariloche!",
		},
	},
	{ -- dragon eye
		lever = at(32512, 32201, 10), stands = at(32512, 32200, 10), type = 16262,
		says = {
			"Do not trade me!",
			"Hail %s!",
			"Hail Tibia-Market!",
		},
	},
	{ -- memory box
		lever = at(32517, 32197, 10), stands = at(32516, 32197, 10), type = 19397, shows = 19398,
		says = {
			"Uploading to TibiaEvents.... processing...",
			'Say "Rat CHeese!"',
			"I got the perfect shot!",
			"Hold still...got it!",
			"Look at this one! Wasn't this your first battle with a dragon?",
			"This picture reminds me of the latest event.",
		},
	},
	{ -- noble sword
		lever = at(32512, 32191, 10), stands = at(32512, 32190, 10), type = 16275, shows = 16276,
	},
	{ -- medusa skull
		lever = at(32504, 32191, 10), stands = at(32504, 32190, 10), type = 14762,
		says = {
			"I will petrify thisss moment! Sstonesss are forever!!!",
			"Where isss my body?!? I'll kill you!!!",
		},
	},
	{ -- mathmaster shield
		lever = at(32496, 32191, 10), stands = at(32496, 32190, 10), type = 14760, shows = 14761,
		says = {
			{ effect = "energy loss" },
		},
	},
	{ -- imortus
		lever = at(32489, 32197, 10), stands = at(32488, 32197, 10), type = 12811, shows = 12812,
		says = {
			"Now you will see, %s!",
			"More eyes for many numbers!",
			"594!? So easy...",
			"Numbers for Exhiti...",
		},
	},
	{ -- old radio
		lever = at(32484, 32191, 10), stands = at(32484, 32190, 10), type = 12813, other = 12814,
		says = {
			"Now Tibia bffff... has sound.",
			"Hail bffff... RadioTibia!",
			"Hello bffff... %s.",
		},
	},
	{ -- epic wisdom
		lever = at(32476, 32191, 10), stands = at(32476, 32190, 10), type = 12809,
		says = {
			{ text = "MY BRAIN... TOO MUCH... KNOWLEDGE! AAAAH!", stuns = "stun" },
			"Excalibug is lying at the heart of every true fighter.",
			"Fire is fascinating. But whether it is going to light your path or burning you till death, you can never tell.",
		},
	},
	{ -- dread doll
		lever = at(32468, 32191, 10), stands = at(32468, 32190, 10), type = 12904,
		says = {
			"Mhausheausheu! What a FAIL! Mwahaha!",
			"Hail %s! You are wearing old socks!",
			"You are so unpopular even your own shadow refuses to follow you.",
			"Have fun with FunTibia.com!",
		},
	},
	{ -- phoenix statue
		lever = at(32461, 32197, 10), stands = at(32460, 32197, 10), type = 4115,
		says = {
			"Come closer, I will show some Tibian mysteries to you!",
			"Feel the eternity of Tibiafans.se!",
			"%s, you are worthy to feel the power of Tibiafans.se! HAIL TIBIAFANS!",
		},
	},
	{ -- orcs jaw shredder
		lever = at(32456, 32191, 10), stands = at(32456, 32190, 10), type = 10800,
		says = {
			"Hail %s!",
			"Hail TibiaSpy.com!",
			"Wrrrzzzgggrrzzzz...",
			"Yummy...",
		},
	},
	{ -- bag of oriental spices
		lever = at(32448, 32191, 10), stands = at(32448, 32190, 10), type = 10817,
		says = {
			"According to tibia-wiki.net, Jalapeño Peppers are as hot and famous as the place they come from - Ankrahmun.",
			"According to tibia-wiki.net, a Bulb of Garlic is a great spice AND protection against vampires.",
			"According to tibia-wiki.net, star and sling herbs taste like cinnamon and vanilla.",
		},
	},
	{ -- tibioras box
		lever = at(32440, 32191, 10), stands = at(32440, 32190, 10), type = 3997, shows = 4010,
		says = {
			"Click! You don't seem experienced enough to open this properly.",
			"Click! The box won't open for you.",
			"Click! This item is too precious for a newbie. You are unable to open it.",
		},
	},
}

local function back(place, from, into)
	local tile = world.tile(place)
	local item = tile and tile:item(from)
	if item then
		item:become(into)
	end
end

for _, exhibit in ipairs(exhibits) do
	on.use({
		position = exhibit.lever,
		run = function(use)
			local tile, player = world.tile(exhibit.stands), use.player
			local is_awake = use.item:type() == PULLED
			local piece = tile and (tile:item(exhibit.type) or (exhibit.other and tile:item(exhibit.other)))
			if is_awake or not piece then
				return
			end
			-- What turns there and back speaks only before it is changed.
			local speaks = exhibit.says and piece:type() == exhibit.type
			local said = speaks and exhibit.says[math.random(#exhibit.says)]
			if type(said) == "string" then
				said = { text = said }
			end
			if said and said.text then
				player:say((said.text:gsub("%%s", player:name())), exhibit.stands)
			end
			if said and said.effect then
				world.effect(exhibit.stands, said.effect)
			end
			if said and said.stuns then
				world.effect(player:position(), said.stuns)
			end
			use.item:become(PULLED)
			after(RESTS * 1000, back, exhibit.lever, PULLED, LEVER)
			if exhibit.other then
				piece:become(piece:type() == exhibit.type and exhibit.other or exhibit.type)
			elseif exhibit.shows then
				piece:become(exhibit.shows)
				after(RESTS * 1000, back, exhibit.stands, exhibit.shows, exhibit.type)
			end
		end,
	})
end
