npc("Eclesius", {
	outfit = { look = 130, body = 91, legs = 12, feet = 95, addons = 3 },
	says = {
		"I'm looking for a new assistant!",
		"Err, what was it again that I wanted...?",
		"Do come in! Mind the step of the magical door, though.",
		"I'm so sorry... I promise it won't happen again. Problem is, I can't remember where I made the error...",
		"Actually, I STILL prefer inexperienced assistants. They're easier to keep an eye on and don't tend to backstab you.",
		"So much to do, so much to do... uh... where should I start?",
	},
	messages = {
		greet = "Who are you? What do you want? You seem too experienced to become my assistant. Please leave.",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "first dragon", text = "He was bested in combat, but the hero who killed him, was that humble that he never claimed the fame." },
		{ "assistant", text = "As my assistant you can carry out daily tasks and solve missions for me." },
		{ "eclesius", text = "Yes?" },
		{ "prevent", text = "What's wrong? Are you afraid to go down there? There's absolutely no reason for that. Me? Erm... my knees, you know. Stairs are such a trial for me. Go on! Secure the cage and calm the demon!" },
		{ "turian", text = "Oh dear. It's all my fault that he is the way he is now. That much I can remember. <sniff>" },
		{ "venore", text = "It's to the far east of here. You can either reach it by ship or walk there, but it's QUITE a walk. I think." },
		{ "player", text = "Was that your name...? |PLAYERNAME|? Really? <scratches head> Fine then... hello |PLAYERNAME|!" },
		{ "sorry", text = "Yes, you SHOULD be sorry!" },
		{ "thais", text = "I moved away from there for a reason. I just can't remember what the reason was." },
		{ "thank", text = "What are you thanking me for? <scratches head>" },
		{ "name", text = "My name is Eclesius. And I'm quite happy that my memory works almost all of the time." },
		{ "frog", text = "Oh dear. It's all my fault that he is the way he is now. That much I can remember. <sniff>" },
		{ "hint", text = "Hint? What kind of hint?" },
		{ "job", text = "I have a lot of work to do. I'm a very wise sorcerer, you see. So I'm busy creating magic fields, inventing new spells, reading books, summoning creatures... all very complex. That's why I need assistants for the easy work." },
		{ "key", text = "Where did I put that key, erm... I think it's somewhere in my lab. But then again my memory is not the best." },
	},
})
