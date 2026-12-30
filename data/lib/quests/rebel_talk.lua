-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What Zalamon and Chartan say about the tasks of the resistance.
local rebels = include("quests/rebel_chores")

local rebel_talk = {}

local SUPPLIES, STRIKE, COLLECT = rebels.supplies, rebels.strike, rebels.collect
local words = {
	offers = "Yezz, I have zzome tazzkzz for you indeed. Mozzt importantly we are in need of {zzuppliezz}. Furzzermore, zze {emperor} will zzurely zztrike back zzoon. I've zzought about a zztrategy for a zzmaller {zztrike} to weaken hizz forzzezz even furzzer.",
	supplies = {
		"If we want to build up a zzturdy forzze to take on zze {emperor}, we will need zzufficient amountzz of weaponzz and provizzionzz. Gazzer zzome fish and weaponzz in zze provinzze of {Chaochai}, but beware, zze army izz zztill guarding zze locationzz. ...",
		"And don't forget our fellow warriorzz who are held prizzoned near zze village. If you can zzneak up to zzem, you should help zzem by giving zzem zzome of zze fish.",
	},
	finished = "Already finished? Did you get zze zzuppliezz I requezzted from you?",
	hands = {
		"I zzee, zzere izz fish, weaponzz and... more fish? And zze prizzonerzz have been zzupplied azz well, very good! ...",
		"Will you give zze itemzz to me?",
	},
	paid = "How kind of you. We'll zzurely need zzizz in zze battlezz zzat are ahead of uzz now. Take zzizz, I hope it will zzuffizze to recompenzze your effortzz.",
	-- ASSUMED(15.40): the words from here on.
	missing = "Zzat izz not all we need. Come back wizz weaponzz and fish, and do not forget zze prizzonerzz.",
	later = "We have all we need for now. Come back anozzer day.",
	strike = "March zzrough zze great gate again wizz zzree ozzerzz and weaken zze army of zze emperor. Will you do zzat for uzz?",
	marches = "Go to zze great gate, Kohei.",
	begun = "Zze army at zze great gate awaitzz you.",
	struck = "A great blow againzzt zze emperor! You have our deep rezzpect.",
}

local offers = {
	zalamon = words.offers,
	chartan = {
		"Yez, of courze. We are in dire need of zome {zuppliez}. And we alzo need zomeone to {collect} food and plantz from around Zao. Zere iz alzo ztill zome trouble lurking at ze great gate. ...",
		"You are already familiar to our hit and run tacticz, developed by Zalamon himzelf. A zmaller {ztrike} now and zen directly at ze gate will weaken hiz forzez and furzer diztract him from ze tunnelz zat connect uz to ze zouz.",
	},
}

-- Chartan hisses once where Zalamon does it twice.
local function spoken(who, text)
	if who == "zalamon" then
		return text
	elseif type(text) == "table" then
		local lines = {}
		for index, line in ipairs(text) do
			lines[index] = spoken(who, line)
		end
		return lines
	end
	return (text:gsub("zz", "z"))
end

local function callings(player)
	local base = player:getVocation():getBaseId()
	return base == 4 and "knight" or base == 3 and "paladin" or (base == 1 or base == 2) and "mage" or "knight"
end

-- `may(player)`: whether that one has tasks for them, given to the new player.
function rebel_talk.answers(who, may)
	local function when(check)
		return function(player)
			player = player:own()
			return may(player) and (not check or check(player)) or false
		end
	end
	local function says(name)
		return spoken(who, words[name])
	end
	local rows = {
		{ "task", also = { "mission" }, when = when(), text = offers[who] },
		{
			"supplies", also = { "zzuppliezz", "zuppliez" },
			when = when(function(player) return SUPPLIES.current(player) end),
			text = says("finished"),
			yes = {
				text = function(player)
					player = player:own()
					local has_all = SUPPLIES.is_done(player) and player:carries(rebels.CRATE) > 0 and player:carries(rebels.FISH) > 0
					return has_all and says("hands") or says("missing")
				end,
				yes = {
					text = function(player) return rebels.pay_supplies(player:own()) and says("paid") or says("missing") end,
					reset = true,
				},
				no = says("missing"),
			},
			no = says("missing"),
		},
		{
			"supplies", also = { "zzuppliezz", "zuppliez" },
			when = when(function(player) return SUPPLIES.rests(player) > 0 end), text = says("later"),
		},
		{
			"supplies", also = { "zzuppliezz", "zuppliez" }, when = when(), text = says("supplies"),
			action = function(player) SUPPLIES.start(player:own(), "supplies") end,
		},
		{
			"strike", also = { "zztrike", "ztrike" },
			when = when(function(player) return STRIKE.current(player) and STRIKE.is_done(player) end),
			text = says("struck"), action = function(player) rebels.pay_strike(player:own()) end,
		},
		{
			"strike", also = { "zztrike", "ztrike" },
			when = when(function(player) return STRIKE.current(player) end), text = says("begun"),
		},
		{
			"strike", also = { "zztrike", "ztrike" },
			when = when(function(player) return STRIKE.rests(player) > 0 end), text = says("later"),
		},
		{
			"strike", also = { "zztrike", "ztrike" }, when = when(), text = says("strike"),
			yes = {
				text = says("marches"), reset = true,
				action = function(player) STRIKE.start(player:own(), "strike") end,
			},
			no = "Az you wish.",
		},
	}
	if who ~= "chartan" then
		return rows
	end
	local more = {
		{
			"collect",
			when = when(function(player) return COLLECT.current(player) and COLLECT.is_done(player) end),
			text = {
				"Oh no, ztop, ztop. Enough, you really tazted enough of zem. Are you alright? Well, nozing zere for uz today but I will not let you go like ziz. ...",
				"I'm over here! Here! Yez. Oh no, you can barely ztand. Here, take ziz for your bravery and rezt. You can alwayz come back here any ozer day! Wait, wait carefully zere... alright, zere iz ze exzit, yez. Yez, very good... goodbye heh!",
			},
			action = function(player)
				rebels.pay_collect(player:own(), callings(player))
				player:own():achieve("Extreme Degustation")
			end,
		},
		{
			"collect", when = when(function(player) return COLLECT.current(player) end),
			-- ASSUMED(15.40): the words.
			text = "Zere are zeven of zem out zere. You have not tazted all yet.",
		},
		{ "collect", when = when(function(player) return COLLECT.rests(player) > 0 end), text = says("later") },
		{
			"collect", when = when(),
			text = {
				"Yez, we need to collect edible plantz and food from around Zao. It would be far more efficient and alzo more convenient if we could zurvive on our own here, wizout any dependenziez on ze Muggy Plainz. ...",
				"My zoldierz brought zome food and ztrange... plantz. Zey zaid zey were ztarving. Literally. And zey juzt tried zome of it. It helped zem to get back here. Zo, it can't be all bad. ...",
				"I want you to go out zere, gazer whatever you can and bring it back here to me. I will zen dezide if it iz of any uze or not. What do you zay?",
			},
			yes = {
				text = "Good, good. Very good. You juzt tazte it and we will take everyzing zat didn't change your complexion. Mh, I can already zmell ze deliciouz new mealz we will create from all ziz... provided you don't get killed in ze prozezz. Or worze. Good luck!",
				reset = true, action = function(player) COLLECT.start(player:own(), "collect") end,
			},
			no = "Az you wish.",
		},
	}
	for _, row in ipairs(more) do
		rows[#rows + 1] = row
	end
	return rows
end

return rebel_talk
