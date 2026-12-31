-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What blessings cost and who sells them. What they spare in a death is of
-- the engine.
local kinetix = ...
local native = kinetix.native

local blessings = { TWIST_OF_FATE = 1, NPC = 1 }

-- Each kind costs the same up to one level, then grows with every level.
-- The page "Blessings" of the manual.
local function price(level, first, step, last, most, after)
	if level <= 30 then
		return first
	elseif level < last then
		return step * (level - 20)
	end
	return most + after * (level - last)
end

-- The five of the pilgrimage.
function blessings.price(level)
	return price(level, 2000, 200, 120, 20000, 75)
end

-- The two of the mountain.
-- ASSUMED(15.40): up to level 30 they cost what the rule of the others gives.
function blessings.mountain_price(level)
	return price(level, 2600, 260, 120, 26000, 100)
end

function blessings.twist_price(level)
	return price(level, 2000, 200, 270, 50000, 0)
end

local function price_of(blessing, level)
	if blessing == blessings.TWIST_OF_FATE then
		return blessings.twist_price(level)
	elseif blessing >= 7 then
		return blessings.mountain_price(level)
	end
	return blessings.price(level)
end

-- Retro worlds have no Twist of Fate.
function blessings.has_twist()
	return not native.realm():find("retro", 1, true)
end

-- Those it goes without, from the first to the last asked for.
function blessings.missing(player, first, last)
	local missing = {}
	for blessing = first or 1, last or 8 do
		if not player:hasBlessing(blessing) and (blessing ~= blessings.TWIST_OF_FATE or blessings.has_twist()) then
			missing[#missing + 1] = blessing
		end
	end
	return missing
end

-- Buys all it goes without, with the fee of the command. Gives how many and
-- for how much, or why not.
function blessings.buy(player)
	local missing, total = blessings.missing(player), 0
	local is_safe = Tile(player:getPosition()):hasFlag(TILESTATE_PROTECTIONZONE)
	if not is_safe and (player:isPzLocked() or player:getCondition(CONDITION_INFIGHT, CONDITIONID_DEFAULT)) then
		return nil, "You can't buy bless while in battle."
	end
	if #missing == 0 then
		return nil, "You are already blessed."
	end
	local level, fee = player:getLevel(), math.min(configManager.getNumber(configKeys.BUY_BLESS_COMMAND_FEE) or 0, 100)
	for _, blessing in ipairs(missing) do
		total = total + price_of(blessing, level)
	end
	total = math.floor(total * (1 + fee / 100))
	if not player:removeMoneyBank(total) then
		return nil, ("You don't have enough money. You need %d to buy all blesses."):format(total)
	end
	for _, blessing in ipairs(missing) do
		player:addBlessing(blessing, 1, blessings.NPC)
	end
	return #missing, total
end

Blessings = blessings

return blessings
