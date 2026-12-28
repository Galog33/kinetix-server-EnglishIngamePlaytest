-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The five bosses before the World Devourer, of the Heart of Destruction.
local at = world.position

world.boss_room({
	boss = "Anomaly", at = at(32271, 31249, 14),
	lever = at(32245, 31244, 14),
	places = world.between(at(32245, 31245, 14), at(32245, 31249, 14)),
	arrives = at(32271, 31257, 14),
	area = { 32258, 31237, 32284, 31262, 14 }, exit = at(32182, 31250, 14),
	monsters = {
		{ "Spark of Destruction", at = {
			at(32267, 31253, 14), at(32274, 31255, 14), at(32274, 31249, 14), at(32267, 31249, 14),
		} },
	},
})

world.boss_room({
	boss = "Eradicator", at = at(32309, 31283, 14),
	lever = at(32334, 31283, 14),
	places = world.between(at(32334, 31284, 14), at(32334, 31288, 14)),
	arrives = at(32309, 31290, 14),
	area = { 32297, 31272, 32321, 31296, 14 }, exit = at(32218, 31375, 11),
	monsters = {
		{ "Spark of Destruction", at = {
			at(32304, 31282, 14), at(32305, 31287, 14), at(32312, 31287, 14), at(32314, 31282, 14),
		} },
	},
})

world.boss_room({
	boss = "Foreshock", at = at(32208, 31248, 14),
	lever = at(32182, 31243, 14),
	places = world.between(at(32182, 31244, 14), at(32182, 31248, 14)),
	arrives = at(32208, 31256, 14),
	area = { 32197, 31236, 32220, 31260, 14 }, exit = at(32230, 31358, 11),
	monsters = {
		{ "Spark of Destruction", at = {
			at(32203, 31246, 14), at(32205, 31251, 14), at(32210, 31251, 14), at(32212, 31246, 14),
		} },
	},
})

world.boss_room({
	boss = "Outburst", at = at(32234, 31284, 14),
	lever = at(32207, 31283, 14),
	places = world.between(at(32207, 31284, 14), at(32207, 31288, 14)),
	arrives = at(32234, 31292, 14),
	area = { 32223, 31273, 32246, 31297, 14 }, exit = at(32208, 31372, 14),
	monsters = {
		{ "Spark of Destruction", at = {
			at(32229, 31282, 14), at(32230, 31287, 14), at(32237, 31287, 14), at(32238, 31282, 14),
		} },
	},
})

world.boss_room({
	boss = "Rupture", at = at(32332, 31250, 14),
	lever = at(32309, 31247, 14),
	places = world.between(at(32309, 31248, 14), at(32309, 31252, 14)),
	arrives = at(32335, 31257, 14),
	area = { 32324, 31239, 32347, 31263, 14 }, exit = at(32088, 31321, 13),
	monsters = {
		{ "Spark of Destruction", at = {
			at(32331, 31254, 14), at(32338, 31254, 14), at(32330, 31250, 14), at(32338, 31250, 14),
		} },
	},
})
