local configMarks = {
	{ mark = "shops", position = Position(32367, 32197, 7), markId = MAPMARK_BAG, description = "Shops" },
	{ mark = "depot", position = Position(32321, 32212, 7), markId = MAPMARK_LOCK, description = "Depot" },
	{ mark = "temple", position = Position(32369, 32241, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local npcHandler = npc("Guide Luke", {
	job = "banker",
	outfit = { look = 131, head = 132, body = 39, legs = 38, feet = 114 },
	says = {
		"Free escort to the depot for newcomers!",
		"Hello, is this your first visit to Thais? I can show you around a little.",
		"Need some help finding your way through Thais? Let me assist you.",
		"Talk to me if you need directions.",
	},
	messages = {
		greet = "Hello there, |PLAYERNAME| and welcome to Thais! Would you like some {information} and a {map} guide?",
		walkaway = "Good bye.",
		farewell = "Good bye and enjoy your stay in Thais, |PLAYERNAME|.",
	},
	answers = include("world_changes").guide({
		{ "information", text = "I can tell you all about the {town}, its {temple}, the {bank}, {shops}, {spell trainers} and the {depot}, as well as about the {world status}." },
		{ "temple", text = "The temple is in the centre of Thais. Walk east from the harbour and pass by the {depot} until you reach the infamous crossroads, then turn south." },
		{ "bank", text = "We have two bankers, Suzy and Naji. Naji is right in the depot. For Suzi, exit the {depot} to the west and walk south-west. Don't forget that I can {mark} important locations on your map." },
		{ "shops", text = "You can buy {weapons}, {armor}, {tools}, {gems}, {magical} equipment, {furniture} and {food} here." },
		{ "depot", text = "The depot is a place where you can safely store your belongings. You are also protected against attacks there. I {escort} newcomers there." },
		{ "job", text = "I'm a guide, overworked and underpaid. I can mark important locations on your map and give you some information about the town and the world status." },
		{ "thais", text = "Thais is the oldest settlement in Tibia. You can hear its history whisper when walking through the streets. Beware of criminals, but else it's a fine city." },
		{ "name", text = "I'm Luke. No jokes, please, I heard them all!" },
		-- Dialogue keywords the NPC answers on the official server
		{ "spell trainers", text = "Gregor, your trainer, can be found upstairs the knight arena. Walk east from this harbour, pass by the depot, crossroads and shops until you see a muddy arena. There go upstairs. I can mark it for you." },
		{ "world status", text = "If you'd like to know the status of this world just say the keyword for a world change." },
		{ "furniture", text = "Gamon is our furniture trader. His shop is in the north-eastern part of town." },
		{ "weapons", text = "You can buy weapons and armors at Sam's. Walk east from the harbour and pass by the depot until you reach the infamous crossroads, then turn north. Or go to Turvy in the north-eastern part of town." },
		{ "keyword", text = "Valid keywords are: Horestis, Mage Tower, Master's Voice, Swamp Fever, Thornfire, Twisted Waters, Awash, Steamship, Horses, Overhunting, Demon War, Sea Serpent, Deepling or Hive." },
		{ "change", text = "Valid keywords are: Horestis, Mage Tower, Master's Voice, Swamp Fever, Thornfire, Twisted Waters, Awash, Steamship, Horses, Overhunting, Demon War, Sea Serpent, Deepling or Hive." },
		{ "escort", text = "This service is only for newcomers below level 10. I think you can manage the way on your own! If you need marks on your map, let me know." },
		{ "tools", text = "General goods like ropes and shovels can be bought in Gorn's shop north of the temple." },
		{ "magic", text = "Magical equipment like runes and potions can be bought at Xodet's. Walk to the east from this harbour, pass by the depot and crossroads and you will eventually pass his shop. Or go to Topsy in the north-eastern part of town." },
		{ "gems", text = "Hanna buys and sells gems. Her shop is just to the right of the magic shop. Walk east from here and you can't miss it." },
		{ "food", text = "You could buy food at the McRonald's farm in the eastern part of town or at Frodo's tavern, north of the temple." },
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
		player:own():collect_toward("Territorial", "Luke", 10)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
