-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What bankers say: the account of a player, the change of coins and, in
-- `guild_bank.lua`, the gold of a guild.
local kinetix, parts = ...
local native = kinetix.native

-- Where the conversation is, far from the topics of the files.
local AMOUNT, CONFIRM, WHO, WHICH_COIN, COINS = 1001, 1002, 1003, 1004, 1005
local HIGHEST = 2 ^ 32 - 1

local TOO_MUCH = "Sorry, but you can't deposit that much."
local NOT_HERE = "I'm afraid this service is not available to you until you reach the World mainland."
local ANYTHING_ELSE = "As you wish. Is there something else I can do for you?"
local NO_BALANCE = "There is not enough gold on your account."
local NO_GOLD = "You do not have enough gold."

local kinds = {
	deposit = {
		ask = "Please tell me how much gold it is you would like to deposit.",
		sure = "Would you really like to deposit %d gold?",
		lacking = NO_GOLD,
		no = ANYTHING_ELSE,
	},
	withdraw = {
		ask = "Please tell me how much gold you would like to withdraw.",
		sure = "Are you sure you wish to withdraw %d gold from your bank account?",
		lacking = NO_BALANCE,
		no = "The customer is king! Come back anytime you want to if you wish to {withdraw} your money.",
	},
	transfer = {
		ask = "Please tell me the amount of gold you would like to transfer.",
		sure = "So you would like to transfer %d gold to %s?",
		lacking = NO_BALANCE,
		no = "Alright, is there something else I can do for you?",
	},
}

-- Of several in the same words, the first one counts.
local in_order = { "deposit", "withdraw", "transfer" }

-- From one coin to another: how many of the first make how many of the second.
local changes = {
	platinum = { from = ITEM_GOLD_COIN, to = ITEM_PLATINUM_COIN, takes = 100, gives = 1, names = { "gold", "platinum" } },
	crystal = { from = ITEM_PLATINUM_COIN, to = ITEM_CRYSTAL_COIN, takes = 100, gives = 1, names = { "platinum", "crystal" } },
	gold = { from = ITEM_PLATINUM_COIN, to = ITEM_GOLD_COIN, takes = 1, gives = 100, names = { "platinum", "gold" } },
	["from crystal"] = { from = ITEM_CRYSTAL_COIN, to = ITEM_PLATINUM_COIN, takes = 1, gives = 100, names = { "crystal", "platinum" } },
}

local function amount_in(message)
	local amount = tonumber(message:match("%d+"))
	return amount and amount > 0 and amount <= HIGHEST and amount or nil
end

local function balance(player)
	local gold = player:getBankBalance()
	if gold >= 100000000 then
		return ("I think you must be one of the richest inhabitants in the world! Your account balance is %d gold."):format(gold)
	elseif gold >= 10000000 then
		return ("You have made ten millions and it still grows! Your account balance is %d gold."):format(gold)
	elseif gold >= 1000000 then
		return ("Wow, you have reached the magic number of a million gp!!! Your account balance is %d gold!"):format(gold)
	elseif gold >= 100000 then
		return ("You certainly have made a pretty penny. Your account balance is %d gold."):format(gold)
	end
	return ("Your account balance is %d gold."):format(gold)
end

-- Asks for what is missing, or whether it is right. Gives where the
-- conversation goes and what is said, like all that follow.
local function go_on(player, plan)
	local kind = plan.kind
	if not plan.amount then
		return AMOUNT, kind.ask
	elseif plan.amount > (kind == kinds.deposit and player:getMoney() or player:getBankBalance()) or plan.amount == 0 then
		return 0, kind.lacking
	elseif kind == kinds.transfer and not plan.to then
		return WHO, ("Who would you like transfer %d gold to?"):format(plan.amount)
	end
	return CONFIRM, kind.sure:format(plan.amount, plan.to)
end

local function send_to(player, plan, name)
	plan.to = Game.getNormalizedPlayerName(name)
	if not plan.to then
		return 0, "This player does not exist."
	elseif plan.to == player:getName() then
		return 0, "Fill in this field with person who receives your gold!"
	end
	return go_on(player, plan)
end

local function carry_out(player, plan, options)
	local amount = plan.amount
	if plan.kind == kinds.deposit then
		local most = options.most
		if type(most) == "function" then
			most = most(player)
		end
		if most and (amount > most or player:getBankBalance() >= most) then
			return TOO_MUCH
		elseif options.gift and native.deposit(player, amount) then
			return options.gift(player, amount) or "Alright, we have added the amount of %d gold to your {balance}."
		end
		return native.deposit(player, amount) and "Alright, we have added the amount of %d gold to your {balance}. You can {withdraw} your money anytime you want to." or NO_GOLD
	elseif plan.kind == kinds.withdraw then
		if native.withdraw(player, amount) then
			return "Here you are, %d gold. Please let me know if there is something else I can do for you."
		end
		return player:getBankBalance() < amount and NO_BALANCE
			or "Hold on, you cannot carry all these coins. I don't want you to drop them on the floor, perhaps come back when you have more capacity and more space in your backpack!"
	end
	return Bank.transfer(player, plan.to, amount) and "Very well. You have transferred %d gold to %s." or "You cannot transfer money to this account."
end

local function change(player, plan)
	local it, count = plan.change, plan.amount
	-- It takes and gives at once.
	local has_all = player:getItemCount(it.from) >= count * it.takes
	local done = has_all and native.exchange(player, {}, {}, { { it.from, count * it.takes } }, { { it.to, count * it.gives } }, false) ~= nil
	return done and "Here you are." or ("Sorry, you do not have enough %s coins."):format(it.names[1])
end

local function start_change(state, name, question)
	state.plan = { change = changes[name] }
	return COINS, question
end

-- The plan is what the player is about to do, while the NPC waits.
local function answer(player, state, message, options)
	local topic = state.topic
	if MsgContains(message, "balance") then
		return 0, balance(player)
	end
	for _, word in ipairs(in_order) do
		if MsgContains(message, word) then
			local kind = kinds[word]
			if kind == kinds.transfer and options.transfers == false then
				return 0, NOT_HERE
			end
			local plan = { kind = kind, amount = amount_in(message) }
			if kind == kinds.deposit and MsgContains(message, "all") then
				plan.amount = player:getMoney()
			end
			state.plan = plan
			local name = kind == kinds.transfer and plan.amount and message:match("%s[Tt][Oo]%s+(.-)%s*$")
			if name then
				return send_to(player, plan, name)
			end
			return go_on(player, plan)
		end
	end
	if options.changes == false then
		message = message:gsub("[Cc]hange", "")
	end
	if MsgContains(message, "change gold") then
		return start_change(state, "platinum", "How many platinum coins would you like to get?")
	elseif MsgContains(message, "change platinum") then
		return WHICH_COIN, "Would you like to change your platinum coins into {gold} or {crystal}?"
	elseif MsgContains(message, "change crystal") then
		return start_change(state, "from crystal", "How many crystal coins would you like to change into platinum?")
	elseif topic == WHICH_COIN then
		if MsgContains(message, "gold") then
			return start_change(state, "gold", "How many platinum coins would you like to change into {gold}?")
		elseif MsgContains(message, "crystal") then
			return start_change(state, "crystal", "How many crystal coins would you like to get?")
		end
		return 0, "Well, can I help you with something else?"
	end

	local plan = state.plan
	if not plan then
		return nil
	elseif topic == AMOUNT then
		plan.amount = plan.kind == kinds.deposit and MsgContains(message, "all") and player:getMoney() or amount_in(message) or 0
		return go_on(player, plan)
	elseif topic == WHO then
		return send_to(player, plan, message)
	elseif topic == COINS then
		plan.amount = amount_in(message)
		local it = plan.change
		if not plan.amount then
			return 0, ("Sorry, you do not have enough %s coins."):format(it.names[1])
		end
		return CONFIRM, ("So you would like me to change %d of your %s coins into %d %s coins?"):format(
			plan.amount * it.takes, it.names[1], plan.amount * it.gives, it.names[2]
		)
	elseif topic == CONFIRM then
		local agrees = MsgContains(message, "yes")
		local text
		if plan.change then
			text = agrees and change(player, plan) or "Well, can I help you with something else?"
		else
			text = agrees and carry_out(player, plan, options):format(plan.amount, plan.to) or plan.kind.no
		end
		state.plan = nil
		return 0, text
	end
end

local OF_THE_ACCOUNT = "You can check the {balance} of your bank account, {deposit} money or {withdraw} it. You can also {transfer} money to other characters, provided that they have a vocation."
local WHAT_WE_DO = "We can {change} money for you. You can also access your {bank account}."

-- The first that is in what was said.
local told = {
	{ "bank account", {
		"Every Tibian has one. The big advantage is that you can access your money in every branch of the Tibian Bank! ...",
		"Would you like to know more about the {basic} functions of your bank account, the {advanced} functions, or are you already bored, perhaps?",
	} },
	{ "job", "I work in this bank. I can {change money} for you and help you with your bank account." },
	{ "change", "There are three different coin types in Tibia: 100 gold coins equal 1 platinum coin, 100 platinum coins equal 1 crystal coin. So if you'd like to change 100 gold into 1 platinum, simply say '{change gold}' and then '1 platinum'." },
	{ "advanced", "Your bank account will be used automatically when you want to {rent} a house or place an offer on an item on the {market}. Let me know if you want to know about how either one works." },
	{ "help", OF_THE_ACCOUNT },
	{ "functions", OF_THE_ACCOUNT },
	{ "basic", OF_THE_ACCOUNT },
	{ "money", WHAT_WE_DO },
	{ "bank", WHAT_WE_DO },
}

-- Answers what is about the bank. False when it was about something else. The
-- options are those of `bank` in the table of an NPC.
function NpcHandler:bank(npc, player, message, options)
	options = type(options) == "table" and options or {}
	local state = self:state(player)
	local topic, text
	if options.guilds ~= false then
		topic, text = parts.guild_bank.answer(player, state, message)
	end
	if not text then
		topic, text = answer(player, state, message, options)
	end
	for _, row in ipairs(text and {} or told) do
		if MsgContains(message, row[1]) then
			topic, text = 0, row[2]
			break
		end
	end
	if text then
		self:say(text, npc, player)
		state.topic = topic
	end
	return text ~= nil
end
