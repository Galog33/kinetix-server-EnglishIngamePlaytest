-- The eight crystals around Ferumbras are whole again as his fight begins
local storages = Storage.Quest.U10_90.FerumbrasAscension
local crystals = {
	Position(33390, 31468, 14),
	Position(33394, 31468, 14),
	Position(33397, 31471, 14),
	Position(33397, 31475, 14),
	Position(33394, 31478, 14),
	Position(33390, 31478, 14),
	Position(33387, 31475, 14),
	Position(33387, 31471, 14),
}

Game.onBossFight("Ascending Ferumbras", function()
	Game.setStorageValue(storages.Crystals.AllCrystals, 0)
	Game.setStorageValue(storages.FerumbrasEssence, 0)
	for number, position in ipairs(crystals) do
		local tile = Tile(position)
		local broken = tile and tile:getItemById(14961)
		if broken then
			broken:transform(14955)
		end
		Game.setStorageValue(storages.Crystals["Crystal" .. number], 0)
	end
end)
