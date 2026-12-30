local farmine = include("quests/farmine")
local alliance = include("quests/storyline").new("U8_54.AnUneasyAlliance.")

local chores = include("quests/orc_chores")

local STRANGE_TOME = 10217

npc("Curos", {
	job = "trader",
	outfit = { look = 29 },
	messages = {
		greet = "Be greeted blank skin.",
	},
}):answers({
	farmine.step({
		from = 16,
		says = "You come here to ask us to spare your people? This land has no tolerance for the weak, we have it neither. If you want us to consider you as useful for us, you'll have to prove it in a {test} of strength and courage.",
		answers = {
			{
				"prove",
				text = "Strength and courage might gain you our respect. Time will tell if you have the honour to earn our trust.",
			},
			{
				"test",
				text = {
					"First we will test your strength and endurance. You'll have to face one of the most experienced Mooh'Tah masters. As you don't stand a chance to beat such an opponent, your test will be simply to survive. ...",
					"Face him in a battle and survive for two minutes. If you do, we will be willing to assume that your are prepared for the life in these lands. Enter the ring of battle, close to my quarter. Return to me after you have passed this test.",
				},
				reset = true,
				action = farmine.moves({ to = 17, sets = { Mission06 = 2 } }),
			},
		},
	}),
	farmine.step({
		from = 18,
		says = {
			"We have seen that you can fight and survive. Yet, it will also need cleverness and courage to survive in these lands. We might see later if you've got what it takes. ...",
			"However, I stand to my word - our hordes will spare your insignificant piece of rock for now. Time will tell if you are worthy living next to us. ...",
			"Still, it will take years until we might consider you as an ally, but this is a start at least.",
		},
		to = 19,
		sets = { Mission06 = 4 },
	}),
	alliance.step({
		from = 0,
		says = {
			"So you still think you can be of any use for us? Words are cheap and easy. Admittedly, you've passed our first test but even some resilient beast might have accomplished that. ...",
			"Your actions will tell if you are only yelping for attention like a puppy or if you have the teeth of a wolf. ...",
			"A first tiny step was taken. You survived the test and ensured the survival of your allies for a while. Now it is time to make the next step. ...",
			"So listen human: Our rule over the orcs is not unchallenged. Of course now and then someone shows up who thinks he can defeat us. Usually these fights end fast and bloody in the ring. ...",
			"Right now, some coward from our midst, who is too afraid to face us in single combat, has gathered a group of followers, hoping more will follow and change sides. ...",
			"With your help, his defeat will not only be deadly but also humiliating and so discourage others to follow his example. ...",
			"You will seek out this rebel commander in his hideout and kill him. We will show them that not even a Mooh'Tah master is needed to get rid of such wannabe leaders but that a mere human can handle them. ...",
			"Find him in the mountain north-west of here and kill him. If you find any loot, you can keep it.",
		},
		when = function(player) return farmine.get(player, "Mission06") >= 5 end,
		to = 1,
		sets = { QuestDoor = 0 },
	}),
	alliance.step({
		from = 1,
		says = "With the death of their leader, the rebels return to our camps one by one, deeply humiliated. It might be a wise decision to let a useful tool like you continue to exist.",
		when = function(player) return alliance.get(player, "QuestDoor") == 1 end,
		to = 2,
	}),
	alliance.step({ from = 2, says = {
			"We are aware that the lizards use magic to spy on us. In the Dragonblaze Mountains north of here, there is a tower which can only be entered through one of their underground fortresses. ...",
			"In this tower, there must be some accessory used for magical scrying. Some pond, a crystal ball, or a mirror maybe - it has to be something shiny. ...",
			"Usually we would send one of our youngsters on such a mission, but we are few and there is little new blood in our ranks. ...",
			"We can't send a Mooh'Tah master on such a trivial assignment, neither can we use orcs for an infiltration mission. ...",
			"This is your chance to show us your potential. Infiltrate this tower and destroy their scrying device. Once you have blinded our enemy, we might respect you somewhat more.",
		}, to = 3 }),
	alliance.step({
		from = 4,
		says = {
			"Finally, our enemy's vision is obscured. Now we can move in for some more daring raids until they replace their scrying device. You have proven yourself brave and useful so far. With that, you bought your allies some more days to live. ...",
			"Here is a reward. It's a strange tome that we've found in the lizard ruins. Maybe it is of some value for you or your allies.",
		},
		to = 5,
		run = function(player) player:hand(STRANGE_TOME, 1) end,
	}),
	{
		"mission",
		when = function(player)
			player = player:own()
			return alliance.at(player) >= 5 and not chores.current(player) and chores.rests(player) <= 0
		end,
		text = "There is nothing of urgency to be done right now. But you may improve your status buy doing some minor tasks to show your courage and dedication. Are you ready for that?",
		yes = { text = function(player) return chores.draw(player:own()) end, reset = true },
		no = "As you wish.",
	},
	{
		"mission",
		also = { "task" },
		when = function(player) return alliance.at(player:own()) >= 5 and not chores.current(player:own()) end,
		-- ASSUMED(15.40): the words.
		text = "You have done enough for today. Come back later.",
	},
	-- The two that ask for something to be brought.
	{
		"task",
		also = { "mission" },
		when = function(player)
			local chore = chores.chore(player:own())
			return chore ~= nil and chore.wants ~= nil
		end,
		text = function(player) return chores.chore(player:own()).asks end,
		yes = {
			text = function(player)
				player = player:own()
				local chore = chores.chore(player)
				-- ASSUMED(15.40): the words for who has nothing.
				return chores.settle(player) and chore.thanks or "I see nothing. Come back when you have it."
			end,
			reset = true,
		},
		no = "Then come back when you have it.",
	},
	{
		"task",
		also = { "mission" },
		when = function(player) return chores.chore(player:own()) ~= nil end,
		text = function(player)
			player = player:own()
			local chore = chores.chore(player)
			-- ASSUMED(15.40): the words for who is not done.
			return chores.settle(player) and chore.thanks or "You have not done yet what I asked you for."
		end,
	},
})
