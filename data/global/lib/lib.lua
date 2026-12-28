-- Short functions the quests share
dofile(DATA_DIRECTORY .. "/lib/functions/load.lua")

-- Storages and the quest log
dofile(DATA_DIRECTORY .. "/lib/core/load.lua")

-- Towns and other tables
dofile(DATA_DIRECTORY .. "/lib/tables/load.lua")

-- World changes and other systems
dofile(DATA_DIRECTORY .. "/lib/others/load.lua")

-- Quests
dofile(DATA_DIRECTORY .. "/lib/quests/quest.lua")

-- What is on the map: chests, doors, levers, teleports
dofile(DATA_DIRECTORY .. "/startup/startup.lua")

-- Monsters ask for the rooms of these levers.
RegisterSoulWarBossesLevers()
