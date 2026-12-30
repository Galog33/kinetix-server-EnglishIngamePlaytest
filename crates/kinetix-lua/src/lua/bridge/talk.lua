-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Conversations with NPCs. Each kind has a tree of answers: what the player
-- says leads from one node to those under it. The files of `data/npcs` use the
-- names of this one, and most of them only its tables: see `answers.lua`.
local kinetix, parts = ...
local talk = {}

-- Between hearing and answering, and between the lines of a long answer.
local BEFORE_ANSWER, BETWEEN_LINES = 1000, 300

------------------------------------------------------------------------ words

-- Whether a whole word, or several, is in what was said.
function MsgContains(message, words)
	local pattern = words:lower():gsub("(%W)", "%%%1")
	return (" " .. message:lower() .. " "):find("%W" .. pattern .. "%W") ~= nil
end

function getFormattedWorldTime()
	local minutes = getWorldTime()
	return ("%d:%02d"):format(math.floor(minutes / 60), minutes % 60)
end

-- What stands for something in the lines of NPCs.
local tags = {
	PLAYERNAME = function(player) return player:getName() end,
	TIME = getFormattedWorldTime,
	BLESSCOST = function(player) return parts.blessings.price(player:getLevel()) end,
	MOUNTAINCOST = function(player) return parts.blessings.mountain_price(player:getLevel()) end,
	PVPBLESSCOST = function(player) return parts.blessings.twist_price(player:getLevel()) end,
}

local function fill(text, player)
	return (text:gsub("|(%u+)|", function(tag)
		return tags[tag] and tostring(tags[tag](player))
	end))
end

------------------------------------------------------------------------ nodes

KeywordNode = { children = {} } -- shared by all that have none
KeywordNode.__index = KeywordNode

function KeywordNode:new(keywords, callback, parameters, condition, action)
	return setmetatable({
		keywords = keywords, callback = callback, parameters = parameters, condition = condition, action = action,
	}, self)
end

-- Whether what was said has the words of this node, in their order. Those
-- that start with "%" are patterns of numbers, which the condition gets.
local function matches(node, player, message)
	local keywords, found = node.keywords, {}
	if keywords.callback then
		local fits
		fits, found = keywords.callback(keywords, message)
		if not fits then
			return false
		end
	else
		local after = 0
		for _, keyword in ipairs(keywords) do
			local first, last = message:find(keyword)
			if not first or first < after then
				return false
			end
			if keyword:sub(1, 1) == "%" then
				found[#found + 1] = tonumber(message:sub(first, last))
			end
			after = first
		end
	end
	return not node.condition or node.condition(player, found, message) and true or false
end

function KeywordNode:getParent()
	return self.parent
end

function KeywordNode:getParameters()
	return self.parameters
end

function KeywordNode:addChildKeywordNode(child)
	if not rawget(self, "children") then
		self.children = {}
	end
	self.children[#self.children + 1] = child
	-- What many NPCs know has no parent: several may be talking at once.
	if not child.isCommon then
		child.parent = self
	end
	return child
end

function KeywordNode:addChildKeyword(...)
	return self:addChildKeywordNode(KeywordNode:new(...))
end

-- Other words for the last answer added.
function KeywordNode:addAliasKeyword(keywords)
	local last = self.children[#self.children]
	if not last then
		error("there is no answer before this one", 2)
	end
	local alias = KeywordNode:new(keywords, last.callback, last.parameters, last.condition, last.action)
	for _, child in ipairs(last.children) do
		alias:addChildKeywordNode(child)
	end
	return self:addChildKeywordNode(alias)
end

------------------------------------------------------------- the tree of a kind

-- Most NPCs are not talking, so what is empty is shared by all of them.
local NOTHING = {}

-- What is going on with a player: { node, topic, line, lines, plan }.
local function state_of(handler, number)
	local talks = rawget(handler, "talks")
	if not talks then
		talks = {}
		handler.talks = talks
	end
	talks[number] = talks[number] or {}
	return talks[number]
end

KeywordHandler = {}
KeywordHandler.__index = KeywordHandler

function KeywordHandler:getRoot()
	return self.root
end

-- The last node that answered to a player.
function KeywordHandler:getLastNode(player)
	local state = self.npcHandler.talks[player:getId()]
	return state and state.node or self.root
end

function KeywordHandler:addKeyword(...)
	return self.root:addChildKeyword(...)
end

function KeywordHandler:addAliasKeyword(keywords)
	return self.root:addAliasKeyword(keywords)
end

-- Goes back in the conversation.
function KeywordHandler:moveUp(player, steps)
	local state = self.npcHandler.talks[player:getId()]
	for _ = 1, state and state.node and steps or 0 do
		state.node = state.node.parent or self.root
	end
end

-- Tries those under a node. The one that answers is where the talk is now.
local function answer_from(handler, node, npc, player, message)
	local number = player:getId()
	for _, child in ipairs(node.children) do
		if matches(child, player, message) then
			local state = state_of(handler, number)
			local before = state.node
			state.node = child
			if not child.isCommon then
				child.parent = node
			end
			local run = child.callback
			if not run or run(npc, player, message, child.keywords, child.parameters, child, handler.keywordHandler) then
				if child.action then
					child.action(player, handler, message)
				end
				return true
			end
			state.node = before
		end
	end
	return false
end

-- First what may come next, then what else could have been said before, then
-- what is always known.
local function answer(handler, npc, player, message)
	local words = handler.keywordHandler
	local node, root = words:getLastNode(player), words.root
	message = message:lower()
	if answer_from(handler, node, npc, player, message) then
		return true
	end
	local parent = node.parent
	if parent and answer_from(handler, parent, npc, player, message) then
		return true
	end
	return node ~= root and parent ~= root and answer_from(handler, root, npc, player, message)
end

--------------------------------------------------------------------- the NPC

for number, name in ipairs({
	"MESSAGE_GREET", "MESSAGE_FAREWELL", "MESSAGE_WALKAWAY", "MESSAGE_DECLINE", "MESSAGE_SENDTRADE", "MESSAGE_WALKAWAY_MALE",
	"MESSAGE_WALKAWAY_FEMALE",
}) do
	_G[name] = number
end
for number, name in ipairs({
	"CALLBACK_GREET", "CALLBACK_FAREWELL", "CALLBACK_MESSAGE_DEFAULT", "CALLBACK_SET_INTERACTION", "CALLBACK_REMOVE_INTERACTION",
	"CALLBACK_ON_TRADE_REQUEST",
}) do
	_G[name] = number
end

local usual = {
	[MESSAGE_GREET] = "Greetings, |PLAYERNAME|.",
	[MESSAGE_FAREWELL] = "Good bye, |PLAYERNAME|.",
	[MESSAGE_WALKAWAY] = "Good bye.",
	[MESSAGE_DECLINE] = "Then not.",
	[MESSAGE_SENDTRADE] = "Of course, just browse through my wares.",
}

NpcHandler = { talks = NOTHING, callbacks = NOTHING, messages = usual }
NpcHandler.__index = NpcHandler

-- Makes a kind of NPC talk: it listens, says hello and goodbye, trades and
-- notices who goes away. Gives where its words and its answers are set.
-- With `greets = false` it has its own words to begin and no trade, and with
-- `trades = false` it does not answer to "trade".
function NpcType:converse(options)
	for name, value in pairs(options or {}) do
		if (name ~= "greets" and name ~= "trades") or type(value) ~= "boolean" then
			error(("converse has no option '%s' like that"):format(tostring(name)), 2)
		end
	end
	local handler = setmetatable({ options = options }, NpcHandler)
	handler.keywordHandler = setmetatable({ root = KeywordNode:new(), npcHandler = handler }, KeywordHandler)
	self.handler = handler
	return handler, handler.keywordHandler
end

function NpcHandler:setMessage(message, text)
	if message == nil then
		error("there is no message with this name", 2)
	end
	if not rawget(self, "messages") then
		self.messages = setmetatable({}, { __index = usual })
	end
	self.messages[message] = text
end

function NpcHandler:setCallback(callback, run)
	if callback == nil then
		error("there is no callback with this name", 2)
	end
	if not rawget(self, "callbacks") then
		self.callbacks = {}
	end
	self.callbacks[callback] = run
end

-- What the file wants to do about it. Without anything, it goes on as usual.
local function ask(handler, callback, ...)
	local run = handler.callbacks[callback]
	return run == nil or run(...)
end

-- What is known about its conversation with a player, until it ends.
function NpcHandler:state(player)
	return state_of(self, player:getId())
end

function NpcHandler:getTopic(number)
	local state = self.talks[number]
	return state and state.topic
end

function NpcHandler:setTopic(number, topic)
	state_of(self, number).topic = topic
end

function NpcHandler:checkInteraction(npc, player)
	return npc:isInteractingWithPlayer(player)
end

function NpcHandler:setInteraction(npc, player)
	if self:checkInteraction(npc, player) then
		return false
	end
	self:setTopic(player:getId(), 0)
	ask(self, CALLBACK_SET_INTERACTION, npc, player)
	npc:setPlayerInteraction(player, 0)
	return true
end

function NpcHandler:removeInteraction(npc, player)
	if rawget(self, "talks") then
		self.talks[player:getId()] = nil
	end
	ask(self, CALLBACK_REMOVE_INTERACTION, npc, player)
	if npc:isMerchant() then
		npc:closeShopWindow(player)
	end
	npc:removePlayerInteraction(player)
end

-- Forgets where the conversation was.
function NpcHandler:resetNpc(_, player)
	local state = self.talks[player:getId()]
	if state then
		state.node = nil
	end
end

----------------------------------------------------------------------- saying

local function utter(npc, player, text, kind)
	npc, player = Npc(npc), Player(player)
	-- Either may be gone by now.
	if npc and player then
		npc:say(fill(text, player), kind or TALKTYPE_PRIVATE_NP, false, player)
	end
end

local function hush(lines)
	for _, timer in ipairs(lines or NOTHING) do
		kinetix.cancel(timer)
	end
end

local function utter_line(handler, npc, player, text, kind)
	local state = handler.talks[player]
	if state then
		state.line = nil
		if not next(state) then
			handler.talks[player] = nil
		end
	end
	utter(npc, player, text, kind)
end

-- Answers a player, a moment later. A list is told line by line, until
-- something else is said.
function NpcHandler:say(text, npc, player, delay, kind)
	if not player then
		return
	end
	local who = player:getId()
	local state = state_of(self, who)
	hush(state.lines)
	state.lines = nil
	if type(text) == "table" then
		local between = delay and delay > 1 and delay or BETWEEN_LINES
		state.lines = {}
		for index, line in ipairs(text) do
			state.lines[index] = kinetix.after(BEFORE_ANSWER + (index - 1) * between, utter, npc:getId(), who, line)
		end
		return
	end
	if state.line then
		kinetix.cancel(state.line)
	end
	state.line = kinetix.after(BEFORE_ANSWER, utter_line, self, npc:getId(), who, tostring(text), kind)
end

function NpcHandler:unGreet(npc, player)
	if self:checkInteraction(npc, player) and ask(self, CALLBACK_FAREWELL, player) then
		self:removeInteraction(npc, player)
		self:say(self.messages[MESSAGE_FAREWELL], npc, player)
	end
end

-- Someone left without a word.
local function walk_away(handler, npc, player)
	if not handler:checkInteraction(npc, player) then
		return
	end
	local state, messages = handler.talks[player:getId()], handler.messages
	hush(state and state.lines)
	local own = player:getSex() == PLAYERSEX_FEMALE and messages[MESSAGE_WALKAWAY_FEMALE] or messages[MESSAGE_WALKAWAY_MALE]
	local text = own or messages[MESSAGE_WALKAWAY]
	if text ~= "" then
		kinetix.after(BETWEEN_LINES, utter, npc:getId(), player:getId(), text, TALKTYPE_SAY)
	end
	handler:removeInteraction(npc, player)
end

------------------------------------------------------------- what all NPCs know

-- One node of each for all of them.
local function common(words, run)
	local nodes = {}
	for index, word in ipairs(words) do
		local node = KeywordNode:new({
			callback = function(_, message)
				return MsgContains(message, word)
			end,
		}, function(npc, player, message, _, _, _, words_of)
			run(words_of.npcHandler, npc, player, message)
			return true
		end)
		node.isCommon = true
		nodes[index] = node
	end
	return nodes
end

-- Who refuses in CALLBACK_GREET talks to nobody, whatever is said next.
local greetings = common({ "hi", "hello" }, function(handler, npc, player, message)
	if handler:checkInteraction(npc, player) or not npc:isInTalkRange(player:getPosition()) then
		return
	end
	if ask(handler, CALLBACK_GREET, npc, player, message) then
		handler:say(handler.messages[MESSAGE_GREET], npc, player)
		handler:setInteraction(npc, player)
	end
end)

local farewells = common({ "bye", "farewell" }, function(handler, npc, player)
	handler:unGreet(npc, player)
end)

local trades = common({ "trade", "offers" }, function(handler, npc, player, message)
	if handler:checkInteraction(npc, player) and ask(handler, CALLBACK_ON_TRADE_REQUEST, npc, player, message) and npc:isMerchant() then
		npc:openShopWindow(player)
		handler:say(handler.messages[MESSAGE_SENDTRADE], npc, player)
	end
end)

-- Adds those words after the ones of its own, which come first, and before the
-- answer to anything else, which has "" for a word. Done as the kind is
-- registered.
function NpcHandler:complete()
	local options = self.options or NOTHING
	self.options = nil
	local greets = options.greets ~= false
	local root, others = self.keywordHandler.root, {}
	for index = #root.children, 1, -1 do
		local words = root.children[index].keywords
		if words and words[1] == "" then
			table.insert(others, 1, table.remove(root.children, index))
		end
	end
	for _, nodes in ipairs({ greets and greetings or NOTHING, farewells, greets and options.trades ~= false and trades or NOTHING, others }) do
		for _, node in ipairs(nodes) do
			root:addChildKeywordNode(node)
		end
	end
end

local function any_of(words, message)
	for _, word in ipairs(words) do
		if MsgContains(message, word) then
			return true
		end
	end
	return false
end

-- Words of its own to begin or to end a conversation.
function talk.greeting(handler, words, text, condition, action)
	return handler.keywordHandler:addKeyword({ callback = function(_, message) return any_of(words, message) end }, function(npc, player)
		if npc:isInTalkRange(player:getPosition()) and not handler:checkInteraction(npc, player) then
			handler:say(text, npc, player)
			handler:setInteraction(npc, player)
		end
		return true
	end, nil, condition, action)
end

function talk.parting(handler, words, text, condition, action)
	return handler.keywordHandler:addKeyword({ callback = function(_, message) return any_of(words, message) end }, function(npc, player)
		if not handler:checkInteraction(npc, player) then
			return false
		end
		handler:removeInteraction(npc, player)
		handler:say(text, npc, player)
		return true
	end, nil, condition, action)
end

--------------------------------------------------------------------- listening

function NpcHandler:onSay(npc, player, kind, message)
	-- A greeting of the client is one a king understands.
	if self.hail and message:lower() == "hi" then
		message = self.hail
	end
	if not npc:isInTalkRange(player:getPosition()) or self:checkInteraction(npc, player) and kind ~= TALKTYPE_PRIVATE_PN then
		return
	end
	if answer(self, npc, player, message) then
		return
	elseif self.banks and self:checkInteraction(npc, player) and self:bank(npc, player, message, self.banks) then
		return
	else
		local run = self.callbacks[CALLBACK_MESSAGE_DEFAULT]
		if run then
			run(npc, player, kind, message)
		end
	end
end

function NpcHandler:onCloseChannel(npc, player)
	walk_away(self, npc, player)
end

------------------------------------------------------------------------ deeds

-- What answers do. They get the handler among their parameters, because many
-- NPCs share the same answer.
StdModule = {}

local function talking(npc, player, told)
	return told.npcHandler:checkInteraction(npc, player)
end

-- What a trip costs for a player.
local function fare(player, told)
	local cost = configManager.getBoolean(configKeys.TOGGLE_TRAVELS_FREE) and 0 or told.cost or 0
	local names = told.discount
	if cost > 0 and names then
		for _, name in ipairs(type(names) == "table" and names or { names }) do
			cost = cost - parts.npcs.discount(player, name)
		end
	end
	return math.max(0, cost)
end

local function with_fare(text, player, told)
	if type(text) == "table" then
		local lines = {}
		for index, line in ipairs(text) do
			lines[index] = with_fare(line, player, told)
		end
		return lines
	elseif not text:find("|TRAVELCOST|", 1, true) then
		return text
	end
	local cost = fare(player, told)
	return (text:gsub("|TRAVELCOST|", cost > 0 and cost .. " gold" or "free"))
end

function StdModule.say(npc, player, _, _, told)
	local handler, is_talking = told.npcHandler, talking(npc, player, told)
	if is_talking and told.onlyUnfocus == true or not is_talking and told.onlyFocus ~= false then
		return false
	end
	if told.ungreet then
		handler:removeInteraction(npc, player)
	elseif told.reset then
		handler:resetNpc(npc, player)
	elseif told.moveup then
		handler.keywordHandler:moveUp(player, told.moveup)
	end
	local text = told.text
	if type(text) == "function" then
		text = text(player)
	end
	if text then
		handler:say(with_fare(text, player, told), npc, player)
	end
	return true
end

-- Those that end the subject, whatever is answered.
local function deed(run)
	return function(npc, player, message, _, told)
		if not talking(npc, player, told) then
			return false
		end
		local text = run(npc, player, told, message)
		if text == false then
			return false
		end
		told.npcHandler:resetNpc(npc, player)
		told.npcHandler:say(text, npc, player)
		return true
	end
end

local MONK = 9

StdModule.promotePlayer = deed(function(_, player, told)
	local vocation = player:getVocation()
	if vocation:getBaseId() == MONK and not told.monk then
		return false
	end
	local promotion = vocation:getPromotion()
	if told.premium and not player:isPremium() then
		return "You need a premium account in order to get promoted."
	elseif not promotion or player:kv():get("promoted") then
		return "You are already promoted!"
	elseif player:getLevel() < told.level then
		return ("I am sorry, but I can only promote you once you have reached level %d."):format(told.level)
	elseif not player:removeMoneyBank(told.cost) then
		return "You do not have enough money!"
	end
	player:setVocation(promotion)
	player:addMinorCharmEchoes(100)
	player:kv():set("promoted", true)
	player:sendGameEvent(GAME_EVENT_SIMPLE, GAME_EVENT_SIMPLE_PROMOTION_UNLOCKED)
	return told.text or "Congratulations! You are now promoted."
end)

StdModule.learnSpell = deed(function(_, player, told)
	local spell = told.spellName
	if told.premium and not player:isPremium() then
		return ("You need a premium account in order to buy '%s'."):format(spell)
	elseif player:hasLearnedSpell(spell) then
		return "You already know this spell."
	elseif not player:canLearnSpell(spell) then
		return "You cannot learn this spell."
	elseif not player:removeMoneyBank(told.price) then
		return ("You do not have enough money, this spell costs %s gold."):format(told.price)
	end
	player:learnSpell(spell)
	return ("You have learned '%s'."):format(spell)
end)

local SPARK_OF_THE_PHOENIX, AMULET_OF_LOSS = 3, 3057

StdModule.bless = deed(function(_, player, told)
	local blessing, cost = told.bless, told.cost
	if Game.getWorldType() == WORLD_TYPE_PVP_ENFORCED then
		return false
	elseif player:hasBlessing(blessing) then
		return "You already possess this blessing."
	elseif blessing == parts.blessings.TWIST_OF_FATE and not parts.blessings.has_twist() then
		return "This protection has no power in this world."
	elseif blessing == SPARK_OF_THE_PHOENIX and player:getStorageValue(Storage.KawillBlessing) ~= 1 then
		return "You need the blessing of the great geomancer first."
	elseif blessing == parts.blessings.TWIST_OF_FATE and #parts.blessings.missing(player, 2) == 7 and not player:getItemById(AMULET_OF_LOSS, true) then
		return "You don't have any of the other blessings nor an amulet of loss, so it wouldn't make sense to bestow this protection on you now. Remember that it can only protect you from the loss of those!"
	elseif not player:removeMoneyBank(type(cost) == "string" and tonumber(fill(cost, player)) or cost) then
		return "Oh. You do not have enough money."
	end
	if blessing == SPARK_OF_THE_PHOENIX then
		player:setStorageValue(Storage.KawillBlessing, 0)
	end
	player:addBlessing(blessing, 1, parts.blessings.NPC)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return told.text or "You have been blessed by one of the seven gods!"
end)

-- When each one travelled, for a few seconds.
local BETWEEN_TRIPS = 3
local travelled = {}

local function has_just_travelled(number, now)
	for who, at in pairs(travelled) do
		if at + BETWEEN_TRIPS <= now then
			travelled[who] = nil
		end
	end
	return travelled[number] ~= nil
end

function StdModule.travel(npc, player, _, _, told)
	local handler, number, now = told.npcHandler, player:getId(), os.time()
	if not talking(npc, player, told) then
		return false
	end
	local reason
	if told.premium and not player:isPremium() then
		reason = "I'm sorry, but you need a premium account in order to travel onboard our ships."
	elseif told.level and player:getLevel() < told.level then
		reason = "You must reach level " .. told.level .. " before I can let you go there."
	elseif player:isPzLocked() then
		reason = "First get rid of those blood stains! You are not going to ruin my vehicle!"
	elseif has_just_travelled(number, now) then
		reason = "Sorry, but you need to wait three seconds before travel again."
	elseif not player:removeMoneyBank(fare(player, told)) then
		reason = "You don't have enough money."
	end
	if reason then
		handler:resetNpc(npc, player)
		handler:say(reason, npc, player)
		return true
	end
	travelled[number] = now
	local destination = told.destination
	if type(destination) == "function" then
		destination = destination(player)
	end
	handler:removeInteraction(npc, player)
	handler:say(told.text or "Set the sails!", npc, player)
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	player:teleportTo(destination)
	kinetix.tell_trip(player, npc:getName(), destination)
	return true
end

function StdModule.kick(npc, player, _, _, told)
	if not talking(npc, player, told) then
		return false
	end
	local handler, destination = told.npcHandler, told.destination
	if #destination > 0 then
		destination = destination[math.random(#destination)]
	end
	handler:removeInteraction(npc, player)
	handler:say(told.text or "Off with you!", npc, player)
	player:teleportTo(destination, true)
	return true
end

return talk
