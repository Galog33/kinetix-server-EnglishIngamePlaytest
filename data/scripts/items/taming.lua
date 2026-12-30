-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Items that tame the monster they are used on, which becomes a mount.
--
--   of       the monster
--   mount    as its name is in items/mounts.toml
--   chance   how often it works, in a hundred. ASSUMED(15.40): nobody knows them
--   says     when it works
--   flees    the monster runs away, breaks: the item is lost, stays: nothing
--            happens. When it fails, one of those it has comes by chance
--   cursed   said instead to who is under a curse
local items = include("items")

local taming = {
	[54638] = { -- skewered fish. ASSUMED(15.40): what is said
		of = "Jaracal", mount = "Jaracal", chance = 40, achievement = "Six Steps Ahead", says = "You tamed the jaracal.",
		flees = "The jaracal bit you and ran away.",
	},
	[5907] = { -- slingshot
		of = "Bear", mount = "War Bear", chance = 20, achievement = "Bearbaiting", says = "You have tamed the war bear.",
		flees = "The bear ran away.", stays = "The bear is trying to hit you with its claws.",
		breaks = "Oh no! The slingshot broke.",
	},
	[12260] = { -- hunting horn
		of = "Boar", mount = "Rapid Boar", chance = 40, achievement = "Pig-Headed", says = "You tamed the wild boar.",
		flees = "The boar ran away.", stays = "The boar is refusing to obey the hunting horn.",
		breaks = "Oh no! The hunting horn broke.",
	},
	[12304] = { -- maxilla maximus
		of = "Undead Cavebear", mount = "Undead Cavebear", chance = 40, achievement = "Out of the Stone Age",
		says = "You tamed the undead cavebear.",
		flees = "The undead cavebear ran away.", stays = "The undead cavebear is growling at you.",
		breaks = "Oh no! The maxilla maximus broke.",
	},
	[12306] = { -- leather whip
		of = "Midnight Panther", mount = "Midnight Panther", chance = 20, achievement = "Starless Night",
		says = "You tamed the wild panther.",
		flees = "The midnight panther ran away.", stays = "The midnight panther is growling at you.",
		breaks = "The whip broke.",
	},
	[12307] = { -- harness
		of = "Draptor", mount = "Draptor", chance = 40, achievement = "Scales and Tail", says = "You tamed the wild draptor.",
		flees = "The draptor has run away.", stays = "The wild draptor is struggling.",
		breaks = "Oh no! The harness broke.",
	},
	[12308] = { -- reins
		of = "Black Sheep", mount = "Black Sheep", chance = 25, achievement = "Little Ball of Wool",
		says = "You tamed the black sheep.",
		flees = "The black sheep ran away.", stays = "The black sheep is trying to run away.",
		breaks = "Oh no! The reins were torn.",
	},
	[12311] = { -- carrot on a stick
		of = "Terror Bird", mount = "Racing Bird", chance = 15, achievement = "Pecking Order", says = "You tamed the bird.",
		flees = "The bird ran away.", stays = "The terror bird is pecking you.",
		breaks = "Oh no, the bird ate the carrot.",
	},
	[12318] = { -- giant shrimp
		of = "Crustacea Gigantica", mount = "Titanica", chance = 40, achievement = "Fried Shrimp",
		says = "You tamed the gigantic creature.",
		flees = "The gigantic creature ran away.", stays = "The gigantic creature is trying to pinch you.",
		breaks = "The crustacea ate the shrimp.",
	},
	[12320] = { -- sweet smelling bait
		of = "Wailing Widow", mount = "Widow Queen", chance = 40, achievement = "Spin-Off",
		says = "You tamed the wailing widow.",
		flees = "The wailing widow ran away.", stays = "The wailing widow is hissing at you.",
		breaks = "Oh no! The wailing widow ate the bait.",
	},
	[12509] = { -- scorpion sceptre
		of = "Sandstone Scorpion", mount = "Scorpion King", chance = 40, achievement = "Golden Sands",
		says = "You tamed the sandstone scorpion.",
		flees = "The sandstone scorpion flees.",
		stays = "The sandstone scorpion eludes the influence of the scepter.",
		breaks = "Oh no! The sceptre broke.",
	},
	[12519] = { -- slug drug
		of = "Slug", mount = "Tiger Slug", chance = 40, achievement = "Slugging Around", says = "You drugged the slug.",
		flees = "The slug flees.", stays = "The slug slips through your grasp.",
		breaks = "This slug drug didn't seem to have any effect.",
	},
	[12546] = { -- fist on a stick
		of = "Dromedary", mount = "Dromedary", chance = 40, achievement = "Fata Morgana",
		says = "You tamed the dromedary.*blaaammm*",
		flees = "The dromedary flees.", stays = "The dromedary remains stubborn.",
		breaks = "Swinging the fist on a stick with full force, you break the stick.",
	},
	[12547] = { -- diapason
		of = "Crystal Wolf", mount = "Crystal Wolf", chance = 40, achievement = "The Right Tone",
		says = "The smooth sound of the diapason tamed the crystal wolf.",
		flees = "The wolf has run away.", breaks = "Oh no! The diapason broke.",
	},
	[12548] = { -- bag of apple slices: a player or a monster turned into a donkey
		of = "Donkey", look = 387, mount = "Donkey", chance = 40, achievement = "Loyal Lad",
		says = "Munching a large pile of apple slices tamed the donkey.",
		flees = "The donkey transformation suddenly wears off.",
		stays = "You did not manage to feed the donkey enough apple slices.",
		breaks = "You scattered all of the apple slices without any success.",
	},
	[12549] = { -- bamboo leaves
		of = "Panda", mount = "Tamed Panda", chance = 40, achievement = "Chequered Teddy", says = "You have tamed the panda.",
		flees = "The panda ran away.", breaks = "The panda ate the leaves and ran away.",
	},
	[12550] = { -- golden fir cone
		of = "Enraged White Deer", mount = "Kingly Deer", chance = 40, achievement = "Friend of Elves",
		says = "You tamed the white deer.",
		flees = "The white deer flees.", stays = "The white deer sniffs and wheezes, trying to withstand the taming.",
		breaks = "Oh no... the enraged deer angrily ripped the fir cone from your hands!",
	},
	[12802] = { -- sugar oat
		of = "Wild Horse", mount = "War Horse", chance = 15, achievement = "Lucky Horseshoe",
		says = "The horse eats the sugar oat and accepts you as its new master.",
		flees = "With its last strength the horse runs to safety.", stays = "Weeeheeeehee.",
		breaks = "The wild horse happily munches the sugar oat and runs on.",
	},
	[14142] = { -- foxtail
		of = "Manta Ray", mount = "Manta Ray", chance = 30, achievement = "Beneath the Sea",
		says = "You have tamed the manta ray.",
		flees = "The manta ray fled.", stays = "The manta ray is trying to escape.",
		breaks = "The manta ray ate the foxtail.",
	},
	[14143] = { -- four-leaf clover
		of = "Ladybug", mount = "Lady Bug", chance = 30, achievement = "Lovely Dots", says = "You tamed the lady bug.",
		flees = "The bug got scared and ran away.", stays = "The lady bug is trying to nibble you.",
		breaks = "The lady bug ate the clover.",
	},
	[16153] = { -- iron loadstone
		of = "Ironblight", mount = "Ironblight", chance = 30, achievement = "Magnetised", says = "You tamed the ironblight.",
		flees = "The ironblight managed to run away.", stays = "The ironblight fights the magnetic field.",
		breaks = "Oh no! The magnet lost its power!",
	},
	[16154] = { -- glow wine
		of = "Magma Crawler", mount = "Magma Crawler", chance = 30, achievement = "Way to Hell",
		says = "You tamed the magma crawler.",
		flees = "The magma crawler refused to drink the wine and vanishes into thin air.",
		stays = "The magma crawler is smelling the glow wine suspiciously.",
		breaks = "Argh! The magma crawler pushed you and you spilled the glow wine!",
	},
	[16155] = { -- decorative ribbon
		of = "Dragonling", mount = "Dragonling", chance = 30, achievement = "Dragon Mimicry",
		says = "The wild dragonling has accepted you as its master.",
		flees = "The dragonling fled.", stays = "The dragonling doesn't seem too impressed with your ribbon.",
		breaks = "The dragonling tore the ribbon.",
	},
	[16251] = { -- golem wrench
		of = "Modified Gnarlhound", mount = "Gnarlhound", chance = 100, achievement = "Mind the Dog!",
		says = "You now own a modified gnarlhound.",
	},
	[17858] = { -- leech
		of = "Water Buffalo", mount = "Water Buffalo", chance = 30, achievement = "Swamp Beast",
		says = "The leech appeased the water buffalo and your taming was successful.",
		flees = "The water buffalo flees.", stays = "The water buffalo ignores you.",
		breaks = "The leech slipped through your fingers and is now following the call of nature.",
	},
	[19136] = { -- nail case
		of = "Gravedigger", mount = "The Hellgrip", chance = 40, achievement = "Blacknailed", says = "You tamed the hellgrip.",
		flees = "The gravedigger got scared and ran away.", stays = "The gravedigger is trying to nibble.",
	},
	[20274] = { -- nightmare horn
		of = "Shock Head", mount = "Shock Head", chance = 30, achievement = "Personal Nightmare",
		says = "You tamed the shock head.",
		flees = "The shock head ran away.", stays = "The shock head is growling at you.",
		breaks = "Oh no! The nightmare horn broke.",
	},
	[21186] = { -- control unit
		of = "Walker", mount = "Walker", chance = 30, achievement = "Gear Up", says = "You tamed the walker.",
		stays = "The walker does not react to your control unit.",
		breaks = "This walker is incompatible with your control unit.",
	},
	[21439] = { -- Lion's Heart
		of = "Noble Lion", mount = "Noble Lion", chance = 30, achievement = "Lion King", says = "You tamed the lion.",
		flees = "The lion got scared and ran away.", stays = "The lion is trying to nibble.",
	},
	[24960] = { -- astral shaper rune, which needs some hours to regain its strength
		of = "Stone Rhino", mount = "Stone Rhino", chance = 30, achievement = "Rhino Rider",
		says = "You have tamed a stone rhino.",
		breaks = "The rune expends its power to no avail. You will have to wait until the rune regains strength.",
		into = 25059,
	},
	[27605] = { -- candle stump
		of = "Mole", mount = "Mole", chance = 30, achievement = "Up the Molehill", says = "You tamed the mole.",
		flees = "The mole ran away.", breaks = "The mole is a bit capricious. Maybe you should leave it alone.",
	},
	[28791] = { -- library ticket
		of = "Flying Book", mount = "Fleeting Knowledge", chance = 20, achievement = "Bibliomaniac",
		says = "You have converted your library ticket and receive the permission to ride a flying book.",
		flees = "The flying book doesn't want to be read. Maybe you should leave it alone.",
	},
	[30170] = { -- turquoise tendril lantern
		of = "Lacewing Moth", mount = "Lacewing Moth", chance = 20, achievement = "Lacewing Catcher",
		says = "You have tamed a lacewing moth.",
		flees = "The lacewing moth is not interested in your lantern and flies away.",
	},
	[30171] = { -- purple tendril lantern
		of = "Hibernal Moth", mount = "Hibernal Moth", chance = 20, achievement = "Moth Whisperer",
		says = "You have tamed a hibernal moth.",
		flees = "The hibernal moth is not interested in your lantern and runs away.",
	},
	[31576] = { -- Regalia of Suon, with a gryphon mask on
		of = "Gryphon", mount = "Gryphon", chance = 30, achievement = "Gryphon Rider", says = "You have tamed the gryphon.",
		flees = "The gryphon flew away.", helmet = 31369,
	},
	[34258] = { -- red silk flower
		of = "White Lion", mount = "White Lion", chance = 50, achievement = "Well Roared, Lion!",
		says = "The white lion will now accompany you as a friend and ally.",
		flees = "The white lion fled.", stays = "The white lion majestically reject the flower.",
		breaks = "The white lion ate the flower.",
	},
	[43901] = { -- toy ball
		of = "Foxmouse", mount = "Foxmouse", chance = 100, achievement = "Like Fox and Mouse",
		says = "You have tamed the foxmouse.",
		cursed = "The foxmouse senses that you are cursed and shies away. Blossoms of the purple nightshade lift the curse.",
	},
}

local HEAD = 1

local function is_wanted(given, target)
	if not target or target:is_item() then
		return false
	elseif given.look and target:look() == given.look then
		return true
	end
	return target:is_monster() and target:name() == given.of
end

local function fail(use, given)
	local ways = {}
	for _, way in ipairs({ "flees", "breaks", "stays" }) do
		if given[way] then
			ways[#ways + 1] = way
		end
	end
	local way, at = ways[math.random(#ways)], use.target:position()
	if way == "breaks" then
		if given.into then
			use.item:become(given.into)
			use.item:start_fading()
		else
			use.item:remove(1)
		end
	elseif way == "flees" then
		if use.target:is_player() then
			use.target:end_disguise()
		else
			use.target:vanish()
		end
	end
	world.effect(at, way == "breaks" and "yellow spark" or "poff")
	use.player:say(given[way])
end

on.use({
	type = items.types(taming),
	run = function(use)
		local player, target, given = use.player, use.target, taming[use.item:type()]
		if not is_wanted(given, target) or player:has_mount(given.mount) then
			return false
		elseif target:is_monster() and target:master() then
			return player:say("You can't tame a summon!")
		elseif given.helmet then
			local helmet = player:worn(HEAD)
			if not helmet or helmet:type() ~= given.helmet then
				return player:refuse("You have to look more like one of them.")
			end
		end
		if given.cursed and player:is_ill("curse") then
			return player:say(given.cursed)
		elseif math.random(100) > given.chance then
			return fail(use, given)
		elseif not player:give_mount(given.mount) then
			return
		end
		local at = target:position()
		use.item:remove(1)
		if target:is_monster() then
			target:vanish()
		else
			target:end_disguise()
		end
		player:achieve(given.achievement)
		player:achieve("Natural Born Cowboy")
		player:say(given.says)
		world.effect(at, "green magic")
	end,
})

------------------------------------------------------------------- machines

local TIN_KEY, GOLDEN_CAN, WIND_UP_KEY = 12305, 12801, 37397
local machines = {
	[TIN_KEY] = {
		of = 12319, mount = "Tin Lizzard", chance = 40, achievement = "Knock on Wood",
		sound = "Krkrkrkrk", says = "You wind up the tin lizzard.", breaks = "The key broke inside.",
	},
	[GOLDEN_CAN] = {
		of = 12800, mount = "Uniwheel", chance = 40, achievement = "Stuntman",
		sound = "Vroooomratatatatatatat.",
		says = "The strange wheel seems to vibrate and slowly starts turning continuously.",
		broken = "Splosh!",
		breaks = "It looks like most of the special oil this can was holding was spilt without any effect.",
	},
	[WIND_UP_KEY] = { -- the small loco is used up with it
		of = 37398, mount = "Gloothomotive", chance = 100, achievement = "Engine Driver", takes = true,
		says = "You wind the small locomotive up. It starts to move ... and grows!",
	},
}

on.use({
	type = items.types(machines),
	run = function(use)
		local player, target, given = use.player, use.target, machines[use.item:type()]
		if not target or not target:is_item() or target:type() ~= given.of or player:has_mount(given.mount) then
			return false
		end
		local at, works = target:position(), math.random(100) <= given.chance
		if works and not player:give_mount(given.mount) then
			return
		end
		use.item:remove(1)
		if not works then
			world.effect(at, "yellow spark")
			if given.broken then
				player:say(given.broken, at)
			end
			return player:message(given.breaks)
		end
		if given.takes then
			target:remove(1)
		end
		if given.sound then
			player:say(given.sound, at)
		end
		player:message(given.says)
		player:achieve(given.achievement)
		player:achieve("Natural Born Cowboy")
		world.effect(at, "green magic")
	end,
})
