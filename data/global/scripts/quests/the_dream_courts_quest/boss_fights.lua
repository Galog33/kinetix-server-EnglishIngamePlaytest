-- What the fights of the Dream Scar count starts again with each one
local storages = Storage.Quest.U12_00.TheDreamCourts.DreamScarGlobal

Game.onBossFight("Alptramun", function()
	Game.setStorageValue(storages.AlptramunSummonsKilled, 0)
end)

Game.onBossFight("Izcandar The Banished", function()
	Game.setStorageValue(storages.IzcandarOutfit, 0)
end)
