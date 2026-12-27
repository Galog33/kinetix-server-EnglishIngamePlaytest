-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The answers of NPCs, from our tables to what the library of conversations
-- follows: each answer is a node, found by its words, and those under it are
-- the ones it listens to next.
local kinetix = ...

local answers = {}

local spoken = {
	greet = "MESSAGE_GREET", farewell = "MESSAGE_FAREWELL", walkaway = "MESSAGE_WALKAWAY", trade = "MESSAGE_SENDTRADE",
	buy = "MESSAGE_BUY", decline = "MESSAGE_DECLINE", no_shop = "MESSAGE_NOSHOP",
	walkaway_male = "MESSAGE_WALKAWAY_MALE", walkaway_female = "MESSAGE_WALKAWAY_FEMALE",
}

-- "{potions}, {runes} or {wands}"
local function in_words(names)
	local told = {}
	for index, name in ipairs(names) do
		told[index] = "{" .. name .. "}"
	end
	local final = table.remove(told)
	return #told > 0 and table.concat(told, ", ") .. " or " .. final or final or ""
end

local function sorted_names(list, without)
	local names = {}
	for name in pairs(list) do
		if name ~= without then
			names[#names + 1] = name
		end
	end
	table.sort(names)
	return names
end

-- Those that sell in several lists tell which ones.
function answers.messages(handler, given, shops)
	if shops then
		given = given or {}
		local text = given.trade or "Of course, just browse through my wares. Or do you want to look only at |SHOPS|."
		given.trade = type(text) == "string" and text:gsub("|SHOPS|", in_words(sorted_names(shops))) or text
	end
	for name, text in pairs(given or {}) do
		handler:setMessage(_G[spoken[name]], text)
	end
end

------------------------------------------------------------------------ spells

-- Many teach the same spell for the same price, so all of them share how it is
-- offered. The library tells it who is spoken to.
local lessons = {}
local YES = { "yes" }

local function offer(npc, player, message, words, given, node, keywords)
	return StdModule.say(npc, player, message, words, { npcHandler = keywords.npcHandler, text = given.text }, node)
end

local function teach(npc, player, message, words, given, node, keywords)
	return StdModule.learnSpell(npc, player, message, words, {
		npcHandler = keywords.npcHandler, spellName = given.spell, price = given.price, premium = given.premium,
	}, node)
end

local function lesson(words, told)
	-- With its own answer to "no" it is only for that NPC.
	local key = not told.children and table.concat({ table.concat(words, "\1"), told.teaches, told.cost, tostring(told.premium), told.text }, "\2")
	local node = key and lessons[key]
	if not node then
		local given = { spell = told.teaches, price = told.cost, premium = told.premium, text = told.text }
		node = KeywordNode:new(words, offer, given)
		local yes = KeywordNode:new(YES, teach, given)
		node.isCommon, yes.isCommon = true, true
		node:addChildKeywordNode(yes)
		if key then
			lessons[key] = node
		end
	end
	return node
end

------------------------------------------------------------------------- deeds

-- What each deed runs, and what the library wants to know for it.
local deeds = {
	travel = function(told)
		return StdModule.travel, {
			text = told.text, cost = told.cost, discount = told.discount, premium = told.premium, level = told.level,
			destination = told.travel,
		}
	end,
	blesses = function(told)
		return StdModule.bless, { text = told.text, cost = told.cost, bless = told.blesses }
	end,
	kicks = function(told)
		return StdModule.kick, { text = told.text, destination = told.kicks }
	end,
	run = function(told)
		local given = { text = told.text, cost = told.cost, discount = told.discount, reset = told.reset }
		for name, value in pairs(told.with or {}) do
			given[name] = value
		end
		return told.run, given
	end,
}

local function plain(told)
	return StdModule.say, {
		text = told.text, cost = told.cost, discount = told.discount, reset = told.reset, ungreet = told.goodbye,
		onlyUnfocus = told.before_hello, onlyFocus = not told.before_hello,
	}
end

-- Takes a condition away from who has it.
local function cure(told)
	local kind, health = kinetix.checks.conditions[told.cures], told.heals_to
	return function(player)
		return player:getCondition(kind) ~= nil
	end, function(player)
		if health and player:getHealth() < health then
			player:addHealth(health - player:getHealth())
		end
		player:removeCondition(kind)
		if told.effect then
			player:getPosition():sendMagicEffect(told.effect)
		end
	end
end

local add

local function put(handler, parent, words, told, children)
	if told.teaches then
		local node = lesson(words, told)
		parent:addChildKeywordNode(node)
		return node
	end
	local when, action = told.when, told.action
	if told.greets or told.parts then
		local keywords = handler.keywordHandler
		local teach_word = told.greets and keywords.addGreetKeyword or keywords.addFarewellKeyword
		local node = teach_word(keywords, words, { npcHandler = handler, text = told.text }, when, action)
		node.children = children
		return node
	end
	if told.cures then
		when, action = cure(told)
	end
	local run, given = (deeds[told.deed] or plain)(told)
	given.npcHandler = handler
	local node = parent:addChildKeyword(words, run, given, when, action)
	node.children = children
	return node
end

function add(handler, parent, rows)
	for _, told in ipairs(rows) do
		local node = put(handler, parent, told.words, told)
		if told.children then
			add(handler, node, told.children)
		end
		for _, words in ipairs(told.also or {}) do
			put(handler, parent, words, told, not told.teaches and rawget(node, "children") or nil)
		end
	end
end

function answers.add(handler, rows)
	if rows then
		add(handler, handler.keywordHandler:getRoot(), rows)
	end
end

------------------------------------------------------------------------- shops

-- Who has several lists shows each one to who asks for it by name.
local function browse(npc, player, message, _, given)
	local handler = given.npcHandler
	if not handler:checkInteraction(npc, player) then
		return false
	end
	message = message:lower()
	local others = sorted_names(handler.shops, message)
	local text = "Of course, just browse through my wares."
	if #others > 0 then
		text = text .. " You can also look at " .. in_words(others) .. "."
	end
	handler:say(text, npc, player)
	npc:openShopWindowTable(player, handler.shops[message])
	return true
end

function answers.shops(handler)
	local shops = handler.shops
	if shops then
		handler.keywordHandler:addKeyword({
			callback = function(_, message)
				return shops[message:lower()] ~= nil
			end,
		}, browse, { npcHandler = handler })
	end
end

-- More answers after those of the table, for the ones that need what the file
-- only has later.
function answers.after_library()
	if not NpcHandler then
		return -- there is no library of conversations
	end
	function NpcHandler:answers(rows)
		local told, reason = kinetix.read_answers(rows)
		if not told then
			error(reason, 2)
		end
		answers.add(self, told)
	end
end

return answers
