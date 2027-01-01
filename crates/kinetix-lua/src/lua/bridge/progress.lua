-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the routines of players and of the server ask: time away, stamina,
-- training, the depot, a name to be changed and the daily save. Added to the
-- own API of kinetix.lua.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old = classes.old
local Player, world = kinetix.members.creature, kinetix.members.world

local function whole(value, name, first, last)
	if type(value) ~= "number" or value % 1 ~= 0 or value < first or value > last then
		error(("%s must be a whole number from %d to %d"):format(name, first, last), 3)
	end
	return value
end

--------------------------------------------------------------------- time away

-- Seconds it was out of the game before this time; zero for the first time.
function Player:time_away()
	local left = native.creature(self, "last_logout") or 0
	return left ~= 0 and math.max(0, os.time() - left) or 0
end

-- In minutes.
function Player:stamina()
	return native.creature(self, "stamina")
end

function Player:set_stamina(minutes)
	native.set_stamina(self, whole(minutes, "minutes", 0, 65535))
end

-- What it chose to train while away: "sword", "magic" and the like, or
-- nothing. `end_training_away` forgets it.
local names = { [0] = "fist", "club", "sword", "axe", "distance", "shielding", "fishing", "magic" }
local numbers = {}
for number, name in pairs(names) do
	numbers[name] = number
end

function Player:trains_away()
	local skill = old(self):getOfflineTrainingSkill()
	return skill == SKILL_MAGLEVEL and "magic" or names[skill]
end

function Player:end_training_away()
	old(self):setOfflineTrainingSkill(SKILL_NONE)
end

-- Minutes it may still train while away. They come back as it does not.
function Player:training_time()
	return native.training_time(self) or 0
end

function Player:add_training_time(minutes)
	native.change_training_time(self, whole(minutes, "minutes", -65535, 65535))
end

-- Counts what it trained while away, up to a level if `most` is told.
function Player:learn_away(skill, tries, most)
	local number = numbers[skill] or error(("there is no skill '%s'"):format(tostring(skill)), 2)
	return native.train_away(self, number, math.floor(tries), most or 0xFFFF)
end

-- About a vocation, by its number: { name, base, promotion, health_every,
-- mana_every }, the last two the seconds it takes a fed one to get some back.
function world.vocation(number)
	local vocation = Vocation(number)
	if vocation then
		local promotion = vocation:getPromotion()
		return { name = vocation:getName(), base = vocation:getBaseId(), promotion = promotion and promotion:getId(),
			health_every = vocation:getHealthGainTicks() / 1000, mana_every = vocation:getManaGainTicks() / 1000 }
	end
end

--------------------------------------------------------------------- belongings

-- What it keeps: { items, slots, limit, stashed }.
function Player:depot()
	local items, slots, limit = native.depot_use(self)
	return { items = items, slots = slots, limit = limit, stashed = native.stashed(self) }
end

-- Its inbox of the store, or nothing.
function Player:store_inbox()
	return native.worn(self, CONST_SLOT_STORE_INBOX)
end

-- Gives every blessing it does not have, but for those `except` has as keys.
function Player:bless_all(except)
	local player = old(self)
	for blessing = 1, 8 do
		if not (except and except[blessing]) and not player:hasBlessing(blessing) then
			player:addBlessing(blessing, 1)
		end
	end
	player:sendBlessStatus()
end

-- A number that quests of Canary keep about it, as the tiles of the map ask
-- for; -1 for none.
function Player:storage(number)
	return old(self):getStorageValue(whole(number, "number", 0, 2 ^ 32))
end

------------------------------------------------------------------------ itself

-- Whether it pays for what is only for those with premium.
function Player:is_premium()
	return (native.creature(self, "premium_until") or 0) > os.time()
end

-- It is written to the database in a moment.
function Player:save()
	native.ask_save(self)
end

-- One of the lessons that the client shows to who is new, by its number.
function Player:show_lesson(number)
	old(self):sendTutorial(whole(number, "number", 1, 255))
end

-- "Off to New Shores": it may leave the village where it began.
function Player:show_new_shores()
	old(self):sendGameEvent(GAME_EVENT_SIMPLE, GAME_EVENT_SIMPLE_LEAVE_NEWHAVEN)
end

-- Where its town takes those who die.
function Player:temple()
	local town = old(self):getTown()
	local at = town and town:getTemplePosition()
	return at and world.position(at.x, at.y, at.z)
end

-- Opens the store where it changes its name, and asks for the new one.
function Player:ask_new_name()
	local ASKS_AFTER = 100 -- milliseconds, for the client to open the window
	native.ask_name(self, true)
	kinetix.after(ASKS_AFTER, function()
		if self:exists() then
			native.ask_name(self, false)
		end
	end)
end

---------------------------------------------------------------------- the world

-- How players may fight: "open-pvp", "optional-pvp", "hardcore-pvp",
-- "retro-open-pvp" or "retro-hardcore-pvp".
function world.realm()
	return native.realm()
end

-- Lets everyone in ("open"), or only the staff ("closed").
function world.set_gate(gate)
	if not native.set_gate(gate) then
		error(("there is no gate '%s'"):format(tostring(gate)), 2)
	end
end

-- Takes what lies on the ground away, but what belongs to the map.
function world.clean()
	return native.clean_map()
end

-- Saves everyone and ends.
function world.shut_down()
	native.shut_down()
end

-- The daily reward may be taken once more.
function world.renew_daily_rewards()
	return native.renew_reward_day()
end
