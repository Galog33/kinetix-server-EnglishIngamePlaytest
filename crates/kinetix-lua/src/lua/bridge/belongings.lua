-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What items and objects of the map ask of players: what is paid and given,
-- waits, looks, blessings, training and the windows of the game. Added to the
-- own API of kinetix.lua.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old = classes.old
local Player, Item = kinetix.members.creature, kinetix.members.item
local Tile, world = kinetix.members.tile, kinetix.members.world

local function whole(value, name, first, last)
	if type(value) ~= "number" or value % 1 ~= 0 or value < first or value > last then
		error(("%s must be a whole number from %d to %d"):format(name, first, last), 3)
	end
	return value
end

------------------------------------------------------------- items for items

local paying = { item = 1, items = 1, count = 1, carried = 1, gives = 1, overflow = 1, bound = 1 }
local overflows = { feet = true, ["store inbox"] = true }

-- Takes items and gives others as one step: all of it happens or nothing does.
--
--     player:exchange({ item = use.item, gives = { { 3031, 100 } } })
--
-- `item` is one item, with `count` units of it (1 if left out); `items` are
-- several, one unit of each. `carried` are types and amounts it has anywhere
-- with it. What it has no room for falls at its feet, or goes to its inbox of
-- the store with `overflow = "store inbox"`. With `bound = true` all of it goes
-- there, as if bought in the store: nobody else can have it.
--
-- Returns where the gifts are, "carried" or "overflow", or nothing and the
-- reason.
function Player:exchange(given)
	for option in pairs(given) do
		if not paying[option] then
			error(("exchange has no option '%s'"):format(tostring(option)), 2)
		end
	end
	local overflow = given.overflow or "feet"
	if not overflows[overflow] then
		error("overflow is 'feet' or 'store inbox'", 2)
	elseif not given.item and not given.items and #(given.carried or {}) == 0 then
		error("nothing is paid in this exchange", 2)
	end
	local items, counts = {}, {}
	for _, item in ipairs(given.items or {}) do
		items[#items + 1], counts[#counts + 1] = item, 1
	end
	if given.item then
		items[#items + 1], counts[#counts + 1] = given.item, whole(given.count or 1, "count", 1, 100)
	end
	local all_fit, reason = native.exchange(self, items, counts, given.carried or {}, given.gives or {}, given.bound and "bound" or overflow)
	if all_fit == nil then
		return nil, reason
	end
	return all_fit and "carried" or "overflow"
end

-- The first item of a type it has with it, what is in its inbox of the store
-- too.
function Player:find(kind)
	local item = old(self):getItemById(kind, true)
	return item and native.as_class(item, 1) or nil
end

-- Wears a charge off, or several. The item is gone after the last one.
-- Returns how many are left.
function Item:wear_out(charges)
	local kind, left = self:type(), self:count() - whole(charges or 1, "charges", 1, 65535)
	if left > 0 then
		self:become(kind, left)
		return left
	end
	self:remove()
	return 0
end

----------------------------------------------------------------------- waits

-- Waits are kept with the character and go on while it is away.
local function wait_name(name)
	return "exhaustion." .. tostring(name)
end

-- Seconds left until it may do something again.
function Player:wait_left(name)
	return math.max(0, (native.data(self, wait_name(name)) or 0) - os.time())
end

-- `shown`, as { food = 28484 } or { potion = 36724 }, tells the player that the
-- wait is for this item, in the windows of OTClient.
function Player:start_wait(name, seconds, shown)
	native.set_data(self, wait_name(name), os.time() + whole(seconds, "seconds", 1, 366 * 86400))
	if shown then
		local kind, item = next(shown)
		if kind ~= "food" and kind ~= "potion" then
			error("a wait is shown as { food = item } or { potion = item }", 2)
		end
		native.show_wait(self, tostring(name), kind, whole(item, kind, 1, 65535), seconds)
	end
end

----------------------------------------------------------------------- looks

local lists = {}

-- All looks with a name: the same outfit is one for each sex, and the same
-- familiar one for each vocation.
local function looks_named(kind, name)
	lists[kind] = lists[kind] or native.looks(kind)
	local found = {}
	for _, look in ipairs(lists[kind]) do
		if look.name == name then
			found[#found + 1] = look
		end
	end
	if #found == 0 then
		error(("there is nothing named '%s' among the %s"):format(tostring(name), kind), 3)
	end
	return found
end

-- Whether it may wear an outfit, by its name, with some of its addons: 1, 2 or
-- 3 for both.
function Player:has_outfit(name, addons)
	for _, look in ipairs(looks_named("outfits", name)) do
		if native.has_outfit(self, look.look, addons or 0) then
			return true
		end
	end
	return false
end

-- Gives an outfit, or addons for it, to be worn by whatever sex it is.
function Player:give_outfit(name, addons)
	for _, look in ipairs(looks_named("outfits", name)) do
		native.give_outfit(self, look.look, whole(addons or 0, "addons", 0, 3))
	end
end

-- Gives a mount, by its name. False if it already has it.
function Player:give_mount(name)
	return native.give_mount(self, looks_named("mounts", name)[1].number)
end

-- Takes a mount away, and it gets off. False if it did not have it.
function Player:take_mount(name)
	return native.take_mount(self, looks_named("mounts", name)[1].number)
end

function Player:has_familiar(name)
	return native.has_familiar(self, looks_named("familiars", name)[1].look)
end

function Player:take_familiar(name)
	return native.take_familiar(self, looks_named("familiars", name)[1].look)
end

-- The look chosen for its familiar; zero for none.
function Player:familiar_look()
	return native.creature(self, "familiar") or 0
end

-- Gives another look for its familiar, which takes it if it had none.
function Player:give_familiar(name)
	local look = looks_named("familiars", name)[1].look
	if (native.creature(self, "familiar") or 0) == 0 then
		native.choose_familiar(self, look)
	end
	return native.give_familiar(self, look)
end

----------------------------------------------------------------- what it did

-- Gives an achievement, by its name. False if it already has it.
function Player:achieve(name)
	return old(self):addAchievement(name)
end

-- Whether it ever took part in killing a boss.
function Player:has_killed(boss)
	return (old(self):getBosstiaryKills(boss) or 0) > 0
end

-- Points for the wheel, by the name of the scroll. False if it was read.
function Player:read_promotion_scroll(name)
	return native.read_scroll(self, name)
end

-- Its spells: { name, words, level, mlevel, mana, manapercent }.
function Player:spells()
	return old(self):getInstantSpells()
end

------------------------------------------------------------------- blessings

-- By number: 1 Twist of Fate, 2 to 6 the common ones, 7 and 8 those of the
-- mountain.
function Player:has_blessing(blessing)
	return old(self):hasBlessing(whole(blessing, "blessing", 1, 8))
end

function Player:bless(blessing)
	return old(self):addBlessing(whole(blessing, "blessing", 1, 8), 1)
end

--------------------------------------------------------------------- windows

local windows = {
	market = function(player)
		return native.enter_market(player)
	end,
	stash = function(player)
		return (native.open_stash(player, false))
	end,
	forge = function(player)
		native.open_forge(player)
	end,
	-- Offers all skills to train while away.
	training = function(player, at)
		native.offer_training(player, at.x, at.y, at.z)
	end,
	-- The shrine makes the reward free.
	["daily reward"] = function(player, at)
		native.open_rewards(player, at.x, at.y, at.z)
	end,
	calendar = function(player)
		native.open_calendar(player)
	end,
	imbuing = function(player)
		native.open_imbuing(player)
	end,
}

-- Opens a window of the game: "market", "stash", "forge", "training",
-- "calendar", "imbuing" or "daily reward". `at` is where the object that opens it is.
function Player:open(window, at)
	local run = windows[window] or error(("there is no window '%s'"):format(tostring(window)), 2)
	run(self, at)
end

-- Shows a text as if it was written on an item of a type.
function Player:show_text(kind, text)
	native.show_text(self, kind, text)
end

-- Puts what a scroll holds into an item. The scroll is used up. True, or false
-- and the reason.
function Player:imbue(item, scroll)
	local reason = native.use_imbuing_scroll(self, item, scroll)
	return reason == nil, reason
end

-- Whether there was something to take out of an item.
function Player:clear_imbuements(item)
	return native.clear_imbuements(self, item)
end

-------------------------------------------------------------------- training

local FIST_TO_FISHING = { fist = 0, club = 1, sword = 2, axe = 3, distance = 4, shielding = 5, fishing = 6 }

local function skill_of(name)
	return FIST_TO_FISHING[name] or error(("there is no skill '%s'"):format(tostring(name)), 3)
end

-- Counts tries of a skill, or mana for the skill "magic".
function Player:train(skill, amount)
	whole(amount, "amount", 0, 2 ^ 31)
	if skill == "magic" then
		native.study(self, amount)
	else
		native.train(self, skill_of(skill), amount)
	end
end

function Player:is_training()
	return native.is_training(self)
end

-- Says that it trains, until it does something else.
function Player:set_training(trains)
	native.set_training(self, trains == true)
end

-- Counts charges of exercise weapons it used up, for the battle pass.
function Player:note_training(charges)
	native.note_training(self, charges or 1)
end

-- Whether it may leave the game: nobody fights with it.
function Player:may_leave()
	return native.may_leave(self)
end

-- Leaves the game to train a skill, or "magic", while away.
function Player:train_away(skill)
	old(self):setOfflineTrainingSkill(skill == "magic" and SKILL_MAGLEVEL or skill_of(skill))
	native.send_away(self)
end

---------------------------------------------------------------------- others

-- Whether nobody else sees it, as those of the staff may choose.
function Player:is_hidden()
	return native.hidden(self)
end

-- Whether it is a man, for what is different for each sex.
function Player:is_male()
	return native.creature(self, "is_male")
end

-- Makes a monster leave, with no corpse and nobody to blame.
function Player:vanish()
	if native.monster_key(self) then
		old(self):remove()
	end
end

-- The number of the house the tile is of, or nothing.
function Tile:house()
	return native.house_at(self.position.x, self.position.y, self.position.z)
end

function world.missile(from, to, missile)
	if type(missile) ~= "number" then
		missile = kinetix.checks.missiles[missile] or error(("there is no missile '%s'"):format(tostring(missile)), 2)
	end
	native.missile(from.x, from.y, from.z, to.x, to.y, to.z, missile)
end

-- Tells everyone something, except perhaps one of them.
function world.announce(text, except)
	for _, player in ipairs(native.players()) do
		if player ~= except then
			native.tell(player, "administrator", text)
		end
	end
	native.log("info", "announcement: " .. text)
end

-- A choice of the owner of the server, in settings.toml. They are read after
-- the scripts of this server: ask while the game runs.
function kinetix.environment.setting(name)
	local value = parts.config[name]
	if value ~= nil then
		return value
	end
	for _, setting in pairs(parts.settings) do
		if setting[1] == name then
			return setting[2]
		end
	end
	error(("there is no setting '%s'"):format(tostring(name)), 2)
end
