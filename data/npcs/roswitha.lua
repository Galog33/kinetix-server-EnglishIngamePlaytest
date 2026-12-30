local npcHandler = npc("Roswitha", {
	outfit = { look = 138, head = 114, body = 118, legs = 113, feet = 3 },
	messages = {
		greet = "Hello, my lad. Sit down, have a drink, why don't you?",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "Harsin") then
		if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission13) == 1 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission14) < 1 then
			npcHandler:say("I'm sorry, but Harsin no longer lives here. He ordered a local named Quandon to transport all his stuff somewhere. I don't know where he moved, but Quandon should be able to help you with this information.", npc, creature)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission14, 1)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.DoorQuandon, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

local PINT, PRICE, FREE_AGAIN = 21137, 10, 3600

-- ASSUMED(15.40): her words for all of these.
npcHandler:answers({
	{
		"pint", reset = true,
		when = function(player) return player:own():wait_left("pint_of_glooth") <= 0 end,
		text = "The first one is on the house, my dear. Drink it while it is fresh!",
		action = function(player)
			player:own():start_wait("pint_of_glooth", FREE_AGAIN)
			player:own():hand(PINT)
		end,
	},
	{ "pint", text = "You already had one on the house. If you are still thirsty, ask me for a {drink}.", reset = true },
	{
		"drink", text = ("A pint of glooth for %d gold?"):format(PRICE),
		yes = {
			text = function(player)
				if not player:removeMoneyBank(PRICE) then
					return "I'm sorry, but you don't have enough money."
				end
				player:own():hand(PINT)
				return "Here you are. Drink it while it is fresh!"
			end,
			reset = true,
		},
		no = { text = "Maybe later, then.", reset = true },
	},
})
