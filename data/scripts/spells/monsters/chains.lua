-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What goes from one to the next.
-- How to write one: README.md in this folder.

monster_spell("death chain", {
	chain = { targets = 2, reach = 3, effect = "death area" }, element = "death", effect = "death area",
})

monster_spell("energy chain", {
	chain = { targets = 2, reach = 3, effect = "pink spark" }, element = "energy", effect = "energy hit",
})

monster_spell("extended energy chain", {
	chain = { targets = 3, reach = 3, effect = "pink spark" }, element = "energy", effect = "energy hit",
})

monster_spell("extended fire chain", {
	chain = { targets = 3, reach = 3, effect = "fire attack" }, element = "fire", effect = "fire attack",
})

monster_spell("extended holy chain", {
	chain = { targets = 3, reach = 3, effect = "holy" }, element = "holy", effect = "holy",
})

monster_spell("ice chain", {
	chain = { targets = 2, reach = 3, effect = "ice area" }, element = "ice", effect = "ice attack",
})

monster_spell("mana drain chain", {
	chain = { targets = 2, reach = 3, effect = "pink spark" }, element = "mana drain", effect = "energy hit",
})

monster_spell("sparks chain", { chain = { targets = 2, reach = 3, effect = "red magic" }, element = "life drain" })

-------------------------------------------------------- from player to player

local function is_player(other)
	return other:is_player()
end

monster_spell("poison chain", {
	chain = { targets = 2, reach = 3, effect = "green spark", picks = is_player }, element = "earth", effect = "green spark",
})

monster_spell("podzillaphyschain", {
	chain = { targets = 2, reach = 3, effect = "orange spark", picks = is_player },
	element = "physical", effect = "orange spark",
})

---------------------------------------------- along the way to who it is after

monster_spell("singlecloudchain", { aim = "target", trail = "storm", element = "energy", effect = "storm" })
monster_spell("singledeathchain", { aim = "target", trail = "white spark", element = "death", effect = "white spark" })
monster_spell("singleicechain", { aim = "target", trail = "blue spark", element = "ice", effect = "blue spark" })
