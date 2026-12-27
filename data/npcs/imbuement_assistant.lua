local playerImbuementData = {}
local imbuementPackagesData = {
	-- Skill increase packages
	["bash"] = {
		text = "skill club",
		moneyRequired = 6250,
		itemList = {
			{ itemId = 9657, count = 20 }, -- cyclops toe
			{ itemId = 22189, count = 15 }, -- ogre nose ring
			{ itemId = 10405, count = 10 }, -- warmaster's wristguards
		},
	},
	["blockade"] = {
		text = "skill shield",
		moneyRequired = 16150,
		itemList = {
			{ itemId = 9641, count = 20 }, -- piece of scarab shell
			{ itemId = 11703, count = 25 }, -- brimstone shell
			{ itemId = 20199, count = 25 }, -- frazzle skin
		},
	},
	["chop"] = {
		text = "skill axe",
		moneyRequired = 13050,
		itemList = {
			{ itemId = 10196, count = 20 }, -- orc tooth
			{ itemId = 11447, count = 25 }, -- battle stone
			{ itemId = 21200, count = 20 }, -- moohtant horn
		},
	},
	["epiphany"] = {
		text = "magic level",
		moneyRequired = 10650,
		itemList = {
			{ itemId = 9635, count = 25 }, -- elvish talisman
			{ itemId = 11452, count = 15 }, -- broken shamanic staff
			{ itemId = 10309, count = 15 }, -- strand of medusa hair
		},
	},
	["precision"] = {
		text = "skill distance",
		moneyRequired = 6750,
		itemList = {
			{ itemId = 11464, count = 25 }, -- elven scouting glass
			{ itemId = 18994, count = 20 }, -- elven hoof
			{ itemId = 10298, count = 10 }, -- metal spike
		},
	},
	["slash"] = {
		text = "skill sword",
		moneyRequired = 6550,
		itemList = {
			{ itemId = 9691, count = 25 }, -- lion's mane
			{ itemId = 21202, count = 25 }, -- mooh'tah shell
			{ itemId = 9654, count = 5 }, -- war crystal
		},
	},
	-- Additional attributes packages
	["featherweight"] = {
		text = "capacity increase",
		moneyRequired = 12250,
		itemList = {
			{ itemId = 25694, count = 20 }, -- fairy wings
			{ itemId = 25702, count = 10 }, -- little bowl of myrrh
			{ itemId = 20205, count = 5 }, -- goosebump leather
		},
	},
	["strike"] = {
		text = "critical",
		moneyRequired = 16700,
		itemList = {
			{ itemId = 11444, count = 20 }, -- protective charm
			{ itemId = 10311, count = 25 }, -- sabretooth
			{ itemId = 22728, count = 5 }, -- vexclaw talon
		},
	},
	["swiftness"] = {
		text = "speed",
		moneyRequired = 5225,
		itemList = {
			{ itemId = 17458, count = 15 }, -- damselfly wing
			{ itemId = 10302, count = 25 }, -- compass
			{ itemId = 14081, count = 20 }, -- waspoid wing
		},
	},
	["vampirism"] = {
		text = "life leech",
		moneyRequired = 10475,
		itemList = {
			{ itemId = 9685, count = 25 }, -- vampire teeth
			{ itemId = 9633, count = 15 }, -- bloody pincers
			{ itemId = 9663, count = 5 }, -- piece of dead brain
		},
	},
	["vibrancy"] = {
		text = "paralysis removal",
		moneyRequired = 15000,
		itemList = {
			{ itemId = 22053, count = 20 }, -- wereboar hooves
			{ itemId = 23507, count = 15 }, -- crystallized anger
			{ itemId = 28567, count = 5 }, -- quill
		},
	},
	["void"] = {
		text = "mana leech",
		moneyRequired = 17400,
		itemList = {
			{ itemId = 11492, count = 25 }, -- rope belt
			{ itemId = 20200, count = 25 }, -- silencer claws
			{ itemId = 22730, count = 5 }, -- some grimeleech wings
		},
	},
	-- Elemental damage packages
	["electrify"] = {
		text = "energy damage",
		moneyRequired = 3770,
		itemList = {
			{ itemId = 18993, count = 25 }, -- rorc feather
			{ itemId = 21975, count = 5 }, -- peacock feather fan
			{ itemId = 23508, count = 1 }, -- energy vein
		},
	},
	["frost"] = {
		text = "ice damage",
		moneyRequired = 9750,
		itemList = {
			{ itemId = 9661, count = 25 }, -- frosty heart
			{ itemId = 21801, count = 10 }, -- seacrest hair
			{ itemId = 9650, count = 5 }, -- polar bear paw
		},
	},
	["reap"] = {
		text = "death damage",
		moneyRequired = 3475,
		itemList = {
			{ itemId = 11484, count = 25 }, -- pile of grave earth
			{ itemId = 9647, count = 20 }, -- demonic skeletal hand
			{ itemId = 10420, count = 5 }, -- petrified scream
		},
	},
	["scorch"] = {
		text = "fire damage",
		moneyRequired = 15875,
		itemList = {
			{ itemId = 9636, count = 25 }, -- fiery heart
			{ itemId = 5920, count = 5 }, -- green dragon scale
			{ itemId = 5954, count = 5 }, -- demon horn
		},
	},
	["venom"] = {
		text = "earth damage",
		moneyRequired = 1820,
		itemList = {
			{ itemId = 9686, count = 25 }, -- swamp grass
			{ itemId = 9640, count = 20 }, -- poisonous slime
			{ itemId = 21194, count = 2 }, -- slime heart
		},
	},
	-- Elemental protection packages
	["cloud fabric"] = {
		text = "energy protection",
		moneyRequired = 13775,
		itemList = {
			{ itemId = 9644, count = 20 }, -- wyvern talisman
			{ itemId = 14079, count = 15 }, -- crawler head plating
			{ itemId = 9665, count = 10 }, -- wyrm scale
		},
	},
	["demon presence"] = {
		text = "holy protection",
		moneyRequired = 20250,
		itemList = {
			{ itemId = 9639, count = 25 }, -- cultish robe
			{ itemId = 9638, count = 25 }, -- cultish mask
			{ itemId = 10304, count = 20 }, -- hellspawn tail
		},
	},
	["dragon hide"] = {
		text = "fire protection",
		moneyRequired = 10850,
		itemList = {
			{ itemId = 5877, count = 20 }, -- green dragon leather
			{ itemId = 16131, count = 10 }, -- blazing bone
			{ itemId = 11658, count = 5 }, -- draken sulphur
		},
	},
	["lich shroud"] = {
		text = "death protection",
		moneyRequired = 5650,
		itemList = {
			{ itemId = 11466, count = 25 }, -- flask of embalming fluid
			{ itemId = 22007, count = 20 }, -- gloom wolf fur
			{ itemId = 9660, count = 5 }, -- mystical hourglass
		},
	},
	["quara scale"] = {
		text = "ice protection",
		moneyRequired = 3650,
		itemList = {
			{ itemId = 10295, count = 25 }, -- winter wolf fur
			{ itemId = 10307, count = 15 }, -- thick fur
			{ itemId = 14012, count = 10 }, -- deepling warts
		},
	},
	["snake skin"] = {
		text = "earth protection",
		moneyRequired = 12550,
		itemList = {
			{ itemId = 17823, count = 25 }, -- piece of swampling wood
			{ itemId = 9694, count = 20 }, -- snake skin
			{ itemId = 11702, count = 10 }, -- brimstone fangs
		},
	},
}

local npcHandler, _, npcType = npc("Imbuement Assistant", {
	job = "banker",
	outfit = { look = 141, head = 41, body = 72, legs = 39, feet = 96, addons = 3, mount = 688 },
	says = { "Hello adventurer, looking for Imbuement items? Just ask me!" },
	shop = {
		{ "battle stone", buy = 290 },
		{ "blazing bone", buy = 610 },
		{ "bloody pincers", buy = 100 },
		{ "brimstone fangs", buy = 380 },
		{ "brimstone shell", buy = 210 },
		{ "broken shamanic staff", buy = 35 },
		{ "compass", buy = 45 },
		{ "crawler head plating", buy = 210 },
		{ "crystallized anger", buy = 400 },
		{ "cultish mask", buy = 280 },
		{ "cultish robe", buy = 150 },
		{ "cyclops toe", buy = 55 },
		{ "damselfly wing", buy = 20 },
		{ "deepling warts", buy = 180 },
		{ "demon horn", buy = 1000 },
		{ "demonic skeletal hand", buy = 80 },
		{ "draken sulphur", buy = 550 },
		{ "elven hoof", buy = 115 },
		{ "elven scouting glass", buy = 50 },
		{ "elvish talisman", buy = 45 },
		{ "energy vein", buy = 270 },
		{ "fairy wings", buy = 200 },
		{ "fiery heart", buy = 375 },
		{ "flask of embalming fluid", buy = 30 },
		{ "frazzle skin", buy = 400 },
		{ "frosty heart", buy = 280 },
		{ "gloom wolf fur", buy = 70 },
		{ "goosebump leather", buy = 650 },
		{ "green dragon leather", buy = 100 },
		{ "green dragon scale", buy = 100 },
		{ "hellspawn tail", buy = 475 },
		{ "lion's mane", buy = 60 },
		{ "little bowl of myrrh", buy = 500 },
		{ "metal spike", buy = 320 },
		{ "mooh'tah shell", buy = 110 },
		{ "moohtant horn", buy = 140 },
		{ "mystical hourglass", buy = 700 },
		{ "ogre nose ring", buy = 210 },
		{ "orc tooth", buy = 150 },
		{ "peacock feather fan", buy = 350 },
		{ "petrified scream", buy = 250 },
		{ "piece of dead brain", buy = 420 },
		{ "piece of scarab shell", buy = 45 },
		{ "piece of swampling wood", buy = 30 },
		{ "pile of grave earth", buy = 25 },
		{ "poisonous slime", buy = 50 },
		{ "polar bear paw", buy = 30 },
		{ "protective charm", buy = 60 },
		{ "quill", buy = 1100 },
		{ "rope belt", buy = 66 },
		{ "rorc feather", buy = 70 },
		{ "sabretooth", buy = 400 },
		{ "seacrest hair", buy = 260 },
		{ "silencer claws", buy = 390 },
		{ "slime heart", buy = 160 },
		{ "snake skin", buy = 400 },
		{ "some grimeleech wings", buy = 1200 },
		{ "strand of medusa hair", buy = 600 },
		{ "swamp grass", buy = 20 },
		{ "thick fur", buy = 150 },
		{ "vampire teeth", buy = 275 },
		{ "vexclaw talon", buy = 1100 },
		{ "war crystal", buy = 460 },
		{ "warmaster's wristguards", buy = 200 },
		{ "waspoid wing", buy = 190 },
		{ "wereboar hooves", buy = 175 },
		{ "winter wolf fur", buy = 20 },
		{ "wyrm scale", buy = 400 },
		{ "wyvern talisman", buy = 265 },
	},
	messages = {
		greet = "Hello |PLAYERNAME|, say {imbuement packages} or {trade} for buy imbuement items.",
		walkaway = "See you later |PLAYERNAME| come back soon.",
		farewell = "See you later |PLAYERNAME| come back soon.",
	},
})

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
	playerImbuementData[creature:getId()] = nil
end

function addItemsToShoppingBag(npc, player)
	local playerId = player:getId()
	local playerData = playerImbuementData[playerId]

	if playerData then
		local moneyRequired = playerData.moneyRequired
		local itemList = playerData.itemList
		if player:getMoney() + player:getBankBalance() < moneyRequired then
			npcHandler:say("Sorry, you don't have enough money", npc, player)
			npcHandler:setTopic(player:getId(), 0)
			return false, "You don't have enough money."
		end

		local totalWeight = 0
		for _, item in pairs(itemList) do
			local itemType = ItemType(item.itemId)
			totalWeight = totalWeight + (itemType:getWeight() * item.count)
		end

		if player:getFreeCapacity() < totalWeight then
			return false, "You don't have enough weight."
		end

		if player:getFreeBackpackSlots() == 0 then
			return false, "You don't have enough room."
		end

		local shoppingBag = player:addItem(2856, 1) -- present box
		for _, item in pairs(itemList) do
			shoppingBag:addItem(item.itemId, item.count)
		end

		player:removeMoneyBank(moneyRequired)

		return true
	end

	return false
end

local function purchaseItems(npc, player, message)
	local packageData = imbuementPackagesData[message]
	if packageData and npcHandler:getTopic(player:getId()) == 1 then
		npcHandler:say("Do you want to buy items for " .. packageData.text .. " imbuement for " .. packageData.moneyRequired .. " gold?", npc, player)
		npcHandler:setTopic(player:getId(), 2)
		playerImbuementData[player:getId()] = {
			moneyRequired = packageData.moneyRequired,
			itemList = packageData.itemList,
		}
	end
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local imbuementPackages =
		"These are the available imbuement packages, Skill increase: {bash}, {blockade}, {chop}, {epiphany}, {precision}, {slash}. Additional attributes: {featherweight}, {strike}, {swiftness}, {vampirism}, {vibrancy}, {void}. Elemental damage: {electrify}, {frost}, {reap}, {scorch}, {venom}. Elemental protection: {cloud fabric}, {demon presence}, {dragon hide}, {lich shroud}, {quara scale}, {snake skin}."
	if MsgContains(message, "imbuement packages") then
		npcHandler:setTopic(playerId, 1)
		npcHandler:say(imbuementPackages, npc, creature)
	elseif imbuementPackagesData[message] then
		purchaseItems(npc, player, message)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 2 then
		local success, message = addItemsToShoppingBag(npc, player)
		if not success then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, message)
			npcHandler:setTopic(playerId, 1)
			npcHandler:say(imbuementPackages, npc, player)
			return
		end

		playerImbuementData[playerId] = nil
		npcHandler:say("You have successfully completed your purchase of the items.", npc, player)
		npcHandler:setTopic(playerId, 1)
		npcHandler:say(imbuementPackages, npc, creature)
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
