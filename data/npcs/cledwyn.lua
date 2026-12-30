local charge = {}
local chargePrice = {}
local chargeItem = {
	["pendulet"] = { noChargeID = 29429, ChargeID = 30344 },
	["sleep shawl"] = { noChargeID = 29428, ChargeID = 30342 },
	["blister ring"] = { noChargeID = 31621, ChargeID = 31557 },
	["theurgic amulet"] = { noChargeID = 30401, ChargeID = 30403 },
	["ring of souls"] = { noChargeID = 32636, ChargeID = 32621 },
	["spiritthorn ring"] = { noChargeID = 39179, ChargeID = 39177 },
	["alicorn ring"] = { noChargeID = 39182, ChargeID = 39180 },
	["arcanomancer sigil"] = { noChargeID = 39185, ChargeID = 39183 },
	["arboreal ring"] = { noChargeID = 39188, ChargeID = 39187 },
	["turtle amulet"] = { noChargeID = 39235, ChargeID = 39233 },
	["merudri brooch"] = { noChargeID = 50156, ChargeID = 50154 },
	["ethereal ring"] = { noChargeID = 50150, ChargeID = 50147 },
	["flamingo amulet of valor"] = { noChargeID = 54510, ChargeID = 53197 },
	["flamingo amulet of precision"] = { noChargeID = 54511, ChargeID = 53199 },
	["flamingo amulet of destruction"] = { noChargeID = 54512, ChargeID = 53201 },
	["flamingo amulet of nature"] = { noChargeID = 54513, ChargeID = 53203 },
	["swan amulet of balance"] = { noChargeID = 54514, ChargeID = 53205 },
}

local npcHandler = npc("Cledwyn", {
	health = 150,
	outfit = { look = 128, head = 114, legs = 76, feet = 94, addons = 3 },
	currency = 22516,
	says = {
		"Trading tokens! First-class bargains!",
		"Bespoke armor for all vocations! For the cost of some tokens only!",
		"Tokens! Bring your tokens!",
	},
	shop = {
		{ "earthheart cuirass", buy = 100 },
		{ "earthheart hauberk", buy = 100 },
		{ "earthheart platemail", buy = 100 },
		{ "earthmind raiment", buy = 100 },
		{ "earthsoul tabard", buy = 100 },
		{ "energy robe", buy = 100 },
		{ "fireheart cuirass", buy = 100 },
		{ "fireheart hauberk", buy = 100 },
		{ "fireheart platemail", buy = 100 },
		{ "firemind raiment", buy = 100 },
		{ "firesoul tabard", buy = 100 },
		{ "frostheart cuirass", buy = 100 },
		{ "frostheart hauberk", buy = 100 },
		{ "frostheart platemail", buy = 100 },
		{ "frostmind raiment", buy = 100 },
		{ "frostsoul tabard", buy = 100 },
		{ "ice robe", buy = 100 },
		{ "leaf robe", buy = 100 },
		{ "magic shield potion", buy = 1 },
		{ "thunderheart cuirass", buy = 100 },
		{ "thunderheart hauberk", buy = 100 },
		{ "thunderheart platemail", buy = 100 },
		{ "thundermind raiment", buy = 100 },
		{ "thundersoul tabard", buy = 100 },
		{ "magma robe", buy = 100 },
	},
	messages = {
		greet = "Blessings, Player! How may I be of service? Do you wish to trade some {token}s, or would you like some {information} or {talk}? Should I {enchant} certain items for you?",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "cledwyn", text = "Named after my grandfather. He was a gifted jeweller. Lost in the field looking for rare stones, alas." },
		{ "family", text = "You might find some O'Reilly in some other town, just like me. We're all vagabonds, really. <smiles winningly> Always on the move to trade precious tokens. ... There's a little family competition on who's the most successful token hunter, so if you should have any tokens with you, I'd be delighted to trade you some. <bows>" },
		{ "name", text = "<bows> Cledwyn O'Reilly, bespoke smith and token trader, at your service." },
		{ "city", text = "A most delightful place! You meet all sorts here. Some very pretty ladies, too. <winks> And I am looking forward to a good beer in the tavern after sunset." },
		{ "yana", text = "You already met her? Yes, she's my cousin. She also collects rare tokens, but unlike me she's interested in gold tokens. Call this passion something of a family trait." },
		{ "job", text = "Well, I'm a smith by trade, but my passion is to collect rare tokens made of metal or gemstones. It's something of a family trait. ... All of my family have a passion for some precious stone or metal, but as we're craftsmen, not warriors, we prefer to trade for what we want. ... At the moment, I'm rather interested in silver tokens. ... If you should happen to have any with you, I'll forge you a first-class armour in return for 100 of 'em." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if not player or not playerId then
		return false
	end

	if MsgContains(message, "token") or MsgContains(message, "tokens") then
		npcHandler:say("If you have any {silver} tokens with you, let's have a look! Maybe I can offer you something in exchange.", npc, creature)
	elseif MsgContains(message, "information") then
		npcHandler:say("With pleasure. <bows> I trade {token}s. There are several ways to obtain the {token}s I am interested in - killing certain bosses, for example. In exchange for a certain amount of tokens, I can offer you some first-class items.", npc, creature)
	elseif MsgContains(message, "talk") then
		npcHandler:say({ "Why, certainly! I'm always up for some small talk. ...", "The weather continues just fine here, don't you think? Just the day for a little walk around the town! ...", "Actually, I haven't been around much yet, but I'm looking forward to exploring the city once I've finished trading {token}s." }, npc, creature)
	elseif MsgContains(message, "silver") then
		npc:openShopWindow(creature)
		npcHandler:say({ "Here's the deal, " .. player:getName() .. ". For 100 of your silver tokens, I can offer you some first-class torso armor. These armors provide a solid boost to your main attack skill, as well as ...", "some elemental protection of your choice! I also sell a magic shield potion for one silver token. So these are my offers." }, npc, creature)
	elseif MsgContains(message, "enchant") then
		npcHandler:say({ "The following items can be enchanted: {pendulet}, {sleep shawl}, {blister ring}, {theurgic amulet}, {ring of souls}, {merudri brooch}. ...", "For sufficient silver tokens you can also enchant: {spiritthorn ring}, {alicorn ring}, {arcanomancer sigil}, {arboreal ring}, {turtle amulet}, {ethereal ring}, {flamingo amulet of valor}, {flamingo amulet of precision}, {flamingo amulet of destruction}, {flamingo amulet of nature}, {swan amulet of balance}. Make your choice!" }, npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif table.contains({ "pendulet", "sleep shawl", "blister ring", "theurgic amulet", "ring of souls", "turtle amulet", "merudri brooch" }, message:lower()) and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Should I enchant the item " .. message .. " for 2 " .. ItemType(npc:getCurrency()):getPluralName():lower() .. "?", npc, creature)
		charge[playerId] = message:lower()
		chargePrice[playerId] = 2
		npcHandler:setTopic(playerId, 2)
	elseif table.contains({ "spiritthorn ring", "alicorn ring", "arcanomancer sigil", "arboreal ring", "ethereal ring", "flamingo amulet of valor", "flamingo amulet of precision", "flamingo amulet of destruction", "flamingo amulet of nature", "swan amulet of balance" }, message:lower()) and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Should I enchant the item " .. message .. " for 5 " .. ItemType(npc:getCurrency()):getPluralName():lower() .. "?", npc, creature)
		charge[playerId] = message:lower()
		chargePrice[playerId] = 5
		npcHandler:setTopic(playerId, 2)
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			local selected = charge[playerId]
			local price = chargePrice[playerId]
			if not chargeItem[selected] then
				npcHandler:say("Sorry, you don't have an unenchanted " .. (selected or "item") .. ".", npc, creature)
			else
				local item = chargeItem[selected]
				local delivered = player:own():exchange({
					carried = { { npc:getCurrency(), price }, { item.noChargeID, 1 } },
					gives = { { item.ChargeID, 1 } }, overflow = "store inbox",
				})
				if delivered then
					local destination = delivered == "overflow" and " I sent it to your store inbox." or ""
					npcHandler:say("Ah, excellent. Here is your " .. selected .. "." .. destination, npc, creature)
				else
					npcHandler:say("Sorry, friend, but one good turn deserves another. Bring enough " .. ItemType(npc:getCurrency()):getPluralName():lower() .. " and it's a deal.", npc, creature)
				end
				charge[playerId], chargePrice[playerId] = nil, nil
				npcHandler:setTopic(playerId, 0)
			end
		elseif MsgContains(message, "no") then
			npcHandler:say("Alright, come back if you have changed your mind.", npc, creature)
			charge[playerId], chargePrice[playerId] = nil, nil
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "addon") then
		if player:hasOutfit(846, 0) or player:hasOutfit(845, 0) then
			npcHandler:say("Ah, very good. Now choose your addon: {first} or {second}.", npc, creature)
			npcHandler:setTopic(playerId, 3)
		else
			npcHandler:say("Sorry, friend, but one good turn deserves another. You need to obtain the rift warrior outfit first.", npc, creature)
		end
	elseif table.contains({ "first", "second" }, message:lower()) and npcHandler:getTopic(playerId) == 3 then
		if message:lower() == "first" then
			if not (player:hasOutfit(846, 1)) and not (player:hasOutfit(845, 1)) then
				if player:removeItem(22516, 100) then
					npcHandler:say("Ah, excellent. Obtain the first addon for your rift warrior outfit.", npc, creature)
					player:addOutfitAddon(846, 1)
					player:addOutfitAddon(845, 1)
					if (player:hasOutfit(846, 1) or player:hasOutfit(845, 1)) and (player:hasOutfit(846, 2) or player:hasOutfit(845, 2)) then
						player:addAchievement("Rift Warrior")
					end
				else
					npcHandler:say("Sorry, friend, but one good turn deserves another. Bring enough " .. ItemType(npc:getCurrency()):getPluralName():lower() .. " and it's a deal.", npc, creature)
				end
			else
				npcHandler:say("Sorry, friend, you already have the first Rift Warrior addon.", npc, creature)
			end
		elseif message:lower() == "second" then
			if not (player:hasOutfit(846, 2)) and not (player:hasOutfit(845, 2)) then
				if player:removeItem(22516, 100) then
					npcHandler:say("Ah, excellent. Obtain the second addon for your rift warrior outfit.", npc, creature)
					player:addOutfitAddon(846, 2)
					player:addOutfitAddon(845, 2)
					if (player:hasOutfit(846, 1) or player:hasOutfit(845, 1)) and (player:hasOutfit(846, 2) or player:hasOutfit(845, 2)) then
						player:addAchievement("Rift Warrior")
					end
				else
					npcHandler:say("Sorry, friend, but one good turn deserves another. Bring enough " .. ItemType(npc:getCurrency()):getPluralName():lower() .. " and it's a deal.", npc, creature)
				end
			else
				npcHandler:say("Sorry, friend, you already have the second Rift Warrior addon.", npc, creature)
			end
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
