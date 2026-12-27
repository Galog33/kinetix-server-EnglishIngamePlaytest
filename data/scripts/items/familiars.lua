-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Figurines that give another look to the familiar of a vocation. Who has it
-- keeps the figurine, which has something to say.
-- ASSUMED(15.40): players tell only of what they say (TibiaWiki).
local items = include("items")

local LEVEL = 200

local figurines = {
	[35589] = { familiar = "Snowbash", vocation = 4, who = "knights", says = {
		"Let it snow! Let it snow! Let it snow!", "Let's break the ice!", "Seven snow shovelers shovel seven shovels full of snow.",
	} },
	[35590] = { familiar = "Sandscourge", vocation = 3, who = "paladins", says = {
		"Bless your heart!", "Everyday is a blessing.", "Holy moly!",
	} },
	[35591] = { familiar = "Mossmasher", vocation = 2, who = "druids", says = {
		"A rolling stone gathers no moss.", "Don't tamper with nature.", "Moss ... Smash!",
	} },
	[35592] = { familiar = "Bladespark", vocation = 1, who = "sorcerers", says = {
		"Abracadabra!", "Hocus Pocus!", "Wizz-wizz!",
	} },
}

on.use({
	type = items.types(figurines),
	run = function(use)
		local player, figurine = use.player, figurines[use.item:type()]
		local vocation = player:vocation()
		if vocation ~= figurine.vocation and vocation ~= figurine.vocation + 4 then
			return player:message(("Only %s can use this item."):format(figurine.who))
		elseif not player:is_premium() and player:level() < LEVEL then
			return player:refuse(("You need a premium account or level %d."):format(LEVEL))
		elseif player:give_familiar(figurine.familiar) then
			use.item:remove(1)
			return player:message(("You have summoned a %s."):format(figurine.familiar))
		end
		player:say(figurine.says[math.random(#figurine.says)], use.item:position())
	end,
})
