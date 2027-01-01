-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Who pays less to travel. An answer names the discounts it takes, as in
-- `travel = ..., cost = 160, discount = { "postman" }`: whoever has the storage
-- with at least that value pays so much gold less.

-- Kevin tells that captains charge a grand postman less, the third rank. Letters
-- and parcels are cheaper from the first one on.
-- ASSUMED(15.40): 10 gold, as players tell.
NpcType.discount("postman", { storage = Storage.Quest.U7_24.ThePostmanMissions.Rank, value = 3, gold = 10 })

-- ASSUMED(15.40): with the third mission of The New Frontier done, 50 gold less.
NpcType.discount("new frontier", { storage = Storage.Quest.U8_54.TheNewFrontier.Mission03, value = 3, gold = 50 })
