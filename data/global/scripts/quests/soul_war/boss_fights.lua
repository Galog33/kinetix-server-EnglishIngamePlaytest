-- What each fight of Goshnar begins with, once the team is in its room
Game.onBossFight("Goshnar's Spite", function(_, _, _, zone)
	for _, position in ipairs(zone:getPositions()) do
		local corpse = Tile(position):getItemById(SoulWarQuest.weepingSoulCorpseId)
		if corpse then
			corpse:remove()
		end
	end
end)

Game.onBossFight("Goshnar's Malice", function()
	addEvent(SpawnSoulCage, 23000)
end)

Game.onBossFight("Goshnar's Greed", function()
	CreateGoshnarsGreedMonster("Greedbeast", Position(33744, 31666, 14))
	CreateGoshnarsGreedMonster("Soulsnatcher", Position(33747, 31668, 14))
	CreateGoshnarsGreedMonster("Weak Soul", Position(33750, 31666, 14))
end)

Game.onBossFight("Goshnar's Hatred", function(_, players)
	SoulWarQuest.kvBurning:set("time", 180)
	for _, player in ipairs(players) do
		player:resetGoshnarSymbolTormentCounter()
	end
end)

Game.onBossFight("Goshnar's Cruelty", function(_, players)
	SoulWarQuest.kvSoulWar:remove("greedy-maw-action")
	SoulWarQuest.kvSoulWar:remove("goshnars-cruelty-defense-drain")
	for _, player in ipairs(players) do
		player:soulWarQuestKV():scoped("furious-crater"):remove("greedy-maw-action")
	end
end)

Game.onBossFight("Goshnar's Megalomania Purple", function(_, players)
	SoulWarQuest.kvSoulWar:remove("cleansed-sanity-action")
	for _, player in ipairs(players) do
		player:resetGoshnarSymbolTormentCounter()
		player:soulWarQuestKV():scoped("furious-crater"):remove("cleansed-sanity-action")
	end
	SoulWarQuest.startMegalomaniaFight(players)
end)
