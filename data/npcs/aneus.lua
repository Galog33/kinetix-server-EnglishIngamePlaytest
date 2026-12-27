local npcHandler = npc("Aneus", {
	outfit = { look = 129, head = 38, body = 50, legs = 58, feet = 116 },
	messages = {
		greet = "Greetings adventurer |PLAYERNAME|. What leads you to me?",
		farewell = "Good bye and take care of you!",
	},
	answers = {
		{ "soldiers", text = "It was the elite of the whole army. They were called the Red Legion (also known as the bloody legion)." },
		{ "orcs", text = "The orcs attacked the workers from time to time and so they disturbed the WORKS on the city." },
		{ "cruelty", text = "The soldiers treated the workers like slaves." },
		{ "island", text = "The General of the Red Legion became very angry about these attacks and after some months he STROKE back!" },
		-- Dialogue keywords the NPC answers on the official server
		{ "name", text = "My name is Aneus, the storyteller." },
		{ "job", text = "I'm a storyteller." },
		{ "carlin", text = "The story of Carlin is closely related to the story of the Fields of Glory. If you are interested in details, ask me about the story." },
		{ "thais", text = "Thais is an ancient city. It has its origin in a hamlet called Tradespot. To learn more about its growth and rise, ask someone else. I don't know this story." },
		{ "ab'dendriel", text = "The elves love stories. I learnt a lot while I lived in their city for a while. You should travel there and talk to the elves, too, and don't forget to visit their library." },
		{ "library", text = "Most cities have small libraries filled with treasures in the form of stories. The biggest library is located in the White Raven Monastery." },
		{ "white raven monastery", text = "The White Raven Monastery houses the biggest library in the known world. The monks there are a bit reclusive, though, and the Isle of the Kings is somewhat difficult to reach." },
		{ "isle of the kings", text = "The Isle of the Kings is the burial place of the Thaian nobility. For many centuries each king and many nobles have been buried there." },
		{ "bruno", text = "I don't know much about him. I only know that he's selling fish in the village." },
		{ "marlene", text = "A lovely woman. Still, I give you a hint: Better stay away from her! <grins>" },
		{ "graubart", text = "I don't know much about him. He sails much and he has seen nearly the whole world." },
		{ "dwarves", text = "The dwarfs have a rich history and like to tell about it. Actually some dwarfs are so old that they experienced many events in history themselves." },
		{ "gods", text = "The gods had great influence on humanity and other races. There are many stories related to them ... In fact, there are so many stories that it won't be sufficient to talk to some people, you will also have to research many books to learn about them." },
		{ "ferumbras", text = "The stories about him are stories of grief, revenge and destruction. You can hear them almost everywhere. My story deals with similar topics but with other people." },
		{ "excalibug", text = "This is a story for another day." },
		{ "fields of glory", text = "Ok, sit down and listen. Back in the early days, one of the ancestors of our king Tibianus III wanted to build the best city in whole Tibia." },
		{ "ancestors", text = "Please forgive me. I forgot his name. I'm getting old." },
		{ "work harder", text = "The soldiers treated them like slaves." },
		{ "slaves", text = "You don't know what a slave is? I really hope that you will never have to make this experience." },
		{ "struck", text = "The soldiers of the Red Legion went to the island by night. The orcs were not prepared and the Red Legion killed hundreds of orcs with nearly no loss. ... Afterwards, they walked back to the castle." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "story") then
		npcHandler:say({
			"Ok, sit down and listen. Back in the early days, one of the ancestors ... <press m for more>",
			"... of our king Tibianus III wanted to build the best CITY in whole of Tibia.",
		}, npc, creature)
	elseif MsgContains(message, "city") then
		npcHandler:say({
			"The works on this new city began and the king sent his best ... <m>",
			"... SOLDIERS to protect the workers from ORCS and to make them WORK HARDER.",
		}, npc, creature)
	elseif MsgContains(message, "works") then
		npcHandler:say({
			"The development of the city was fine. Also a giant castle was build ... <m>",
			"... northeast of the city. But more and more workers started to REBEL because of the bad conditions.",
		}, npc, creature)
	elseif MsgContains(message, "rebel") then
		npcHandler:say({
			"All rebels were brought to the giant castle. Guarded by the Red Legion, ... <m>",
			"... they had to work and live in even worser conditions. Also some FRIENDS of the king's sister were brought there.",
		}, npc, creature)
	elseif MsgContains(message, "friends") then
		npcHandler:say({
			"The king's sister was pretty upset about the situation there but her brother ... <m>",
			"... didn't want to do anything about this matter. So she made a PLAN to destroy the Red Legion for their CRUELTY forever.",
		}, npc, creature)
	elseif MsgContains(message, "plan") then
		npcHandler:say({
			"She ordered her loyal druids and hunters to disguise themselves ... <m>",
			"... as orcs from the near ISLAND and to ATTACK the Red Legion by night over and over again.",
		}, npc, creature)
	elseif MsgContains(message, "stroke") then
		npcHandler:say({
			"Most of the Red Legion went to the island by night. The orcs ... <m>",
			"... were not prepared and the Red Legion killed hundreds of orcs ... <m>",
			"... with nearly no loss. After they were satisfied they WALKED BACK to the castle.",
		}, npc, creature)
	elseif MsgContains(message, "walked back") then
		npcHandler:say({
			"It is said that the orcish shamans cursed the Red Legion. <m>",
			"Nobody knows. But one third of the soldiers died by a disease on the way back. <m>",
			"And the orcs wanted to take revenge, and after some days they stroke back! <m>",
			"The orcs and many allied cyclopses and minotaurs from all ...<m>",
			"... over Tibia came to avenge their friends, and they killed nearly all ... <m>",
			"... workers and soldiers in the castle. The HELP of the king's sister came too late.",
		}, npc, creature)
	elseif MsgContains(message, "help") then
		npcHandler:say({
			"She tried to rescue the workers but it was too late. The orcs ... <m>",
			"... started immediately to attack her troops, too. Her royal troops ... <m>",
			"... went back to the city. A TRICK saved the city from DESTRUCTION.",
		}, npc, creature)
	elseif MsgContains(message, "destruction") then
		npcHandler:say({
			"They used the same trick as against the Red Legion and the orcs ... <m>",
			"... started to fight their non-orcish-allies. After a bloody long fight ... <m>",
			"... the orcs went back to their cities. The city of Carlin was rescued. <m>",
			"Since then, a woman has always been ruling over Carlin and this statue ... <m>",
			"... was made to remind us of their great tactics against the orcs ... <m>",
			"... and the Red Legion. So that was the story of Carlin and these Fields of Glory. I hope you liked it. *He smiles*",
		}, npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
