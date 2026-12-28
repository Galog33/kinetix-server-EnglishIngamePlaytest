-- Everybody gets the Greater Hex when entering the room; only the Soulforged Lantern takes it away before leaving
local SOULFORGED_LANTERN = 32591
local BURN_OUT_CHANCE = 20 -- ASSUMED(15.40): the item only says that it "has a chance to burn out in the process"

-- ASSUMED(15.40): the wiki gives the two reductions as "50%?"; the hit points (40%) are certain
local greaterHex = Condition(CONDITION_GREATERHEX)
greaterHex:setParameter(CONDITION_PARAM_BUFF_HEALINGRECEIVED, 50)
greaterHex:setParameter(CONDITION_PARAM_BUFF_DAMAGEDEALT, 50)
greaterHex:setParameter(CONDITION_PARAM_STAT_MAXHITPOINTSPERCENT, 40)
greaterHex:setParameter(CONDITION_PARAM_TICKS, 25 * 60 * 1000)

local zone = Zone("boss.the-pale-worm")
local zoneEvent = ZoneEvent(zone)

function zoneEvent.afterEnter(_zone, creature)
	local player = creature:getPlayer()
	if player then
		player:addCondition(greaterHex)
	end
end

function zoneEvent.afterLeave(_zone, creature)
	local player = creature:getPlayer()
	if player then
		player:removeCondition(CONDITION_GREATERHEX)
	end
end

zoneEvent:register()

local lantern = Action()

function lantern.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not zone:isInZone(player:getPosition()) or not player:hasCondition(CONDITION_GREATERHEX) then
		return false
	end

	player:removeCondition(CONDITION_GREATERHEX)
	player:getPosition():sendMagicEffect(CONST_ME_HOLYAREA)
	if math.random(100) <= BURN_OUT_CHANCE then
		item:remove(1)
	end
	return true
end

lantern:id(SOULFORGED_LANTERN)
lantern:register()
