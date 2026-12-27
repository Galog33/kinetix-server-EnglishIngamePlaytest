local npcHandler = npc("Cornelia", {
	outfit = { look = 139, head = 95, body = 76, legs = 100, feet = 115 },
	says = { "Quality armors for sale!" },
	shop = {
		{ "battle shield", sell = 95 },
		{ "brass armor", buy = 450, sell = 150 },
		{ "brass helmet", buy = 120, sell = 30 },
		{ "brass legs", buy = 195, sell = 49 },
		{ "brass shield", buy = 65, sell = 25 },
		{ "chain armor", buy = 200, sell = 70 },
		{ "chain helmet", buy = 52, sell = 17 },
		{ "chain legs", buy = 80, sell = 25 },
		{ "coat", buy = 8, sell = 1 },
		{ "copper shield", sell = 50 },
		{ "doublet", buy = 16, sell = 3 },
		{ "dwarven shield", buy = 500, sell = 100 },
		{ "iron helmet", buy = 390, sell = 150 },
		{ "jacket", buy = 12, sell = 1 },
		{ "leather armor", buy = 35, sell = 12 },
		{ "leather boots", buy = 10, sell = 2 },
		{ "leather helmet", buy = 12, sell = 4 },
		{ "leather legs", buy = 10, sell = 9 },
		{ "legion helmet", sell = 22 },
		{ "plate armor", buy = 1200, sell = 400 },
		{ "plate legs", sell = 115 },
		{ "plate shield", buy = 125, sell = 45 },
		{ "scale armor", buy = 260, sell = 75 },
		{ "small axe", sell = 5 },
		{ "soldier helmet", buy = 110, sell = 16 },
		{ "steel helmet", buy = 580, sell = 293 },
		{ "steel shield", buy = 240, sell = 80 },
		{ "studded armor", buy = 90, sell = 25 },
		{ "studded helmet", buy = 63, sell = 20 },
		{ "studded legs", buy = 50, sell = 15 },
		{ "studded shield", buy = 50, sell = 16 },
		{ "viking helmet", buy = 265, sell = 66 },
		{ "viking shield", buy = 260, sell = 85 },
		{ "wooden shield", buy = 15, sell = 5 },
	},
	messages = {
		greet = "Welcome to the finest {armor} shop in the land, |PLAYERNAME|!",
		farewell = "Good bye. Come back soon.",
	},
	answers = {
		{ "job", text = "I run this armoury. If you want to protect your life, you better buy my wares." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "addon", "armour" }, message) then
		if player:getStorageValue(Storage.Quest.U7_8.WarriorOutfits.WarriorShoulderAddon) == 5 then
			player:setStorageValue(Storage.Quest.U7_8.WarriorOutfits.WarriorShoulderAddon, 6)
			player:setStorageValue(Storage.Quest.U7_8.WarriorOutfits.WarriorShoulderTimer, os.time() + (player:getSex() == PLAYERSEX_FEMALE and 3600 or 7200)) -- 1 hours female/2 hours male
			npcHandler:say("Ah, you must be the hero Trisha talked about. I'll prepare the shoulder spikes for you. Please give me some time to finish.", npc, creature)
		elseif player:getStorageValue(Storage.Quest.U7_8.WarriorOutfits.WarriorShoulderAddon) == 6 then
			if player:getStorageValue(Storage.Quest.U7_8.WarriorOutfits.WarriorShoulderTimer) > os.time() then
				npcHandler:say("I'm not done yet. Please be as patient as you are courageous.", npc, creature)
			elseif player:getStorageValue(Storage.Quest.U7_8.WarriorOutfits.WarriorShoulderTimer) > 0 and player:getStorageValue(Storage.Quest.U7_8.WarriorOutfits.WarriorShoulderTimer) < os.time() then
				player:addOutfitAddon(142, 1)
				player:addOutfitAddon(134, 1)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:setStorageValue(Storage.Quest.U7_8.WarriorOutfits.WarriorShoulderAddon, 7)
				player:addAchievementProgress("Wild Warrior", 2)
				npcHandler:say("Finished! Since you are a man, I thought you probably wanted two. Men always want that little extra status symbol. <giggles>", npc, creature)
			else
				npcHandler:say("I'm selling leather armor, chain armor, and brass armor. Ask me for a {trade} if you like to take a look.", npc, creature)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
