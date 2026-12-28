-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Quests that only wait for a monster to die.
local hunts = include("quests/hunts")

-- Tower Defence.
hunts.advance({ monster = "Goblin Leader", quest = "U8_1.TowerDefenceQuest.Questline", from = 2, to = 3 })
-- The Thieves Guild, mission 4.
hunts.advance({ monster = "Nomad", quest = "U8_2.TheThievesGuildQuest.Mission04", from = 3, to = 4, party = true })
