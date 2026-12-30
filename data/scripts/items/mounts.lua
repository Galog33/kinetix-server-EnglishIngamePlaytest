-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Items that give a mount.
local items = include("items")

local PREMIUM = "You need a premium account."

--------------------------------------------------------------- one is enough

local whole = {
	[23538] = { mount = "Sparkion", counts = { "Vortex Tamer", 3 }, says = "You receive the permission to ride a sparkion." },
	[23684] = { mount = "Neon Sparkid", counts = { "Vortex Tamer", 3 }, says = "You receive the permission to ride a neon sparkid." },
	[23685] = { mount = "Vortexion", counts = { "Vortex Tamer", 3 }, says = "You receive the permission to ride a vortexion." },
	[32629] = { mount = "Haze", achievement = "Nothing but Hot Air", says = "You are now versed to ride the haze!" },
	[50063] = { mount = "Alpha Demonosaur", says = "Bound by ancient magic, the demonic alpha beast bows to the will of the boxes owner... for now." },
	[50064] = { mount = "Primal Demonosaur", says = "Bound by ancient magic, the primal demonic beast bows to the will of the boxes owner ... for now." },
	-- ASSUMED(15.40): the words of this one.
	[54651] = { mount = "Radiant Nimbus", says = "The cloud leaves its bottle and follows you from now on." },
}

on.use({
	type = items.types(whole),
	run = function(use)
		local player, given = use.player, whole[use.item:type()]
		if not player:is_premium() then
			return player:refuse(PREMIUM)
		elseif not player:give_mount(given.mount) then
			return player:refuse("You already have this mount.")
		end
		use.item:remove(1)
		player:achieve("Natural Born Cowboy")
		if given.achievement then
			player:achieve(given.achievement)
		end
		if given.counts then
			player:count_toward(given.counts[1], given.counts[2])
		end
		player:say(given.says)
	end,
})

-------------------------------------------------------------- several pieces

-- `kept` is where the character keeps how many it used.
local collections = {
	{
		mount = "Singeing Steed", achievement = "Hot on the Trail", effect = "fire attack",
		pieces = { [36938] = { count = 4, kept = "fiery-horseshoe" } },
	},
	{
		mount = "Spirit of Purity", achievement = "The Spirit of Purity", effect = "holy", killed = "Bakragore",
		pieces = { [44048] = { count = 4, kept = "spiritual-horseshoe" } },
	},
	{
		mount = "Phantasmal Jade", achievement = "Natural Born Cowboy", effect = "holy",
		pieces = {
			[34072] = { count = 4, kept = "spectral-horseshoes" },
			[34073] = { count = 1, kept = "spectral-saddle" },
			[34074] = { count = 1, kept = "spectral-horse-tac" },
		},
	},
}

local function is_complete(player, collection)
	for _, piece in pairs(collection.pieces) do
		if (player:data(piece.kept) or 0) < piece.count then
			return false
		end
	end
	return true
end

for _, collection in ipairs(collections) do
	on.use({
		type = items.types(collection.pieces),
		run = function(use)
			local player, piece = use.player, collection.pieces[use.item:type()]
			if collection.killed and not player:has_killed(collection.killed) then
				return player:refuse(("You have to kill %s first!"):format(collection.killed))
			end
			-- What is not needed is not taken.
			local used = player:data(piece.kept) or 0
			if used < piece.count then
				if not use.item:remove(1) then
					return
				end
				player:set_data(piece.kept, used + 1)
				world.effect(player:position(), collection.effect)
			elseif not is_complete(player, collection) then
				return player:refuse("You need the other pieces now.")
			end
			if is_complete(player, collection) then
				if not player:give_mount(collection.mount) then
					return player:refuse("You already have this mount.")
				end
				player:achieve(collection.achievement)
				player:message(("%s is now yours!"):format(collection.mount))
			end
		end,
	})
end

------------------------------------------------------------------- music box

-- By the name of the monster it is played to.
local tamed = {
	["dragonling"] = { mount = "Dragonling", achievement = "Dragon Mimicry", sound = "FI?", says = "The wild dragonling will accompany you as a friend from now on." },
	["draptor"] = { mount = "Draptor", achievement = "Scales and Tail", sound = "Screeeeeeeeech", says = "The wild draptor will accompany you as a friend from now on." },
	["enraged white deer"] = { mount = "Kingly Deer", achievement = "Friend of Elves", sound = "*bell*", says = "The wild deer will accompany you as a friend from now on." },
	["ironblight"] = { mount = "Ironblight", achievement = "Magnetised", sound = "Plinngggg", says = "The ironblight will accompany you as a friend from now on." },
	["magma crawler"] = { mount = "Magma Crawler", achievement = "Way to Hell", sound = "ZzzZzzZzzzZz", says = "The magma crawler will accompany you as a friend from now on." },
	["midnight panther"] = { mount = "Midnight Panther", achievement = "Starless Night", sound = "Purrrrrrr", says = "The wild panther will accompany you as a friend from now on." },
	["panda"] = { mount = "Tamed Panda", achievement = "Chequered Teddy", sound = "Rrrrr... Grrrr", says = "The panda will accompany you as a friend from now on." },
	["wailing widow"] = { mount = "Widow Queen", achievement = "Spin-Off", sound = "Sssssssss", says = "You have tamed the wailing widow." },
	["wild horse"] = { mount = "War Horse", achievement = "Lucky Horseshoe", sound = "*snort*", says = "The horse accepts you as its new master." },
}

on.use({
	type = 16244,
	run = function(use)
		local player, monster = use.player, use.target
		if not monster or monster:is_item() or not monster:is_monster() or monster:master() then
			return false
		end
		local given = tamed[monster:name():lower()]
		if not given or not player:give_mount(given.mount) then
			return false
		end
		use.item:remove(1)
		player:achieve("Natural Born Cowboy")
		player:achieve(given.achievement)
		player:say(given.says)
		world.effect(monster:position(), "red sound")
		monster:say(given.sound)
		monster:vanish()
	end,
})
