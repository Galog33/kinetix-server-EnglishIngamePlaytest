local changes = include("world_changes")
local wolves, starving = changes.counter("overhunting.wolves"), changes.counter("overhunting.starving")
local CAPTURED_WOLF, POINTS = 12369, 10 -- as many as ten that were killed

npc("Benevola", {
	outfit = { look = 158, head = 81, body = 120, legs = 15, feet = 94 },
	says = {
		"Nature is in pain.",
		"The weather is fine today.",
		"I can hear the call of the forest.",
	},
	messages = {
		greet = "Greetings. I hope you are here on a {mission} for nature!",
		farewell = "Good bye.",
	},
	answers = {
		{ "job", text = "I'm a preserver of nature. It's a sad thing, but as so many so-called intelligent beings tamper with nature's balance, it has become necessary to adjust things to maintain the {balance}." },
		{ "balance", text = "The natural balance is a delicate thing. Greed is its greatest enemy. I do that little that I can do to preserve the balance." },
		{ "nature", text = "Nature's balance sometimes seems like a myth or unreachable ideal. But we must do our part in keeping the balance because our intelligence gives us this responsibility." },
		{ "white deer", text = "There are many stories and legends about the white deer. For sure it is a magnificent beast but this might be its downfall. Its majesty awakes the {greed} in the hearts of others and greed is balance's greatest enemy." },
		{ "greed", text = "The {wolves} hunt their share until they feel no hunger anymore. Greedy people hunt the deer for its antlers and fur. The lowered deer population leave the wolves starving and aggressive until they become a threat." },
		{ "wolves", text = {
			"You might have occasionally encountered a few wolves and probably even fought them. Those are the few wolves that got too hungry and daring so they left their hiding place. ...",
			"Most wolves of a population you won't see at all though. They hide in the shadows and hunt by night. You only see them when the hunger drives them out and you will see that {hunger} makes them ferocious enemies.",
		} },
		{ "hunger", text = {
			"As long as many hungry wolves are out there, the deer population cannot recover. Therefore I placed magical traps in the wilderness. ...",
			"The traps will recognise any wolf that is starving and then pacify and magically shrink it. ...",
			"When you lured a starving wolf into a trap, please bring it to me. I will keep it in suspended animation until the balance is restored.",
		} },
		{ "elves", text = {
			"Many have lost their touch to nature. They have given in to greed and the excuse of necessity. ...",
			"Yet, some still know, at least deep in their hearts, what is the right thing to do. This is my hope.",
		} },
		{ "alkestios", text = {
			"You know his name so I assume you have talked to him. I know how you feel. I was also rather surprised to meet a talking deer. He told me that he's not really an animal. But if you want to learn more, please talk to himself. ...",
			"I know a few things about him but I'm not sure what I'm allowed to reveal. Perhaps he will tell you more about himself and the reasons for his presence here.",
		} },
		-- ASSUMED(15.40): what she says of the wolves that are brought to her, and
		-- of a balance that is not disturbed.
		{
			"mission",
			also = { "captured wolf" },
			when = function(player)
				return player:own():carries(CAPTURED_WOLF) > 0
			end,
			text = "Oh, you have captured one of the starving wolves! Will you leave it in my care?",
			yes = {
				text = "Thank you. It will sleep until the balance is restored.",
				action = function(player)
					if player:own():take(CAPTURED_WOLF, 1) and starving.get() == 1 then
						wolves.add(POINTS)
					end
				end,
			},
			no = "Please think about it.",
		},
		{ "mission", text = "The deer need our help. When the {wolves} are starving, lure them into my traps and bring them to me." },
		{ "status", text = function()
			return starving.get() == 1 and "If we get rid of a few more of the wolves, the deer population might become stable soon."
				or "The deer population is stable for now. Let us hope that it stays this way."
		end },
	},
})
