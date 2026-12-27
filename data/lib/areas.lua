-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Areas that spells hit, drawn as if facing north: "x" is hit and "o" is the
-- center, hit too. `diagonal` is for who faces a corner.
local areas = {}

-- Around a tile. The number is how far it reaches.
areas.circle1 = {
	". x .",
	"x o x",
	". x .",
}

areas.circle2 = {
	". x x x .",
	"x x x x x",
	"x x o x x",
	"x x x x x",
	". x x x .",
}

areas.circle3 = {
	". . x x x . .",
	". x x x x x .",
	"x x x x x x x",
	"x x x o x x x",
	"x x x x x x x",
	". x x x x x .",
	". . x x x . .",
}

areas.circle4 = {
	". . . x x x . . .",
	". . x x x x x . .",
	". x x x x x x x .",
	"x x x x x x x x x",
	"x x x x o x x x x",
	"x x x x x x x x x",
	". x x x x x x x .",
	". . x x x x x . .",
	". . . x x x . . .",
}

areas.circle5 = {
	". . . . . x . . . . .",
	". . . . x x x . . . .",
	". . . x x x x x . . .",
	". . x x x x x x x . .",
	". x x x x x x x x x .",
	"x x x x x o x x x x x",
	". x x x x x x x x x .",
	". . x x x x x x x . .",
	". . . x x x x x . . .",
	". . . . x x x . . . .",
	". . . . . x . . . . .",
}

areas.circle6 = {
	". . . . . . x . . . . . .",
	". . . . . x x x . . . . .",
	". . . . x x x x x . . . .",
	". . . x x x x x x x . . .",
	". . x x x x x x x x x . .",
	". x x x x x x x x x x x .",
	"x x x x x x o x x x x x x",
	". x x x x x x x x x x x .",
	". . x x x x x x x x x . .",
	". . . x x x x x x x . . .",
	". . . . x x x x x . . . .",
	". . . . . x x x . . . . .",
	". . . . . . x . . . . . .",
}

areas.square1 = {
	"x x x",
	"x o x",
	"x x x",
}

-- The three tiles in front of who faces them.
areas.square2 = {
	"x x x x x",
	"x x x x x",
	"x x o x x",
	"x x x x x",
	"x x x x x",
}

-- Around a tile, but not close to it. "+" is a center that is not hit.
areas.ring = {
	". . . x x x . . .",
	". . x x x x x . .",
	". x x x x x x x .",
	"x x x . . . x x x",
	"x x x . + . x x x",
	"x x x . . . x x x",
	". x x x x x x x .",
	". . x x x x x . .",
	". . . x x x . . .",
}

areas.front = {
	". . . . .",
	". x o x .",
	". . . . .",
	diagonal = {
		". . x",
		". o .",
		"x . .",
	},
}

-- What goes ahead of the caster.
areas.short_wave = {
	"x x x",
	"x x x",
	". o .",
}

areas.wave3 = {
	"x x x x x",
	". x x x .",
	". x x x .",
	". . o . .",
	diagonal = {
		". . . . x .",
		". . . x x .",
		". . x x x .",
		". x x x x .",
		"x x x x x .",
		". . . . . o",
	},
}

areas.wave4 = {
	"x x x x x",
	"x x x x x",
	". x x x .",
	". x x x .",
	". . o . .",
	diagonal = {
		". . . . . x .",
		". . . . x x .",
		". . . x x x .",
		". . x x x x .",
		". x x x x x .",
		"x x x x x x .",
		". . . . . . o",
	},
}

areas.narrow_wave = {
	"x x x",
	"x x x",
	"x x x",
	". x .",
	". o .",
	diagonal = {
		"x x x . .",
		"x x x . .",
		"x x x . .",
		". . . x .",
		". . . . o",
	},
}

-- Walls, across the way. The number is how long they are.
areas.wall5 = {
	"x x o x x",
	diagonal = {
		". . . . x",
		". . . x x",
		". x o x .",
		"x x . . .",
		"x . . . .",
	},
}

areas.wall7 = {
	"x x x o x x x",
	diagonal = {
		". . . . . . x",
		". . . . . x x",
		". . . . x x .",
		". . x o x . .",
		". x x . . . .",
		". x . . . . .",
		"x . . . . . .",
	},
}

areas.flurry = {
	". . x . .",
	". x x x .",
	". x x x .",
	"x x o x x",
	". x . x .",
	". . . . .",
}

-- Straight ahead, by how many tiles.
areas.beam = {}

areas.beam[5] = {
	"x",
	"x",
	"x",
	"x",
	"o",
	diagonal = {
		"x . . . .",
		". x . . .",
		". . x . .",
		". . . x .",
		". . . . o",
	},
}

areas.beam[6] = {
	"x",
	"x",
	"x",
	"x",
	"x",
	"o",
}

areas.beam[7] = {
	"x",
	"x",
	"x",
	"x",
	"x",
	"x",
	"o",
	diagonal = {
		"x . . . . . .",
		". x . . . . .",
		". . x . . . .",
		". . . x . . .",
		". . . . x . .",
		". . . . . x .",
		". . . . . . o",
	},
}

areas.beam[8] = {
	"x",
	"x",
	"x",
	"x",
	"x",
	"x",
	"x",
	"o",
}

areas.beam[10] = {
	"x",
	"x",
	"x",
	"x",
	"x",
	"x",
	"x",
	"x",
	"x",
	"o",
}

-- A sweep ahead: hard in the middle and lighter around it.
areas.sweep_middle = {
	". x x x .",
	"x x o x x",
	"x x . x x",
}

areas.sweep_edge = {
	". x x x .",
	"x x x x x",
	"x . . . x",
	". . + . .",
}

-- Wide, ahead and to the sides.
areas.brawl = {
	". . . . . . x . . . . . .",
	". . . . x x x x x . . . .",
	". . . x x x x x x x . . .",
	". . x x x x x x x x x . .",
	". x x x x x x x x x x x .",
	". x x x x . + . x x x x .",
	"x x x x x . . . x x x x x",
}

areas.small_flurry = {
	". . x . .",
	". x x x .",
	". x o x .",
	". x . x .",
}

areas.wide_flurry = {
	". . . x . . .",
	". . x x x . .",
	". x x x x x .",
	". x x o x x .",
	". . x . x . .",
}

return areas
