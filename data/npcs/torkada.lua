local npcHandler = npc("Torkada", {
	outfit = { look = 1243, head = 59, body = 78, legs = 78, feet = 57 },
	still = true,
	messages = {
		greet = "Greetings! This isn't the {time} to chitchat though.",
		walkaway = "Bye.",
		farewell = "Bye, |PLAYERNAME|.",
	},
})

local LEVEL = 250

local function is_young(player)
	return player:getLevel() < LEVEL
end

local function was_sent(player)
	return (player:own():data("rotten_blood.access") or 0) > 0
end

-- The door of the expedition opens for whoever was sent, also if that was long ago.
local function send(player)
	local own = player:own()
	own:set_quest("U13_20.RottenBlood.AccessDoor", 1)
	if not was_sent(player) then
		own:set_data("rotten_blood.access", 1)
		player:getPosition():sendMagicEffect(CONST_ME_HOLYAREA)
	end
end

local mission = {
	text = "Are you willing, to bring the fury of the inquisition to that foul place and eradicate all evil you find? Speak, {yes} or {no}?",
	yes = {
		text = {
			"So hereby receive the blessings of the gods, provided by me as the voice of the inquisition! ...",
			"Go now and search the ancient temple in the north-west part of the drefian ruins. Slay the evil that lurks there and cleanse the foul place from its taint!",
		},
		action = send,
	},
	no = "Ok then not.",
}

npcHandler:answers({
	{ "time", also = { "mission" }, when = is_young, text = "You need at least level 250 to start our mission." },
	{ "time", also = { "mission" }, when = was_sent, action = send, text = "You already have accepted this mission." },
	{ "time", text = "This expedition is here on an important {mission} for the inquisition" },
	{ "mission", text = mission.text, yes = mission.yes, no = mission.no },
})
