-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What commands of the staff and of players ask of the game. Added to the own
-- API of kinetix.lua.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old = classes.old
local Creature, Item = kinetix.members.creature, kinetix.members.item
local Tile, world = kinetix.members.tile, kinetix.members.world

local function own(creature)
	return creature and native.as_class(creature, 0)
end

local function whole(value, name, first, last)
	if type(value) ~= "number" or value % 1 ~= 0 or value < first or value > last then
		error(("%s must be a whole number from %d to %d"):format(name, first, last), 3)
	end
	return value
end

-- Monsters share names: the nearest one on the same floor, or any other.
function kinetix.hooks.creature_named(player, name)
	local at, nearest, best = player:position(), nil, math.huge
	for _, creature in ipairs(native.creatures_named(name)) do
		local far = at:distance(creature:position()) or 2 ^ 20
		if far < best then
			nearest, best = creature, far
		end
	end
	return nearest
end

-- What a player of some rank may say: { usage, about, access }, by the name.
function world.commands(rank)
	local list = {}
	for _, it in ipairs(kinetix.commands) do
		if it.access <= rank and it.about and kinetix.can_run(it.number) then
			list[#list + 1] = { usage = it.usage, about = it.about, access = it.access }
		end
	end
	for _, it in ipairs(Game.getTalkActions()) do
		if it:getGroupType() ~= 0 and it:getGroupType() <= rank then
			list[#list + 1] = { usage = it:getName(), about = it:getDescription(), access = it:getGroupType() }
		end
	end
	table.sort(list, function(one, other)
		return one.usage < other.usage
	end)
	return list
end

-------------------------------------------------------------- who breaks rules

-- Keeps the account of a character out, and sends away who plays it:
-- { name = "Ana", days = 7, reason = "...", address = true }. No days are for
-- good. With `address`, nobody comes in from where it plays. The one who
-- decides is told how it ended.
function Creature:ban(given)
	return native.ban(self, given.name, whole(given.days or 0, "days", 0, 65535), given.reason, given.address == true)
end

-- Lets the account of a character in again.
function Creature:pardon(name)
	return native.pardon(self, name)
end

-- The most its magic level grows to by training, or nothing for no limit. To be
-- told again at each login.
function Creature:limit_magic(level)
	native.limit_magic(self, level and whole(level, "level", 0, 65535))
end

-- Out of the game; a monster or an NPC leaves with no corpse.
function Creature:send_away()
	return old(self):remove()
end

-- Where a player is connected from, as a text.
function Creature:address()
	return native.address(self)
end

-- Seconds since a player last did something.
function Creature:idle_time()
	return math.floor((native.idle_time(self) or 0) / 1000)
end

-- Nobody but the staff sees who is hidden.
function Creature:set_hidden(hidden)
	return native.hide(self, hidden == true)
end

-- Someone of the staff sees what a player of a lower rank sees, until it stops
-- or that player leaves. Its body stays where it is and nobody can harm it.
function Creature:watch(whom)
	return native.watch(self, whom)
end

-- False if it was not watching anyone.
function Creature:stop_watching()
	return native.stop_watching(self)
end

------------------------------------------------------------------------ looks

-- Everything about how it looks: { lookType, lookHead, lookBody, lookLegs,
-- lookFeet, lookAddons, lookMount }.
function Creature:outfit()
	return native.outfit(self)
end

-- Whether the client can show a creature with this look.
function world.is_look(look)
	return native.is_look(look)
end

local function looks_of(kind, wanted)
	local found = {}
	for _, look in ipairs(native.looks(kind)) do
		if not wanted or look.name:lower() == wanted:lower() or tostring(look.number or look.look) == wanted then
			found[#found + 1] = look
		end
	end
	return found
end

-- Whether there is one of this name among the "outfits" or the "mounts".
function world.has_look(kind, name)
	return #looks_of(kind, name) > 0
end

-- Gives a mount by its name or number, or all of them without one. How many
-- are new, or nothing if there is no such mount.
function Creature:receive_mounts(wanted)
	local list, new = looks_of("mounts", wanted), 0
	for _, mount in ipairs(list) do
		if native.give_mount(self, mount.number) then
			new = new + 1
		end
	end
	return #list > 0 and new or nil
end

-- The same for outfits, with some of the addons: 0 for none, 3 for both.
function Creature:receive_outfits(wanted, addons)
	local list = looks_of("outfits", wanted)
	for _, outfit in ipairs(list) do
		native.give_outfit(self, outfit.look, whole(addons, "addons", 0, 3))
	end
	return #list > 0 and #list or nil
end

------------------------------------------------------------------------- gold

function Creature:money()
	return native.purse(self) or 0
end

function Creature:balance()
	return native.bank(self) or 0
end

local GOLD = 2 ^ 53

-- From the purse to the bank. False without enough of it.
function Creature:deposit(amount)
	return (native.deposit(self, whole(amount, "amount", 1, GOLD)))
end

function Creature:withdraw(amount)
	return (native.withdraw(self, whole(amount, "amount", 1, GOLD)))
end

-- From one bank to another, also of who is away: `to` comes from a command
-- that takes a "character".
function Creature:send_money(to, amount)
	return (native.send_money(self, to.character, to.vocation, whole(amount, "amount", 1, GOLD)))
end

-- Puts gold that did not exist in the bank of a character.
function world.pay_character(to, amount)
	return native.pay_character(to.character, whole(amount, "amount", 1, 2 ^ 32 - 1))
end

-- Buys an item with gold it carries or has in the bank: all of it happens or
-- nothing does. False without enough gold; a reason too if it has no room.
function Creature:buy(kind, count, price)
	whole(price, "price", 0, GOLD)
	if self:money() + self:balance() < price then
		return false
	end
	local given, reason = native.give(self, { { kind, count } })
	if not given then
		return false, reason
	elseif not native.pay(self, price, true) then
		for _, item in ipairs(given) do
			native.remove(item)
		end
		return false
	end
	return true
end

-- Puts items in the reward chest. Returns how many there was place for.
function Creature:give_reward(kind, count)
	return native.give_reward(self, kind, whole(count, "count", 1, 2000))
end

-- Puts an item in its inbox of the store, where it has to stay. `units` are
-- the ones of a pile, or charges. False without room for it.
function Creature:receive_in_store_inbox(kind, units, description)
	local inbox = old(self):getStoreInbox()
	local item = inbox and inbox:addItem(kind, units or 1)
	if not item then
		return false
	end
	item:setActionId(IMMOVABLE_ACTION_ID)
	item:setAttribute(ITEM_ATTRIBUTE_STORE, systemTime())
	if description then
		item:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, description)
	end
	return true
end

-- Puts items in its inbox of the store that may be taken out of there and
-- traded. Furniture that nobody can carry comes in a decoration kit. False
-- without room, and then it gets none.
function Creature:receive_in_inbox(kind, units)
	local inbox = old(self):getStoreInbox()
	local is_kit = not native.type(kind, "takeable") and native.type(kind, "packs")
	local item = inbox and inbox:addItem(is_kit and ITEM_DECORATION_KIT or kind, whole(units or 1, "units", 1, 100))
	if not item then
		return false
	elseif is_kit then
		item:setCustomAttribute("unWrapId", kind)
		item:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, ("Unwrap it in your own house to create a <%s>."):format(native.type(kind, "name")))
	end
	return true
end

-- Turns an item into a decoration kit with a type inside, which the owner of a
-- house unwraps there.
function Item:pack(kind)
	local name = native.type(whole(kind, "kind", 1, 65535), "name") or error("there is no such type", 2)
	local item = old(self)
	if not self:become(ITEM_DECORATION_KIT) then
		return false
	end
	item:setCustomAttribute("unWrapId", kind)
	return item:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, ("Unwrap it in your own house to create a <%s>."):format(name))
end

-- Buys the blessings it does not have. Gives how many and the price of all, or
-- nothing and why not.
function Creature:buy_blessings()
	return parts.blessings.buy(old(self))
end

------------------------------------------------------------- what it is and has

local SKILLS = { fist = 0, club = 1, sword = 2, axe = 3, distance = 4, shielding = 5, fishing = 6 }

-- Gains whole levels of "level", "magic" or a skill.
function Creature:raise(what, levels)
	whole(levels, "levels", 1, 1000)
	local player = old(self)
	if what == "level" then
		local wanted = Game.getExperienceForLevel(self:level() + levels)
		return player:addExperience(wanted - self:experience(), false)
	elseif what == "magic" then
		for _ = 1, levels do
			player:addManaSpent(player:getVocation():getRequiredManaSpent(player:getBaseMagicLevel() + 1) - player:getManaSpent())
		end
		return true
	end
	local skill = SKILLS[what] or error(("there is no skill '%s'"):format(tostring(what)), 2)
	for _ = 1, levels do
		local needed = player:getVocation():getRequiredSkillTries(skill, player:getSkillLevel(skill) + 1)
		player:addSkillTries(skill, needed - player:getSkillTries(skill))
	end
	return true
end

-- False without such a title or badge, for a title that has to be deserved and
-- for a badge it already has.
function Creature:give_title(number)
	return native.give_title(self, whole(number, "title", 1, 255))
end

-- Takes back a title that a script gave.
function Creature:take_title(number)
	return native.take_title(self, whole(number, "title", 1, 255))
end

function Creature:show_title(number)
	return native.show_title(self, whole(number, "title", 0, 255))
end

function Creature:give_badge(number)
	return native.give_badge(self, whole(number, "badge", 1, 2 ^ 31))
end

-- The right name of an achievement, by its number or its name.
function world.achievement(wanted)
	for _, it in ipairs(Game.getAchievements()) do
		if it.id == tonumber(wanted) or it.name:lower() == wanted:lower() then
			return it.name
		end
	end
end

function Creature:lose_achievement(name)
	return old(self):removeAchievement(name)
end

-- Names of the ones it has.
function Creature:achievements()
	local names = {}
	for _, it in ipairs(Game.getAchievements()) do
		if old(self):hasAchievement(it.id) then
			names[#names + 1] = it.name
		end
	end
	return names
end

-- Opens the difficulties of a boss as if the player had beaten one of them.
-- The highest it may choose now, or nothing if the boss has none.
function Creature:open_difficulty(boss, beaten)
	return kinetix.hooks.open_difficulty(self, tostring(boss), whole(beaten, "level", 0, 65000))
end

-- The highest difficulty it beat a boss on; zero for none.
function Creature:difficulty_beaten(boss)
	return kinetix.difficulty.beaten(self, boss)
end

-- Something more for all monsters to leave, or for the one in `monster`:
-- { item = "platinum coin", chance = 1.5, count = { 1, 10 } }, with the chance
-- in percent. It has to be asked as the server starts.
function world.add_loot(given)
	if type(given) ~= "table" or not given.item or type(given.chance) ~= "number" then
		error("world.add_loot needs an 'item' and a 'chance'", 2)
	end
	local count = given.count or { 1, 1 }
	local row = {
		name = type(given.item) == "string" and given.item or nil,
		id = type(given.item) == "number" and given.item or nil,
		chance = given.chance * 1000, minCount = count[1], maxCount = count[2],
	}
	local kind = given.monster and MonsterType(given.monster)
	if given.monster and not kind then
		error(("there is no monster '%s'"):format(tostring(given.monster)), 2)
	end
	for _, it in pairs(kind and { kind } or Game.getMonsterTypes()) do
		it:createLoot({ row })
	end
end

-- Every spell may be cast again.
function Creature:end_spell_waits()
	return old(self):clearSpellCooldowns()
end

-- Seconds left until it may fight a boss again, as its window tells.
function Creature:boss_wait_left(boss)
	return math.max(0, old(self):getBossCooldown(boss) - os.time())
end

function Creature:start_boss_wait(boss, seconds)
	old(self):setBossCooldown(boss, os.time() + whole(seconds, "seconds", 1, 366 * 86400))
end

-- It may fight a boss again. False if there is no such boss.
function Creature:end_boss_wait(boss)
	local kind = MonsterType(boss)
	return kind ~= nil and old(self):setBossCooldown(boss, 0) ~= false
end

-- For the weapon it holds, or a kind of weapon. False if that is no weapon or
-- has nothing more to learn.
function Creature:study_weapon(experience, kind)
	if kind and not ItemType(kind):isWeapon() then
		return false
	end
	return old(self):addWeaponExperience(whole(experience, "experience", 1, 2 ^ 31), kind or 0)
end

-- A number that quests of Canary keep about it.
function Creature:set_storage(number, value)
	return old(self):setStorageValue(whole(number, "number", 0, 2 ^ 32), whole(value, "value", -2 ^ 31, 2 ^ 31 - 1))
end

-- The same for the whole world, until the server stops.
-- What the world keeps by a number, or -1.
function world.storage(number)
	return Game.getStorageValue(whole(number, "number", 0, 2 ^ 32)) or -1
end

function world.set_storage(number, value)
	Game.setStorageValue(whole(number, "number", 0, 2 ^ 32), whole(value, "value", -2 ^ 31, 2 ^ 31 - 1))
end

-- What is kept about it, by name: those that begin with some letters.
function Creature:data_names(prefix)
	return native.data_names(self, prefix or "")
end

-- What may be changed in an item by name, and how each asks for its value.
local marks = {
	action_id = ITEM_ATTRIBUTE_ACTIONID, unique_id = ITEM_ATTRIBUTE_UNIQUEID, name = ITEM_ATTRIBUTE_NAME,
	description = ITEM_ATTRIBUTE_DESCRIPTION, attack = ITEM_ATTRIBUTE_ATTACK, defense = ITEM_ATTRIBUTE_DEFENSE,
	extra_defense = ITEM_ATTRIBUTE_EXTRADEFENSE, armor = ITEM_ATTRIBUTE_ARMOR, charges = ITEM_ATTRIBUTE_CHARGES,
	tier = ITEM_ATTRIBUTE_TIER,
}

-- "action_id", "unique_id", "name", "description", "attack", "defense",
-- "extra_defense", "armor", "charges" or "tier".
function Item:set_fact(name, value)
	local key = marks[name] or error(("an item has no '%s' to change"):format(tostring(name)), 2)
	if name ~= "name" and name ~= "description" then
		whole(value, name, 0, 65535)
	end
	return old(self):setAttribute(key, value)
end

-- Number of the town whose temple it goes to as it dies.
function Creature:town()
	return native.creature(self, "town")
end

-- The town whose temple it goes to as it dies, by name or number.
-- False if there is none.
function Creature:set_town(town)
	town = Town(town) or Town(tonumber(town))
	return town ~= nil and old(self):setTown(town)
end

-- Never down to nothing: that is for fights.
function Creature:set_health(health)
	return native.set_health(self, whole(health, "health", 1, 2 ^ 31 - 1))
end

function Creature:set_mana(mana)
	return old(self):addMana(whole(mana, "mana", 0, 2 ^ 31 - 1) - native.creature(self, "mana"))
end

function Creature:set_max_health(health)
	return old(self):setMaxHealth(whole(health, "health", 1, 2 ^ 31 - 1))
end

function Creature:set_max_mana(mana)
	return old(self):setMaxMana(whole(mana, "mana", 0, 2 ^ 31 - 1))
end

function Creature:set_speed(speed)
	return old(self):setSpeed(whole(speed, "speed", 0, 5000))
end

-------------------------------------------------------------- charms and forge

function Creature:give_charm_points(points, echoes)
	native.add_charm_points(self, whole(points, "points", 0, 2 ^ 31), whole(echoes or 0, "echoes", 0, 2 ^ 31))
end

function Creature:reset_charms()
	return native.reset_charms(self)
end

function Creature:open_charms()
	return native.open_charms(self)
end

function Creature:expand_charms()
	return native.expand_charms(self)
end

-- Counts kills of a kind of monster, or of all that the bestiary has.
function Creature:count_kills(name, amount)
	whole(amount, "amount", 1, 2 ^ 31)
	if name then
		return native.count_kills(self, name, amount)
	end
	for _, kind in pairs(Game.getMonsterTypes()) do
		if kind:raceId() > 0 then
			native.count_kills(self, kind:name(), amount)
		end
	end
	return true
end

-- Whether the bestiary or the bosstiary has a kind of monster.
function world.is_counted(name)
	local kind = MonsterType(name)
	return kind ~= nil and kind:raceId() > 0
end

-- Dust for the forge: how much it has, and how much it may have.
function Creature:dust()
	local facts = native.forge(self)
	return facts[1], facts[2]
end

function Creature:set_dust(dust)
	return native.set_dust(self, whole(dust, "dust", 0, 65535))
end

function Creature:set_dust_limit(limit)
	return native.set_dust_limit(self, whole(limit, "limit", 0, 65535))
end

-- Makes a monster fiendish, or influenced with some stacks. False for those
-- that cannot be.
function Creature:become_fiendish()
	return old(self):isForgeable() and native.make_fiendish(self)
end

function Creature:become_influenced(stacks)
	return old(self):isForgeable() and native.influence(self, whole(stacks, "stacks", 1, 5))
end

function world.influenced()
	return native.influenced()
end

------------------------------------------------------------------------ houses

-- Where one stands outside of its house, or nothing without one.
function Creature:house_exit()
	local house = old(self):getHouse()
	local at = house and house:getExitPosition()
	return at and world.position(at.x, at.y, at.z)
end

-- Gives the house to a player, or takes it from who has it. False if the tile
-- is of no house.
function Tile:give_house(player)
	local house = self:house()
	if not house then
		return false
	end
	native.house_give(house, player)
	return true
end

function Creature:hire(name, is_male)
	return old(self):addNewHireling(name, is_male and 1 or 0)
end

function Creature:reset_hirelings()
	return old(self):clearAllHirelingStats()
end

------------------------------------------------------------------- the map

-- The nearest place to another where it may stand, itself too. With `walks`,
-- only one that it could get to on foot.
function Creature:free_place(at, reach, walks)
	local found = _G.Creature.getClosestFreePosition(old(self), Position(at.x, at.y, at.z), reach or 1, walks)
	return found.x ~= 0 and world.position(found.x, found.y, found.z) or nil
end

-- Everyone with a name that is in the world, monsters and NPCs too, always in
-- the same order.
function world.creatures_named(name)
	return native.creatures_named(name)
end

-- { name, temple }, by its name or number.
function world.town(wanted)
	local town = Town(wanted) or Town(tonumber(wanted))
	if town then
		local at = town:getTemplePosition()
		return { name = town:getName(), temple = world.position(at.x, at.y, at.z) }
	end
end

function world.npc(name, at)
	local npc = own(Game.createNpc(name, Position(at.x, at.y, at.z)))
	if npc then
		native.set_home(npc, at.x, at.y, at.z)
	end
	return npc
end

-- Where whoever steps on it goes to.
function Item:lead_to(at)
	return Teleport(old(self)):setDestination(Position(at.x, at.y, at.z))
end

-- The time it lasts counts.
function world.save_everyone()
	return native.save_all()
end

-- Nothing if it comes, or why not.
function world.start_raid(name)
	local refusal = Game.startRaid(name)
	return refusal ~= RETURNVALUE_NOERROR and Game.getReturnMessage(refusal) or nil
end

-- { name, running, startsIn }; `startsIn` is in seconds.
function world.raids()
	return Game.getRaids()
end

function world.monster_count()
	return native.monster_count()
end

-- Marked areas of the map: { name = zone }. A zone has `creatures(kind)`, for
-- "player", "monster" or "npc", `places()` and `empty(kind)`, which sends
-- players to their temple and takes the others away.
function world.zones()
	local zones = {}
	for _, zone in ipairs(Zone.getAll()) do
		zones[zone:getName()] = {
			creatures = function(kind)
				local found = {}
				for _, creature in ipairs(native.region_creatures(zone.number)) do
					if native.creature(creature, "kind") == kind then
						found[#found + 1] = own(creature)
					end
				end
				return found
			end,
			places = function()
				local places = {}
				for index, at in ipairs(zone:getPositions()) do
					places[index] = world.position(at.x, at.y, at.z)
				end
				return places
			end,
			empty = function(kind)
				if kind == "player" then
					return zone:removePlayers()
				elseif kind == "monster" then
					return zone:removeMonsters()
				end
				return zone:removeNpcs()
			end,
		}
	end
	return zones
end

----------------------------------------------------------------------- windows

local CHOICES = 255 -- the client counts them in one byte
local SELECT, CLOSE = 1, 2
local WINDOWS_FROM = 2 ^ 31 -- away from the numbers that quests choose
local last_window, asked = 0, {} -- by player: what waits for an answer

-- Asks a player to choose one of a list: { title = "...", text = "...",
-- options = { "one", "other" }, run = function(player, index) end }. Things may
-- have changed by the time it answers: check again what matters.
function Creature:choose(given)
	last_window = last_window % 2 ^ 31 + 1
	local window = ModalWindow(last_window + WINDOWS_FROM, given.title, given.text)
	for index = 1, math.min(#given.options, CHOICES) do
		window:addChoice(index, given.options[index])
	end
	window:addButton(SELECT, "Select")
	window:addButton(CLOSE, "Close")
	window:setDefaultEnterButton(SELECT)
	window:setDefaultEscapeButton(CLOSE)
	asked[native.creature(self, "number")] = { number = window:getId(), count = window:getChoiceCount(), run = given.run }
	return window:sendToPlayer(old(self))
end

-- True if this answers what was asked above. Each question has one answer.
function parts.chosen(player, number, button, choice)
	local question = asked[native.creature(player, "number")]
	if not question or question.number ~= number then
		return false
	end
	asked[native.creature(player, "number") or 0] = nil
	if button == SELECT and choice >= 1 and choice <= question.count then
		question.run(own(player), choice)
	end
	return true
end

kinetix.listen("logout", function(player)
	asked[native.creature(player, "number") or 0] = nil
end)

-- A text in the middle of the screen.
function Creature:show_notice(text)
	return old(self):popupFYI(text)
end

-- Puts a small map in the place of what is there; the path begins in `data`.
-- What players left there stays, and so do creatures.
--
-- area  only what the file has here: { west, north, east, south }
-- by    puts it so many steps { east, south } of where the file has it
function world.lay_map(path, part)
	part = part or {}
	local by = part.by
	native.lay_map(parts.folder .. "/" .. path, part.area, by and by[1], by and by[2])
end

-- The window of who died, for quests where a player only seems to. See
-- `on.come_back`.
function Creature:show_death()
	local message = NetworkMessage()
	for _, byte in ipairs({ 0x28, 0, 0, 0 }) do
		message:addByte(byte)
	end
	return message:sendToPlayer(old(self))
end

-- A sound that goes on where the player is: "ambient" or "music".
function Creature:play(kind, sound)
	local send = kind == "music" and "sendMusicSoundEffect" or "sendAmbientSoundEffect"
	return old(self)[send](old(self), sound)
end

-- How many times more it learns, by its level and skills: { experience, magic,
-- fist, club, ... , loot, spawns }.
function Creature:rates()
	local number = configManager.getNumber
	local rates = { loot = number(configKeys.RATE_LOOT), spawns = number(configKeys.RATE_SPAWN) }
	local experience, skill, magic = native.learning_rates(self)
	rates.experience, rates.magic = experience, magic
	for name in pairs(SKILLS) do
		rates[name] = skill
	end
	return rates
end
