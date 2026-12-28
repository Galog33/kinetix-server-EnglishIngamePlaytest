local arena = include("quests/svargrond_arena")

local PIT, PASSED_THE_TEST = arena.QUEST .. "PitDoor", 8

local function has_paid(player)
	return player:own():quest(PIT) == 1
end

local function is_champion(player)
	return arena.level_of(player:own()) == nil
end

npc("Halvar", {
	job = "banker",
	outfit = { look = 143, head = 3, body = 77, legs = 78, feet = 39, addons = 1 },
	messages = {
		greet = "Hello competitor! Do you want to {fight} in the arena or shall I explain the {rules} first?",
	},
	answers = {
		{ "fight", also = { "pit", "challenge", "arena" }, when = has_paid, text = "You already paid the fee, go and fight!" },
		{ "fight", also = { "pit", "challenge", "arena" }, when = is_champion, text = "You've already completed the arena in all {difficulty levels}." },
		{
			"fight", also = { "pit", "challenge", "arena" },
			when = function(player)
				return player:own():quest("U8_0.BarbarianTest.Questline") < PASSED_THE_TEST
			end,
			text = "Only those who passed the barbarian test of Svargrond may fight in our arena.",
		},
		{
			"fight", also = { "pit", "challenge", "arena" },
			text = function(player)
				local level = arena.level_of(player:own())
				return ("So you agree with the {rules} and want to participate in the {challenge}? The {fee} for one try in {%s} is %d gold pieces. Do you really want to participate and pay the {fee}?"):format(level.quest, level.fee)
			end,
			yes = {
				reset = true,
				text = function(player)
					local fighter = player:own()
					local level = arena.level_of(fighter)
					if not level or has_paid(player) or not player:removeMoneyBank(level.fee) then
						return "You do not have enough money."
					end
					fighter:set_quest(arena.QUEST .. "Arena", math.max(fighter:quest(arena.QUEST .. "Arena"), 1))
					fighter:set_quest(arena.QUEST .. "QuestLog" .. level.quest, 1)
					fighter:set_quest(PIT, 1)
					return "As you wish! You can pass the door now and enter the teleporter to the pits."
				end,
			},
			no = "Come back when you are ready then.",
		},
		{ "rules", text = "What do you want to know? Something about the three different {difficulties}, the {general} rules or the {prices}? Maybe you also want to know what happens when you {die}?" },
		{ "difficulties", text = "There are three difficulties: Greenhorn, Scrapper and Warlord. On each challenge you will be confronted with ten monsters increasing in strength." },
		{ "levels", text = "There are three difficulties: Greenhorn, Scrapper and Warlord. On each challenge you will be confronted with ten monsters increasing in strength." },
		{ "difficulty", text = "There are three difficulties: Greenhorn, Scrapper and Warlord. On each challenge you will be confronted with ten monsters increasing in strength." },
		{ "greenhorn", text = "That is the easiest way in our arena. The {fee} is 1000 gold. We were setting this up for of our children to challenge some easy monsters and train them for the future." },
		{ "scrapper", text = "The most common difficulty for us. The {fee} is 5000 gold. So if you are experienced in fighting middle class monsters this is your challenge!" },
		{ "warlord", text = "Only the strongest among us will take this challenge. The {fee} is 10000 gold. If you pass that I promise you the respect of all citizens here. You will be a hero!" },
		{ "fee", text = "The fee is either 1000, 5000 or 10000 gold for one try. Remember that if you {die}, it is YOUR problem and you won't be able to get back to your corpse and your backpack." },
		{ "die", text = "It would be better not to die! In every pit there is an emergency exit, the portal to the south. If you die in a pit... well... your corpse and backpack are gone, so you enter the arena at your own risk." },
		{ "general", text = "Basically you pay me a {fee}, and you are sent into an arena with 10 different stages. If you succeed you will be rewarded accordingly." },
		{ "job", text = "My job is to explain about the rules and to get the fee from the competitors." },
		{ "mission", text = "Well I would rather call it an {Ultimate Challenge} than a mission." },
	},
})
