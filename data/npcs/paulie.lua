local npcHandler = npc("Paulie", {
	job = "banker",
	-- Nobody sends gold away from Rookgaard.
	bank = {
		transfers = false,
		guilds = false,
		-- Mission 8 of The Rookie Guard Quest: a gift with the first deposit.
		gift = function(player)
			if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission08) ~= 1 then
				return nil
			end
			Bank.credit(player, 50)
			player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission08, 2)
			return "Alright, we have added the amount of %d +50 gold to your {balance} - that is the money you deposited plus a bonus of 50 gold. Thank you! You can withdraw your money anytime."
		end,
	},
	outfit = { look = 128, head = 78, body = 86, legs = 114, feet = 116 },
	still = true,
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	messages = {
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
})

local function greetCallback(npc, creature)
	local player = Player(creature)
	-- Mission 8: The Rookie Guard Quest
	if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission08) == 1 then
		npcHandler:setMessage(MESSAGE_GREET, "Welcome |PLAYERNAME|! Special newcomer offer, today only! Deposit some money - or {deposit ALL} of your money! - and get 50 gold for free!")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?")
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
