-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What each reward bag may give. `chance` is how often it comes against the
-- others of the same bag.
-- ASSUMED(15.40): the weights are those of Canary; nobody tells the real ones.
return {
	-- bag you desire
	[34109] = {
		{ 34082, chance = 5 }, -- soulcutter
		{ 34083, chance = 1 }, -- soulshredder
		{ 34084, chance = 5 }, -- soulbiter
		{ 34085, chance = 1 }, -- souleater
		{ 34086, chance = 5 }, -- soulcrusher
		{ 34087, chance = 5 }, -- soulmaimer
		{ 34088, chance = 1 }, -- soulbleeder
		{ 34089, chance = 5 }, -- soulpiercer
		{ 34090, chance = 1 }, -- soultainter
		{ 34091, chance = 1 }, -- soulhexer
		{ 34092, chance = 5 }, -- soulshanks
		{ 34093, chance = 5 }, -- soulstrider
		{ 34094, chance = 5 }, -- soulshell
		{ 34095, chance = 5 }, -- soulmantle
		{ 34096, chance = 5 }, -- soulshroud
		{ 34097, chance = 5 }, -- pair of soulwalkers
		{ 34098, chance = 5 }, -- pair of soulstalkers
		{ 34099, chance = 5 }, -- soulbastion
		{ 50159, chance = 1 }, -- soulkamas
		{ 50240, chance = 5 }, -- soulsoles
		{ 50254, chance = 5 }, -- soulgarb
	},
	-- primal bag
	[39546] = {
		{ 39147, chance = 1 }, -- spiritthorn armor
		{ 39148, chance = 1 }, -- spiritthorn helmet
		{ 39149, chance = 1 }, -- alicorn headguard
		{ 39150, chance = 5 }, -- alicorn quiver
		{ 39151, chance = 5 }, -- arcanomancer regalia
		{ 39152, chance = 5 }, -- arcanomancer folio
		{ 39153, chance = 5 }, -- arboreal crown
		{ 39154, chance = 5 }, -- arboreal tome
		{ 39177, chance = 5 }, -- charged spiritthorn ring
		{ 39180, chance = 5 }, -- charged alicorn ring
		{ 39183, chance = 5 }, -- charged arcanomancer sigil
		{ 39186, chance = 5 }, -- charged arboreal ring
		{ 50149, chance = 5 }, -- charged ethereal ring
		{ 50188, chance = 1 }, -- ethereal coned hat
	},
	-- bag you covet
	[43895] = {
		{ 43864, chance = 5000 }, -- sanguine blade
		{ 43866, chance = 5000 }, -- sanguine cudgel
		{ 43868, chance = 5000 }, -- sanguine hatchet
		{ 43870, chance = 2000 }, -- sanguine razor
		{ 43872, chance = 5000 }, -- sanguine bludgeon
		{ 43874, chance = 5000 }, -- sanguine battleaxe
		{ 43876, chance = 2000 }, -- sanguine legs
		{ 43877, chance = 1000 }, -- sanguine bow
		{ 43879, chance = 5000 }, -- sanguine crossbow
		{ 43881, chance = 2000 }, -- sanguine greaves
		{ 43882, chance = 2000 }, -- sanguine coil
		{ 43884, chance = 5000 }, -- sanguine boots
		{ 43885, chance = 2000 }, -- sanguine rod
		{ 43887, chance = 5000 }, -- sanguine galoshes
		{ 50146, chance = 2000 }, -- sanguine trousers
		{ 50157, chance = 2000 }, -- sanguine claws
		{ 43865, chance = 1 }, -- grand sanguine blade
		{ 43867, chance = 1 }, -- grand sanguine cudgel
		{ 43869, chance = 1 }, -- grand sanguine hatchet
		{ 43871, chance = 1 }, -- grand sanguine razor
		{ 43873, chance = 1 }, -- grand sanguine bludgeon
		{ 43875, chance = 1 }, -- grand sanguine battleaxe
		{ 43878, chance = 1 }, -- grand sanguine bow
		{ 43880, chance = 1 }, -- grand sanguine crossbow
		{ 43883, chance = 1 }, -- grand sanguine coil
		{ 43886, chance = 1 }, -- grand sanguine rod
	},
}
