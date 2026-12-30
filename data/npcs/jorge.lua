local function onAddFocus(npc, creature)
	local playerId = creature:getId()
end

local function onReleaseFocus(npc, creature)
	local playerId = creature:getId()
end

local items = {
	[1] = { name = "Abacus", id = 19151 },
	[2] = { name = "Assassin Doll", id = 28897 },
	[3] = { name = "Bag of Oriental Spices", id = 23682 },
	[4] = { name = "Bookworm Doll", id = 28895 },
	[5] = { name = "Citizen Doll", id = 43511 },
	[6] = { name = "Crimson Doll", id = 25981 },
	[7] = { name = "Doll of Durin the Almighty", id = 23679 },
	[8] = { name = "Dragon Eye", id = 22027 },
	[9] = { name = "Dragon Goblet", id = 31265 },
	[10] = { name = "Draken Doll", id = 25979 },
	[11] = { name = "Emblem", id = 25980 },
	[12] = { name = "Encyclopedia", id = 23678 },
	[13] = { name = "Friendship Amulet", id = 19153 },
	[14] = { name = "Frozen Heart", id = 19156 },
	[15] = { name = "Golden Falcon", id = 28896 },
	[16] = { name = "Golden Newspaper", id = 23681 },
	[17] = { name = "Goromaphone", id = 34210 },
	[18] = { name = "Hand Puppets", id = 23676 },
	[19] = { name = "Imortus", id = 23683 },
	[20] = { name = "Jade Amulet", id = 31268 },
	[21] = { name = "Key of Numerous Locks", id = 19152 },
	[22] = { name = "Little Adventurer Doll", id = 37058 },
	[23] = { name = "Loremaster Doll", id = 31267 },
	[24] = { name = "Lucky Clover Amulet", id = 37059 },
	[25] = { name = "Mathmaster Shield", id = 25982 },
	[26] = { name = "Medusa Skull", id = 23680 },
	[27] = { name = "Music Box", id = 23677 },
	[28] = { name = "Noble Sword", id = 22028 },
	[29] = { name = "Norseman Doll", id = 19150 },
	[30] = { name = "Old Radio", id = 28894 },
	[31] = { name = "Orc's Jaw Shredder", id = 19155 },
	[32] = { name = "Phoenix Statue", id = 22026 },
	[33] = { name = "Pigeon Trophy", id = 31266 },
	[34] = { name = "Shield of Destiny", id = 43517 },
	[35] = { name = "Shield of Endless Search", id = 37060 },
	[36] = { name = "The Mexcalibur", id = 19154 },
	[37] = { name = "Tibiora's Box", id = 43510 },
	[38] = { name = "love elixir", id = 49272 },
	[39] = { name = "chaos critical dice", id = 49273 },
	[40] = { name = "magic hat", id = 51314 },
	[41] = { name = "Banor doll", id = 51315 },
	[42] = { name = "bard doll", id = 51316 },
	[43] = { name = "Aylie", id = 51317 },
	[44] = { name = "Aurora's Collection", id = 51318 },
	[45] = { name = "the dragon spirit", id = 51319 },
	[46] = { name = "dread doll", id = 51468 },
	[47] = { name = "beaver of wisdom", id = 53633 },
	[48] = { name = "war backpack", id = 53634 },
	[49] = { name = "bonelord tome", id = 53635 },
	[50] = { name = "wicked witch", id = 53636 },
	[51] = { name = "Tibiapedia", id = 53637 },
}

local npcHandler = npc("Jorge", {
	outfit = { look = 159, head = 38, body = 77, legs = 78, feet = 94 },
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "replicating", text = "The art of creating something that looks and feels and behaves like the original. It requires a lot of appreciation for detail, diligence and time. But the outcome is ultimately rewarding, don't you think? Anyway, could you help me, please?" },
		{ "carving", text = "Yes, carving. The fine art of taking an undefined, amorphous, something, a knife and making something beautiful out of it. ... Actually, it is creating something by reducing it. Beautiful, eh? I had some years to practice what my grandpa taught me - so feel free to look around later, but first - can you help me?" },
		{ "raids", text = "Yes, raids. From time to time, a special horde of monsters appears somewhere on this world. You will see it when it happens - just follow the people rushing there! Or ask your fellow adventurers when and where a certain raid is expected." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Implementing the "souvenir" message interaction
	if MsgContains(message, "souvenir") then
		npcHandler:say({
			"In this category I can offer you a Norseman doll, an abacus, a key of numerous locks, a friendship amulet, a mexcalibur sword, an orc shredder, a frozen heart, a phoenix statue, a dragon eye and a noble sword. Or: ...",
			"A hand puppet, a music box, an encyclopedia, a Durin doll, a medusa skull, a newspaper, a bag of spices or an Exhiti imortus. ...",
			"A mathmaster shield, a draken doll, an emblem, a crimson doll, an old radio, a bookworm doll, a golden falcon and an assassin doll. ...",
			"A dragon goblet, a pigeon trophy, a loremaster doll and a jade amulet. ...",
			"All listed souvenirs are at 20 silver raid tokens each. Which one of them do you want?",
		}, npc, creature)
		npcHandler:setTopic(playerId, 1)
		return true
	end

	-- Checking if the player responded with an item name after "souvenir"
	if npcHandler:getTopic(playerId) == 1 then
		for i = 1, #items do
			if MsgContains(message, items[i].name) then
				if creature:getItemCount(19083) >= 20 then
					creature:removeItem(19083, 20)
					doPlayerAddItem(creature, items[i].id, 1)
					npcHandler:say("You just swapped 20 silver raid tokens for 1 " .. items[i].name .. ".", npc, creature)
				else
					npcHandler:say("I'm sorry, I need at least 20 silver tokens for that. Please come back when you have them.", npc, creature)
				end
				npcHandler:setTopic(playerId, 0) -- Reset topic after processing
				return true
			end
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_SET_INTERACTION, onAddFocus)

npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
