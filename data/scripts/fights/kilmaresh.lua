-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The fights of Kilmaresh: Urmahlullu and the three wanted by the Sapphire
-- Blade, each of whom is faced alone.
local at = world.position
local QUEST = "U12_20.KilmareshQuest."

---------------------------------------------------------------- Urmahlullu

-- Its forms, and the health, of all it has, at which each one comes.
-- ASSUMED(15.40): in even parts, as in Canary.
local FORMS = {
	{ "Urmahlullu the Immaculate" }, { "Wildness of Urmahlullu", 80 }, { "Urmahlullu the Tamed", 60 },
	{ "Wisdom of Urmahlullu", 40 }, { "Urmahlullu the Weakened", 20 },
}
local LAST = FORMS[#FORMS][1]
local RING = 31263 -- ring of secret thoughts

-- Hurt enough, it turns into the next form, with what is left of its health.
-- No blow, as strong as it may be, takes it past one.
local function changes(boss)
	local form, turning = 1, false
	boss:when("hurt", function(event)
		local following = FORMS[form + 1]
		if not following then
			return
		end
		local left = boss:health() - math.floor(boss:max_health() * following[2] / 100)
		if event.damage < left then
			return
		elseif not turning then
			turning = true
			after(0, function()
				turning = false
				if boss:exists() and boss:become(following[1], true) then
					form = form + 1
					world.effect(boss:position(), "explosion hit")
				end
			end)
		end
		return math.max(left, 0) / event.damage
	end)
end

world.boss_room({
	boss = FORMS[1][1], at = at(33918, 31641, 8), ends_with = LAST,
	unique_id = 9545, places = world.between(at(33918, 31626, 8), at(33922, 31626, 8)), arrives = at(33918, 31657, 8),
	area = { 33905, 31636, 33932, 31667, 8 }, exit = at(33919, 31603, 8),
	level = 100,
	began = function(_, fight)
		changes(fight.boss)
	end,
	-- Until it was given to the Ambassador, everyone gets the ring.
	fell = function(_, players)
		for _, player in ipairs(players) do
			local seeks = player:quest(QUEST .. "First.Title") >= 1 and player:quest(QUEST .. "Third.Recovering") < 3
			if seeks and player:carries(RING) == 0 then
				player:hand(RING)
			end
		end
	end,
})

------------------------------------------------------------------- the wanted

for _, wanted in ipairs({
	{
		boss = "Neferi the Spy", at = at(33871, 31552, 8),
		alone = at(33886, 31477, 6), arrives = at(33871, 31547, 8),
		area = { 33866, 31545, 33876, 31555, 8 }, portal = at(33871, 31546, 8), exit = at(33886, 31478, 6),
	},
	{
		boss = "Sister Hetai", at = at(33833, 31496, 9),
		alone = at(33883, 31467, 9), arrives = at(33833, 31490, 9),
		area = { 33827, 31488, 33837, 31501, 9 }, portal = at(33833, 31489, 9), exit = at(33883, 31468, 9),
	},
	{
		boss = "Amenef the Burning", at = at(33849, 31787, 10),
		alone = at(33819, 31773, 10), arrives = at(33849, 31782, 10),
		area = { 33842, 31779, 33855, 31791, 10 }, portal = at(33849, 31781, 10), exit = at(33819, 31774, 10),
	},
}) do
	wanted.level, wanted.wait, wanted.time = 250, 20 * 60 * 60, 10 * 60
	world.boss_room(wanted)
end
