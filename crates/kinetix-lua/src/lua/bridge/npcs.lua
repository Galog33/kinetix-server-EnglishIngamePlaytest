-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- NPCs, with the names of Canary. The engine keeps who talks to whom, moves
-- them and does the trading; scripts say what they answer.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old = classes.old

local kinds = {} -- by name
local npcs = { kinds = kinds }

---------------------------------------------------------------------- kinds

local _, type_meta = classes.make("NpcType", nil, function(name)
	return type(name) == "string" and kinds[name:lower()] or nil
end)
type_meta.has_objects = true

function type_meta.__eq(one, other)
	return rawequal(one, other)
end

function Game.createNpcType(name)
	return setmetatable({ key = name }, type_meta)
end

function NpcType:getName()
	return self.shown or self.key
end

local calls = { onThink = true, onSay = true, onCloseChannel = true, onBuyItem = true, onSellItem = true }
-- The engine does what these are for: it knows where everyone is, and what
-- NPCs say of an item is the same as looking at it.
local unneeded = { onAppear = true, onDisappear = true, onMove = true, onCheckItem = true }

local function assign(self, key, value)
	if calls[key] then
		self.calls = self.calls or {}
		self.calls[key] = { run = value, number = kinetix.keep(value) }
	elseif not unneeded[key] then
		rawset(self, key, value)
	end
end

-- What the "hi" of clients means to them.
local hails = { king = "hail king", queen = "hail queen" }

local function register(self, mask)
	local name = self.key
	self.mask, self.shown = mask, mask.name
	local handler = rawget(self, "handler")
	if handler then
		-- Ours are complete only when their whole file has run.
		if not self.ours then
			handler:complete()
		end
		-- One function of the library answers for all of them, but only if
		-- what this file wrote can run.
		self.talking = kinetix.keep(NpcHandler.onSay, nil, true)
	end
	if not kinds[name:lower()] then
		kinds[name:lower()] = self
	end
	if handler and mask.flags then
		handler.hail = hails[mask.flags.profession]
	end
	return true
end

-- Makes a kind from one of our tables. See `data/npcs/README.md`.
local function npc(name, given)
	if type(name) ~= "string" or not name:match("%S") then
		error("an NPC needs a name", 2)
	end
	local mask, reason, told = kinetix.read_npc(name, given)
	if mask and kinds[name:lower()] then
		reason = "another NPC already has this name"
	end
	if reason then
		error(("NPC '%s': %s"):format(name, reason), 2)
	end
	local kind = Game.createNpcType(name)
	kind.ours = true
	if told.talks == false then
		register(kind, mask)
		return nil, nil, kind
	end
	local options = (told.greets == false or told.trades == false) and { greets = told.greets, trades = told.trades } or nil
	local handler, words = kind:converse(options)
	handler.shops, handler.banks = told.shop and told.shop.parts, told.bank or nil
	parts.answers.messages(handler, told.messages, handler.shops)
	parts.answers.add(handler, told.answers)
	register(kind, mask)
	return handler, words, kind
end

-- Files of NPCs call it by this name, which scripts may use for something else
-- before and after.
function npcs.reading(run)
	-- They may ask for what the scripts of this server share, which takes
	-- players as those scripts know them: see `Player:own`.
	local given = { npc = npc, include = kinetix.environment.include }
	local before = {}
	for name, value in pairs(given) do
		before[name] = rawget(_G, name)
		rawset(_G, name, value)
	end
	run()
	for name in pairs(given) do
		rawset(_G, name, before[name])
	end
end

-- The same player, as the scripts of this server know it.
function Player:own()
	return native.as_class(self, 0)
end

type_meta.__newindex = assign
NpcType.register = register

-- Who pays less to travel, by the name the answers use: what the player has to
-- have done, up to where, and how much less. See `data/npcs/lib/discounts.lua`.
local discounts = {}

function NpcType.discount(name, given)
	if type(given) ~= "table" or type(given.storage) ~= "number" or type(given.value) ~= "number" or type(given.gold) ~= "number" then
		error("a discount needs a 'storage', a 'value' and the 'gold'", 2)
	end
	discounts[name] = given
end

function npcs.discount(player, name)
	local known = discounts[name]
	return known and player:getStorageValue(known.storage) >= known.value and known.gold or 0
end

-- Gives the kinds to the engine, once it is known which scripts can run.
function npcs.finish()
	for name, kind in pairs(kinds) do
		-- Few have something to do every second; the others are left alone.
		local think, handler = kind.calls and kind.calls.onThink, rawget(kind, "handler")
		if kind.ours and handler then
			parts.answers.shops(handler)
			handler:complete()
		end
		if think then
			kind.mask.thinks = kinetix.can_run(think.number)
		else
			kind.mask.thinks = false
		end
		local ok, notes = pcall(native.define_npc, name, kind.mask)
		if ok then
			for _, note in ipairs(notes) do
				native.log(kind.ours and "warn" or "debug", name .. ": " .. note)
			end
		else
			native.log("warn", ("the NPC %s could not be read: %s"):format(name, tostring(notes)))
		end
		-- The engine has all of it now.
		kind.mask = nil
	end
end

local function kind_of(npc)
	local name = native.npc_key(npc)
	return name and kinds[name]
end

-- Runs what a kind answers to something. False when nothing does.
local function call(npc, what, ...)
	local kind = kind_of(npc)
	local known = kind and kind.calls and kind.calls[what]
	if known then
		if not kinetix.can_run(known.number) then
			return false
		end
		known.run(old(npc), ...)
		return true
	end
	-- Those made with `NpcType:converse` leave it to the library.
	local handler = kind and rawget(kind, "handler")
	local answer = handler and handler[what]
	if not answer or not kinetix.can_run(kind.talking) then
		return false
	end
	answer(handler, old(npc), ...)
	return true
end

function npcs.think(who, interval)
	return call(who, "onThink", interval)
end

function kinetix.hooks.heard(npc, by, text, privately)
	if native.monster_key(npc) then
		return parts.monsters.hear(npc, by, text)
	end
	parts.money.with_names(by, function()
		call(npc, "onSay", old(by), privately and TALKTYPE_PRIVATE_PN or TALKTYPE_SAY, text)
	end)
end

function kinetix.hooks.parted(npc, by)
	local player = old(by)
	if player then
		call(npc, "onCloseChannel", player)
	end
end

local function plural(count, name)
	return count == 1 and name or name .. "s"
end

-- Takes the money, gives the goods and tells the player.
local function deliver(npc, player, kind, amount, count, ignores_weight, in_bags)
	local got, bags, price, bags_price, reason =
		native.deliver(player, kind, amount, count, ignores_weight, in_bags)
	if not got then
		player:sendCancelMessage(reason)
		return false
	end
	local name, currency = native.type(kind, "name"), npc:getCurrency()
	local text
	if currency == ITEM_GOLD_COIN then
		local total = price + bags_price
		text = bags > 0 and (" and %d %s"):format(bags, plural(bags, "shopping bag")) or ""
		text = ("Bought %dx %s%s for %d %s."):format(got, name, text, total, plural(total, "gold coin"))
	else
		text = ("Bought %dx %s for %d %s"):format(got, name, price, plural(price, native.type(currency, "name")))
		if bags > 0 then
			text = text .. (" and %dx %s for %d %s"):format(bags, plural(bags, "shopping bag"), bags_price, plural(bags_price, "gold coin"))
		end
		text = text .. "."
	end
	player:sendTextMessage(MESSAGE_TRADE, text)
	return true
end

function kinetix.hooks.buying(npc, who, kind, amount, count, ignores_weight, in_bags, price)
	local player = old(who)
	if player and not call(npc, "onBuyItem", player, kind, amount, count, ignores_weight, in_bags, price) then
		deliver(old(npc), player, kind, amount, count, ignores_weight, in_bags)
	end
end

function kinetix.hooks.sold(npc, who, kind, amount, count, keeps_worn, price)
	local player, name = old(who), native.type(kind, "name")
	if player and not call(npc, "onSellItem", player, kind, amount, count, keeps_worn, name, price) then
		if kind == ITEM_GOLD_POUCH then
			local text = ("Sold %i %s from your %s for %i gold."):format(count, count == 1 and "item" or "items", name, price)
			player:sendTextMessage(MESSAGE_TRADE, text)
			return
		end
		player:sendTextMessage(MESSAGE_TRADE, ("Sold %ix %s for %i gold."):format(count, name, price))
	end
end

----------------------------------------------------------------------- npcs

function npcs.named(name)
	name = name:lower()
	for _, npc in ipairs(native.npcs()) do
		if native.npc_key(npc) == name then
			return old(npc)
		end
	end
end

function Npc:turn(direction)
	return native.turn(self, direction)
end

function Npc:isNpc()
	return true
end

function Npc:getCurrency()
	return native.npc_kind(native.npc_key(self), "currency")
end

function Npc:getSpeechBubble()
	return native.npc_kind(native.npc_key(self), "bubble")
end

function Npc:isMerchant()
	return (native.npc_kind(native.npc_key(self), "goods") or 0) > 0
end

function Npc:setMasterPos(position)
	native.set_home(self, classes.xyz(position))
	return true
end

-- Private words need who they are for; the others are for all around.
function Npc:say(text, kind, _, target)
	kind = kind or TALKTYPE_PRIVATE_NP
	if kind == TALKTYPE_PRIVATE_NP then
		local player = Player(target)
		if not player then
			return false
		end
		native.npc_answer(self, player, tostring(text))
	elseif kind == TALKTYPE_SAY or kind == TALKTYPE_YELL then
		native.npc_say(self, tostring(text), kind == TALKTYPE_YELL)
	else
		return native.say(self, tostring(text), nil, target)
	end
	return true
end

function Npc:turnToCreature(creature)
	native.face(self, creature)
	return true
end

function Npc:setPlayerInteraction(player, topic)
	return native.begin_talk(self, player, topic or 0)
end

function Npc:removePlayerInteraction(player)
	native.end_talk(self, player)
	return true
end

function Npc:isInteractingWithPlayer(player)
	return native.topic(self, player) ~= nil
end

function Npc:isPlayerInteractingOnTopic(player, topic)
	return native.topic(self, player) == (topic or 0)
end

function Npc:isInTalkRange(position, range)
	local here = self:getPosition()
	return here ~= nil and here.z == position.z
		and math.max(math.abs(here.x - position.x), math.abs(here.y - position.y)) <= (range or 4)
end

function Npc:getDistanceTo(creature)
	local here, there = self:getPosition(), Creature(creature)
	there = there and there:getPosition()
	if not here or not there or here.z ~= there.z then
		return -1
	end
	return math.max(math.abs(here.x - there.x), math.abs(here.y - there.y))
end

function Npc:openShopWindow(player)
	return (native.open_shop(self, player))
end

function Npc:openShopWindowTable(player, items)
	local opened, notes = native.open_shop(self, player, items)
	for _, note in ipairs(notes) do
		native.log("debug", self:getName() .. ": " .. note)
	end
	return opened
end

function Npc:closeShopWindow(player)
	native.close_shop(player)
	return true
end

function Npc:sellItem(player, kind, count, amount, _, ignores_weight, in_bags)
	return deliver(self, player, kind, amount or 1, count, ignores_weight == true, in_bags == true)
end

function Npc:move(direction)
	return native.step(self, direction)
end

function Npc:place(position)
	return self:teleportTo(position, true) and self or nil
end

function Player:addMapMark(position, icon, text)
	local x, y, z = classes.xyz(position)
	native.mark_map(self, x, y, z, icon, tostring(text or ""))
	return true
end

function Game.createNpc(name, position)
	local x, y, z = classes.xyz(position)
	return old(native.create_npc(tostring(name), x, y, z))
end

function Game.getNpcCount()
	return #native.npcs()
end

return npcs
