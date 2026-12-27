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

-- Only where who casts it stands.
areas.spot = {
	"o",
}

-- A circle of 6 with a point on each side.
areas.burst6 = {
	". . . . . . x . . . . . .",
	". . . . x x x x x . . . .",
	". . . x x x x x x x . . .",
	". . x x x x x x x x x . .",
	". x x x x x x x x x x x .",
	". x x x x x x x x x x x .",
	"x x x x x x o x x x x x x",
	". x x x x x x x x x x x .",
	". x x x x x x x x x x x .",
	". . x x x x x x x x x . .",
	". . . x x x x x x x . . .",
	". . . . x x x x x . . . .",
	". . . . . . x . . . . . .",
}

areas.round5 = {
	". . . . . x . . . . .",
	". . . x x x x x . . .",
	". . x x x x x x x . .",
	". x x x x x x x x x .",
	". x x x x x x x x x .",
	"x x x x x o x x x x x",
	". x x x x x x x x x .",
	". x x x x x x x x x .",
	". . x x x x x x x . .",
	". . . x x x x x . . .",
	". . . . . x . . . . .",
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

-- Rings that hit their center too. The number is how far they reach.
areas.ring2 = {
	". x x x .",
	"x x . x x",
	"x . o . x",
	"x x . x x",
	". x x x .",
}

areas.ring3 = {
	". x x x x x .",
	"x x x x x x x",
	"x x . . . x x",
	"x x . o . x x",
	"x x . . . x x",
	"x x x x x x x",
	". x x x x x .",
}

areas.ring4 = {
	". . x x x x x . .",
	". x x x x x x x .",
	"x x x . . . x x x",
	"x x . . . . . x x",
	"x x . . o . . x x",
	"x x . . . . . x x",
	"x x x . . . x x x",
	". x x x x x x x .",
	". . x x x x x . .",
}

-- Like `ring`, but for its center.
areas.thick_ring4 = {
	". . . x x x . . .",
	". . x x x x x . .",
	". x x x x x x x .",
	"x x x . . . x x x",
	"x x x . o . x x x",
	"x x x . . . x x x",
	". x x x x x x x .",
	". . x x x x x . .",
	". . . x x x . . .",
}

areas.ring6 = {
	". . . . x x x x x . . . .",
	". . . x x x x x x x . . .",
	". . x x x . . . x x x . .",
	". x x x . . . . . x x x .",
	"x x x . . . . . . . x x x",
	"x x . . . . . . . . . x x",
	"x x . . . . o . . . . x x",
	"x x . . . . . . . . . x x",
	"x x x . . . . . . . x x x",
	". x x x . . . . . x x x .",
	". . x x x . . . x x x . .",
	". . . x x x x x x x . . .",
	". . . . x x x x x . . . .",
}

areas.thick_ring6 = {
	". . . . . . x . . . . . .",
	". . . . . x x x . . . . .",
	". . . . x x x x x . . . .",
	". . . x x x x x x x . . .",
	". . x x x . . . x x x . .",
	". x x x . . . . . x x x .",
	"x x x x . . o . . x x x x",
	". x x x . . . . . x x x .",
	". . x x x . . . x x x . .",
	". . . x x x x x x x . . .",
	". . . . x x x x x . . . .",
	". . . . . x x x . . . . .",
	". . . . . . x . . . . . .",
}

areas.small_ring = {
	". x x x .",
	"x . . . x",
	"x . + . x",
	"x . . . x",
	". x x x .",
}

-- The four tiles at the corners of a center that is not hit.
areas.corners = {
	"x . x",
	". + .",
	"x . x",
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

-- A wave told by how wide it is at each step, from the caster on:
-- areas.wave(1, 1, 3, 5) grows as it goes. The widths are odd numbers.
function areas.wave(...)
	local widest = math.max(...)
	local rows, steps = {}, select("#", ...)
	for step = 1, steps do
		local width = select(step, ...)
		local side = (". "):rep((widest - width) / 2)
		local hit = step == 1 and ("x "):rep((width - 1) / 2) .. "o " .. ("x "):rep((width - 1) / 2) or ("x "):rep(width)
		rows[steps - step + 1] = side .. hit .. side
	end
	return rows
end

-- A diamond that reaches so many tiles to each side.
function areas.diamond(reach)
	local rows = {}
	for y = -reach, reach do
		local side, half = (". "):rep(math.abs(y)), reach - math.abs(y)
		rows[#rows + 1] = side .. ("x "):rep(half) .. (y == 0 and "o " or "x ") .. ("x "):rep(half) .. side
	end
	return rows
end

return areas
