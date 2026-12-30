local configMarks = {
	{ mark = "shops", position = Position(32335, 31803, 7), markId = MAPMARK_BAG, description = "Shops" },
	{ mark = "depot", position = Position(32331, 31782, 7), markId = MAPMARK_LOCK, description = "Depot" },
	{ mark = "temple", position = Position(32360, 31782, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local npcHandler = npc("Guide Alexena", {
	job = "banker",
	outfit = { look = 137, head = 115, body = 94, legs = 78, feet = 114 },
	says = {
		"Free escort to the depot for newcomers!",
		"Hello, is this your first visit to Carlin? I can show you around a little.",
		"I can tell you all about the status this world is in.",
		"Talk to me if you need directions.",
		"Need some help finding your way through Carlin?",
	},
	messages = {
		greet = "Welcome to Carlin, |PLAYERNAME|! Would you like some information and a map guide?",
		walkaway = "Good bye.",
		farewell = "Good bye and enjoy your stay in Carlin, |PLAYERNAME|.",
	},
	answers = include("world_changes").guide({
		{ "information", text = "Currently, I can tell you all about the town, its temple, the bank, shops, spell trainers and the depot, as well as about the world status." },
		{ "temple", text = "The temple can be found in one of the uptown districts. Look for stairs up from the lower city, you'll find the temple in the northwest of the upper city." },
		{ "bank", text = "The bank is on the left side of the depot. Eva will be at your service there." },
		{ "shops", text = "You can buy weapons, armor, tools, gems, magical equipment, furniture, spells and food here." },
		{ "depot", text = "The depot is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there." },
		{ "job", text = "I'll help you find your way through Carlin, the amazon town. I can mark important locations on your map and give you some information about the town and the world status." },
		{ "town", text = "This city is ruled by Queen Eloise with the help of her female brigade. We have a lot of shops here as well as the usual facilities like depot, temple and so on." },
		{ "name", text = "I'm Alexena, at your service!" },
		-- Dialogue keywords the NPC answers on the official server
		{ "queen eloise", text = "Queen Eloise rules this city and can also promote your vocation once you have reached level 20. Her castle is in the north-western part of town." },
		{ "weapons", text = "Rowenna's smithy is just south west of the depot. Distance weapons and ammunition can be bought at Perac's shop west of the depot." },
		{ "armor", text = "Cornelia's armor shop is just south of the depot, on the Central Plaza." },
		{ "tools", text = "General goods like ropes and shovels can be bought in Sarina's shop south of the depot, on the Central Plaza." },
		{ "gems", text = "No, you can't buy gems here. I guess the amazons are not like other women in that respect." },
		{ "magical", text = "Magical equipment like runes and potions can be bought at Rachel's. Her shop is in the very southern part of town." },
		{ "furniture", text = "Nydala sells furniture in the southern part of town, just to the left of Rachel's magical store." },
		{ "spells", text = "You can learn new knight spells from Trisha in the northern part of town." },
		{ "food", text = "Imalas sells all sorts of fruits and vegetables south of the depot. Lector sells meat south east of the depot." },
		{ "spell trainers", text = "You can learn new knight spells from Trisha in the northern part of town." },
		{ "escort", text = "This service is only for newcomers below level 10. I think you can manage the way on your own! If you need marks on your map, let me know." },
		{ "world status", text = "If you'd like to know the status of this world just say the keyword for a world change." },
		{ "change", text = "Valid keywords are: Horestis, Mage Tower, Master's Voice, Swamp Fever, Thornfire, Twisted Waters, Awash, Steamship, Horses, Overhunting, Demon War, Sea Serpent, Deepling or Hive." },
		{ "keyword", text = "Valid keywords are: Horestis, Mage Tower, Master's Voice, Swamp Fever, Thornfire, Twisted Waters, Awash, Steamship, Horses, Overhunting, Demon War, Sea Serpent, Deepling or Hive." },
		{ "harbour", text = "That's where we are standing right now. You can travel between the Tibian settlements using this ship if you have a premium account, that is." },
		{ "post", text = "The post office is at the entrance of the depot. Very convenient! Liane will be glad to help you." },
		{ "blessings", text = "Blessings reduce the death penalty, meaning that if you should die, you will lose less experience, fewer skill points and fewer to no items, if you have all five blessings." },
	}),
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "map", "marks" }, message) then
		npcHandler:say("Would you like me to mark locations like - for example - the depot, bank and shops on your map?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Here you go.", npc, creature)
		local mark
		for i = 1, #configMarks do
			mark = configMarks[i]
			player:addMapMark(mark.position, mark.markId, mark.description)
		end
		player:own():collect_toward("Territorial", "Alexena", 10)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
