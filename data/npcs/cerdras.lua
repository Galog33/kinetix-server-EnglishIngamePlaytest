local npcHandler = npc("Cerdras", {
	outfit = { look = 144, head = 20, body = 96, legs = 41, feet = 22, addons = 2 },
	messages = {
		greet = "Greetings my friend!",
		farewell = "May Crunor bless and guide you, |PLAYERNAME|.",
	},
	answers = {
		{ "job", text = "I'm merely a humble druid like so many others here. I may not be the most talented of healers, but I am gifted with a special atunement to the elements." },
		{ "nature", text = "For me, nature is the harmony of the elements. This harmony can be disturbed by certain events, but nature always finds its way back to harmony in the end." },
		-- Dialogue keywords the NPC answers on the official server
		{ "druid", text = "<sigh> Druids are supposed to be healers and preservers of nature. And what have most of us become? Hunters and killers who are only interested in furthering their own cause." },
		{ "name", text = "I am Cerdras of the Carlinian Druid Guild." },
		{ "earth", text = "The song of earth is always with me. As is the song of air. Both are often in some kind of harmony and sometimes it is hard to separate the one from the other. ... If I concentrate hard enough I can distinguish the many individual songs that make the melody. ... Each boulder, each stone, each grain of sand has its own voice in the symphony of the great melody." },
		{ "yalahari", text = "I have heard little of the Yalahari. And the little that I know does not tempt me to learn more." },
		{ "yalahar", text = "The city sounds like a urban nightmare to me." },
		{ "hunt", text = "The hunt can be part of the cycle of life and death. Nowadays that cycle has been broken. People take more than they give and greed dictates their actions." },
		{ "crunor", text = "Crunor has not forsaken us despite our failings. Crunor's love for life is truly great." },
		{ "greed", text = "Crunor has not forsaken us despite our failings. Crunor's love for life is truly great." },
		{ "golem", text = "I have indeed gathered some knowledge in the field of elemental golems. Particularly the secrets of the Earth element, which is involved in the process of their creation." },
		{ "telas", text = "Ah, yes, dear Telas. It is a pity that he has closed his eyes to nature's beauty, but I can't reproach him for that." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "elements") then
		npcHandler:say({
			"How can I explain my connection to the elements so that you can understand it? Hmmm, it is like a faint melody, a song, that is always there. ...",
			"I hear that melody shifting in time with the shifts in the elements. With so many years of listening, I have learned to interpret these shifts and so come to a deeper understanding of the elements. ...",
			"It was a natural step for me to become responsible for researching elemental lore. I try to learn as much as I can and share it with my fellow druids. ...",
			"Unfortunately, much of my understanding is instinctive, and our language just doesn't contain the right words for me to express the things I feel adequately.",
		}, npc, creature)
	elseif MsgContains(message, "song") then
		npcHandler:say({
			"It is hard to explain. Of course, it's not a real song as you would understand it. I don't hear it with my ears, but rather, I feel it deep inside of me. ...",
			"Calling it a song or melody is the best I can do to describe it to those who don't share this kind of perception. ...",
			"It also helps me to express and understand something for which our language has no appropriate expression. ...",
			"You know, we are so dependent on words that we can't think about concepts when we don't have words for them. ...",
			"I sometimes think words have become just as much of a hindrance as a help. ...",
			"Perhaps we would fare better if only we forgot words and dealt purely in feelings. Then perhaps all of us could hear the wonderful melody of nature.",
		}, npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
