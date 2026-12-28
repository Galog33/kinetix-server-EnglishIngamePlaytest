-- How often Oberon has healed is counted from the start of each fight
Game.onBossFight("Grand Master Oberon", function(oberon)
	oberon:setStorageValue(Storage.Quest.U11_80.TheSecretLibrary.FalconBastion.OberonHeal, 0)
end)
