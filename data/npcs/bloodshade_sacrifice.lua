local ACCESS, OPEN = "rotten_blood.access", 4
local PRICE = 5000000

local function is_open(player)
	return (player:own():data(ACCESS) or 0) >= OPEN
end

local npcHandler = npc("Bloodshade Sacrifice", {
	name = "A Bloodshade",
	job = "banker",
	outfit = { look = 1414 },
	still = true,
	messages = {
		greet = "Mortal! If you are on a {quest} to serve the blood god, my master - be greeted!",
		walkaway = "Bye.",
		farewell = "Bye, |PLAYERNAME|.",
	},
})

local function buy(npc, player)
	local answer = "The bargain has been made, the business is done."
	if is_open(player) then
		answer = "You already have access."
	elseif player:removeMoneyBank(PRICE) then
		player:own():set_data(ACCESS, OPEN)
	else
		answer = "Sorry, you don't have enough gold."
	end
	npcHandler:say(answer, npc, player)
	return true
end

npcHandler:answers({
	{ "quest", when = is_open, text = "You already have access." },
	{
		"quest",
		text = {
			"To enter the realm of the sanguine master and destroy its spawn, a sufficient sacrifice is imperative. ...",
			"Find and slay the keeper of blooded tears and bring the nectar of his eyes before the blood god. Present your gift on the sacrificial altar. ...",
			"After - and under no circumstances before - you have completed this procedure, you can enter the sacred fluid. You can, of course also take a slightly faster... {detour}.",
		},
		answers = {
			{
				"detour",
				text = {
					"Hm. I see. Well, I will be frank. Every blood sacrifice has its price. Blood money will please the blood god... just as well. ...",
					"The sum would be five million gold pieces and I... my master will be pleased. Are you prepared for a sacrifice such as this?",
				},
				yes = {
					text = "You are willing to pay 5000000 gold pieces, then? There is no turning back after our... transaction is complete. Are you sure?",
					yes = { run = buy },
					no = "Ok then not.",
				},
				no = "Ok then not.",
			},
		},
	},
})
