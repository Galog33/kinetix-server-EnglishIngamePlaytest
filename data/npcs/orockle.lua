local hive = include("quests/hive")

local STOMACH = Position(33585, 31284, 7) -- the way down in the small pyramid of the far east

local at_war = {
	"You could try to blind the hive, you might disrupt its digestion, you could gather acid or you can disable the swarm pores. ...",
	"Due to our recent success, the hives' defences are broken and it is also possible to kill the guards or to break the control crystals ...",
	"You can always quit a mission of course.",
}

-- One row for who may take the mission, one for who is on it and one for who
-- cannot yet.
local function mission(rows, word, name, told, taken, also)
	rows[#rows + 1] = {
		word,
		when = function(player) return hive.may_take(player:own(), name) end,
		text = told,
		yes = {
			text = taken,
			reset = true,
			action = function(player)
				hive.take(player:own(), name)
				if also then
					also(player)
				end
			end,
		},
		no = { text = "As you wish.", reset = true },
	}
	-- ASSUMED(15.40): the words of these two.
	rows[#rows + 1] = {
		word,
		when = function(player) return hive.is_on(player:own(), name) end,
		text = "You are already on this mission. Return to me when you are done.",
	}
	rows[#rows + 1] = { word, text = "The hive is still too well defended for that." }
end

local rows = {
	{ "fight", text = "You can help in the fight against the hive. There are several missions available to destabilise the hive. Just ask for them if you want to learn more. After completing many missions you might be worthy to get a reward." },
	{
		"mission",
		also = { "blind", "digestion", "acid", "disable", "kill", "break" },
		when = function(player)
			player = player:own()
			for _, name in ipairs(hive.names) do
				if hive.is_done(player, name) then
					return true
				end
			end
			return false
		end,
		-- ASSUMED(15.40): the words.
		text = "Well done, pilgrim! Your efforts weaken the Hive Born. If you want to go on, ask me for another mission.",
		action = function(player) hive.report(player:own()) end,
	},
	{
		"mission",
		text = function()
			return hive.stage() > 1 and at_war or { at_war[1], at_war[3] }
		end,
	},
	{
		"quit",
		when = function(player) return hive.has_mission(player:own()) end,
		text = "Are you sure you want to quit your current mission? Your progress in your old task will not be lost.",
		yes = {
			text = function(player)
				return hive.quit(player:own()) and "So be it. Should you choose to start it again, you can ask me for missions as soon as you feel ready."
					or "You need to wait 30 minutes before you can quit another mission."
			end,
			reset = true,
		},
		no = { text = "As you wish.", reset = true },
	},
	{ "quit", text = "You are not on any mission." }, -- ASSUMED(15.40): the words
	{
		"reward",
		text = function(player)
			return {
				("Your efforts are recommendable (%d/%d). If you wish, I grant you a treatment with a pheromone that will allow you to access some of the best guarded rooms in the hive. ..."):format(
					hive.favour(player:own()), hive.PHEROMONE_COST),
				"But you need to know that the pheromone will wear off after a week and that you can only access the rooms when the hive is weakened and open. When the pheromone wears off, you'll have to put new efforts into our war to get another reward. ...",
				"Remember that you can only collect your reward if the Hive has already started to open itself. So, do you want your reward now?",
			}
		end,
		yes = {
			text = function(player)
				-- ASSUMED(15.40): the words for who has not enough.
				return hive.buy_pheromone(player:own()) and "So be it! Keep in mind it will wear off after a week, though. Don't worry, you can't be trapped there. It is always possible to leave the mentioned rooms."
					or "You have not done enough for our war yet."
			end,
			reset = true,
		},
		no = { text = "As you wish.", reset = true },
	},
}

local TAKEN = "Fine. I'll await your return. If you lose a dissolver, you'll have to buy a new one."

mission(rows, "blind", "Blind", {
	"You might have noticed the antennae that grow out of the hive structures sometimes. With them the hive communicates with the Hive Born. If you mess up the antennae, their communication is disrupted. ...",
	"Soldiers will not be deployed or reinforced anymore, workers won't build or repair where it is needed. All you have to do is use a bag of this blinding powder on them. Do you want to take this mission?",
}, "Fine. You'll have to blind 8 of the antennae. I'll await your return. If you lose the powder, you'll have to buy new one.")
mission(rows, "digestion", "Digestion", {
	"In some regards, the hive is a living thing. To disrupt its digestion is a blow on the hive itself. I will give you some projectiles, fuelled by the acid of the Hive Born themselves. ...",
	"Use them in the digestion chambers underneath the small hive pyramid far east of the pools of dread. I will mark it on your map. ...",
	"Look for the knots of transported nutrients and aim at them with the acid bag. You will recognize them as blobs moving under the floor. Destroy 7 of them. This way the hive will get 'sick'. ...",
	"Do not destroy more, else the room might fill up with digestive acid and you'd be nothing more than hive-food yourself. Do you want to take this mission?",
}, "Fine. I'll await your return. Remember though, the bomb is unstable and will dissolve after some time. Of course you can always buy new ones.", function(player)
	player:own():mark_map(STOMACH, MAPMARK_EXCLAMATION, "digestion chambers")
end)
mission(rows, "acid", "Acid", {
	"For the sabotage of the hive we need a supply of dissolved chitin from the Hive Born which we can turn into a potent acid. The crawlers offer the best of it. ...",
	"To gain the acid we will have to turn the hive against itself. Use a dissolver on the corpse of a crawler that has died just a short moment ago. Then use the drum I'll give you to call one of the swarmer hatchlings that I could tame. ...",
	"Feed the dissolved chitin to the hatchling. It will return imediately to me and turn the digested fluid into a potent acid. Feed it 8 units of dissolved chitin and return to me. You can only call a hatchling on the ground level though. ...",
	"Do you want to take this mission?",
}, TAKEN)
mission(rows, "disable", "Disable", {
	"The hive can even transport and control several eggs. They can be used to quickly create some lesser Hive Born. Though unremarkable on their own, their sheer number and unceasing assaults are a threat. ...",
	"You can use a special goo to disrupt the spawn pores of the hive in the east. Disable 7 of them to stop their threat. Do you want to take this mission?",
}, TAKEN)
mission(rows, "kill", "Kill",
	"The guards of the hive have numerous functions which are essential for the survival of the hive. Killing them will disrupt the functions of the hive severely. It will be your task to kill 9 creatures of the kollos strain. Do you want to take this mission?",
	"Fine. I'll await your return.")
mission(rows, "break", "Break",
	"In the hive you can find ominous crystals. With them, the will of the hive is focused and transmitted. Destroy 5 of them to plunge the hive into chaos! Do you want to take this mission?",
	"Fine. Take this reagent. Use it on a dead spidris to turn it into a volatile and acidic fluid. It will be able to destroy one of the crystals but then you have to refuel it on another spidris's corpse. I'll await your return.")

npc("Orockle", {
	outfit = { item = 13418 },
	still = true,
	messages = {
		greet = "Greetings pilgrim! I sense you are here to {fight} the {Hive Born}.",
	},
	shop = {
		{ "blob bomb", buy = 150 },
		{ "flask of chitin dissolver", buy = 150 },
		{ "gooey substance", buy = 150 },
		{ "reagent flask", buy = 200 },
		{ "strange powder", id = 13974, buy = 150 },
		{ "swarmer drum", id = 14253, buy = 200 },
	},
}):answers(rows)
