-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bank from anywhere. NPCs do the same, with the same rules.
local function gold(amount)
	local text = ("%d"):format(amount)
	return (text:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

on.say({
	words = "!balance",
	about = "Tells how much gold you have in the bank.",
	run = function(player)
		player:message(("Your current bank balance is %s."):format(gold(player:balance())), "look")
	end,
})

on.say({
	words = "!deposit",
	about = "Puts gold you carry in the bank, or all of it.",
	takes = { { "amount", "text" } },
	run = function(player, given)
		local amount = given.amount == "all" and player:money() or tonumber(given.amount:match("^%d+$"))
		if not amount or amount < 1 or amount > 2 ^ 53 then
			return player:refuse("Use: !deposit amount, or !deposit all")
		elseif not player:deposit(amount) then
			return player:refuse("You don't have enough money.")
		end
		player:message(("You have deposited %s gold coins."):format(gold(amount)), "look")
	end,
})

on.say({
	words = "!withdraw",
	about = "Takes gold out of the bank.",
	takes = { { "amount", "number", least = 1 } },
	run = function(player, given)
		if not player:withdraw(given.amount) then
			return player:refuse("You don't have enough money, or no room for it.")
		end
		player:message(("You have withdrawn %s gold coins."):format(gold(given.amount)), "look")
	end,
})

on.say({
	words = "!transfer",
	about = "Sends gold from your bank to the one of another character.",
	takes = { { "name", "character" }, { "amount", "number", least = 1 } },
	run = function(player, given)
		if given.name.character == player:character() then
			return player:refuse("You cannot send gold to yourself.")
		elseif not player:send_money(given.name, given.amount) then
			return player:refuse("The transfer was not possible. Check your balance.")
		end
		player:message(("You have transferred %s gold coins to %s."):format(gold(given.amount), given.name.name), "look")
	end,
})
