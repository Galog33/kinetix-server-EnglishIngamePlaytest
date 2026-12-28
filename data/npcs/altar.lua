local DARKLIGHT_HEART, TAINTED_HEART, HEARTS = 43855, 43854, 5
local BAG, PRICE = 43895, 50000000

local npcHandler = npc("Altar", {
	outfit = { item = 43845 },
	still = true,
	messages = {
		greet = "Kneel before the all-devouring power of blooded decay.",
		walkaway = "Bye.",
		farewell = "Bye, |PLAYERNAME|.",
	},
})

local function sacrifice(npc, player)
	local own = player:own()
	local answer
	if own:carries(DARKLIGHT_HEART) < HEARTS or own:carries(TAINTED_HEART) < HEARTS then
		answer = "Sorry, you don't have all items."
	elseif not player:removeMoneyBank(PRICE) then
		answer = "Sorry, you don't have enough gold."
	else
		own:take(DARKLIGHT_HEART, HEARTS)
		own:take(TAINTED_HEART, HEARTS)
		own:hand(BAG, 1)
		answer = "Your sacrifice has been accepted, mortal. Embrace your reward!"
	end
	npcHandler:say(answer, npc, player)
	return true
end

npcHandler:answers({
	{
		"kneel", text = "Prepare your offer and cling to the sanctitity of this place.",
		answers = {
			{
				"offer",
				text = "Five tainted hearts and five darklight hearts drowned in a worldly wealth of 50000000 gold pieces for the righteous. Are you prepared?",
				yes = { run = sacrifice },
				no = "Ok then not.",
			},
		},
	},
})
