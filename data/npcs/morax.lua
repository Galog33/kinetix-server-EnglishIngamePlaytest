local dreams = include("quests/upper_roshamuul")
local PENDULUM, ANCIENT_DREAM, FILLED = 20141, 20047, 20210
local DREAMS, NEBULISER_REST = 3, 3 * 3600

local function is_on(name)
	return function(player) return dreams.is_on(player:own(), name) end
end

local function rests(name)
	return function(player) return player:own():wait_left("upper_roshamuul." .. name) > 0 end
end

-- The cup in the pack of whoever stirred the tea.
local function has_tea(player)
	player = player:own()
	return dreams.is_on(player, "Tea") and player:carries(FILLED) > 0
end

-- ASSUMED(15.40): his words, but for the greeting and the terrors, which
-- players wrote down.
npc("Morax", {
	outfit = { look = 289, body = 95, feet = 113, addons = 1 },
	says = {
		"Zzzz... tea... I'll make a cup of tea...zzzz...",
		"Zzzz... tea... Oh... tea...chrrr...zzz...",
		"Zzzz.... chrzzz....",
	},
	messages = { greet = "Chrzzz.... {tea}... hm? Oh - hello..." },
	answers = {
		{ "tea", text = "Tea... yes... so {parched}... but I cannot... wake... leaves... a cup... and the water of the river... chrzzz..." },
		{
			"parched", when = has_tea, reset = true,
			text = "Oh... tea! ... In my dream? ... How did you... <slurp> ... Thank you. Take this... chrzzz...",
			action = function(player)
				player = player:own()
				if player:take(FILLED, 1) then
					player:hand(dreams.SOLACE)
					dreams.finish(player, "Tea")
				end
			end,
		},
		{ "parched", text = "So parched... chrzzz... only in my dreams... there is tea...", reset = true },
		{
			"terrors", when = function(player) return dreams.is_done(player:own(), "Terrors") end,
			text = "You have killed... <mumble> terror?",
			yes = {
				text = "Ah, ah! ... I can sleep easier again! ...Thank you. Take this.", reset = true,
				action = function(player) dreams.report(player:own(), "Terrors") end,
			},
			no = { text = "Chrzzz...", reset = true },
		},
		{ "terrors", when = is_on("Terrors"), text = "Still... there... the terrors... chrzzz...", reset = true },
		{ "terrors", when = rests("Terrors"), text = "Quiet... now... let me sleep... chrzzz...", reset = true },
		{
			"terrors", text = "Can't... sleep... can't  wake... torment... terror... must be... {killed}...",
			also = { "killed" },
			yes = {
				text = "Yes. Good. Go.  I... will try.. to.. chrzzz", reset = true,
				action = function(player) dreams.set(player:own(), "Terrors", dreams.ON) end,
			},
			no = { text = "Chrzzz...", reset = true },
		},
		{ "ancient dreams", when = rests("Nebulise"), text = "Enough... for now... chrzzz... later...", reset = true },
		{
			"ancient dreams", when = function(player) return player:own():carries(ANCIENT_DREAM) >= DREAMS end,
			text = "You have... three ancient dreams... for me?",
			yes = {
				text = "Ahh... old dreams... good dreams... Take this... chrzzz...", reset = true,
				action = function(player)
					player = player:own()
					if player:take(ANCIENT_DREAM, DREAMS) then
						player:start_wait("upper_roshamuul.Nebulise", NEBULISER_REST)
						player:hand(dreams.DREAD)
						dreams.finish(player, "Nebulise")
					end
				end,
			},
			no = { text = "Chrzzz...", reset = true },
		},
		{
			"ancient dreams", reset = true,
			text = "In the mines... old dreams... in the rock... A box at the entrance... a nebuliser... and the lanterns, the fog... bring me... three... chrzzz...",
		},
		{
			"waters", when = function(player) return dreams.get(player:own(), "Waters") == dreams.REPORTED end,
			text = "The waters... flow again... I hear them... Keep... the essence... chrzzz...", reset = true,
			action = function(player) dreams.finish(player:own(), "Waters") end,
		},
		{
			"waters", when = is_on("Waters"), reset = true,
			text = "Three wheels... turn all of them... then the stairs... far below... make the sleepers... dream... If you lost the pendulum... take another.",
			action = function(player)
				if player:own():carries(PENDULUM) == 0 then
					player:own():hand(PENDULUM)
				end
			end,
		},
		{ "waters", when = function(player) return dreams.get(player:own(), "WatersDone") > 0 end, text = "They flow... they flow... chrzzz...", reset = true },
		{
			"waters", text = "The waters of life... in the cistern... they stand still... the sleepers... stopped the wheels... Will you... help?",
			yes = {
				text = "Take this pendulum... it cuts the spines... and it makes them... dream... chrzzz...", reset = true,
				action = function(player)
					dreams.set(player:own(), "Waters", dreams.ON)
					player:own():hand(PENDULUM)
				end,
			},
			no = { text = "Chrzzz...", reset = true },
		},
	},
})
