local roshamuul = include("quests/roshamuul")
local asked = {}

local function earned(player)
	return roshamuul.earned(player:own())
end

local function record(player)
	return roshamuul.record(player:own())
end

local function has_earned(player)
	return earned(player) > 0
end

local function most(player)
	return math.floor(record(player) / roshamuul.PRICE)
end

-- What was done and what it is worth.
local function tells_all(player)
	local own, told = player:own(), {}
	for _, deed in ipairs(roshamuul.deeds) do
		local count = roshamuul.count(own, deed.name)
		if count > 0 then
			told[#told + 1] = deed.told:format(count)
		end
	end
	return ("Alright, so you %s. That would equal %d of inquisition gold - BUT we are currently short of this valuable metal so... do you want me to add this amount to my {books} for now or {trade} it for something else."):format(table.concat(told, ", "), earned(player))
end

local books = {
	"book",
	text = function(player)
		return {
			("Of course, let's see. Hm, your recent endeavours would earn you %d of righteous inquisition gold. You have earned %d of gold in total. ..."):format(earned(player), record(player)),
			"Do you want me to add this amount to my books? This will reset your current records, too, however - so?",
		}
	end,
	yes = {
		reset = true,
		text = function(player)
			return {
				("Good. Registered as... %s... with... about %d of righteously earned inquisition gold added. There. Thanks for your help! ..."):format(player:getName(), earned(player)),
				"Good. Ask me any time in case you want to know your current {record}. If you have time, Remember you can also {trade} your earnings into some of these... probably far more valuable, ahem... cluster... things, yes.",
			}
		end,
		action = function(player)
			roshamuul.register(player:own())
		end,
	},
	no = "As you wish.",
}

local how_many = {
	{
		"%d+",
		when = function(player, found)
			local clusters = tonumber(found[1])
			asked[player:getId()] = clusters
			return clusters and clusters >= 1 and clusters <= most(player)
		end,
		text = function(player)
			return ("That will be %d inquisition gold for %d clusters. Shall I?"):format(asked[player:getId()] * roshamuul.PRICE, asked[player:getId()])
		end,
		yes = {
			reset = true,
			text = function(player)
				local given, reason = roshamuul.trade(player:own(), asked[player:getId()])
				if not given then
					return reason
				end
				return ("There you are. Now I register %d inquisition gold of yours in my book."):format(record(player))
			end,
		},
		no = "As you wish.",
	},
	{
		"%d+",
		text = function(player)
			return ("You do not have enough inquisition gold for that, so far you can ask for up to %d clusters."):format(most(player))
		end,
	},
}

local npcHandler = npc("Sandomo", {
	job = "trader",
	outfit = { look = 289, head = 38, body = 113, legs = 2, feet = 20, addons = 1 },
	trades = false,
	messages = {
		greet = "Hm. Greetings.",
		farewell = "Praise the gods, I bid you farewell.",
	},
})

npcHandler:answers({
	{
		"mission",
		text = {
			"First, you will help us rebuilding this wretched {bridge} we cannot cross. We need mortar and there are several types of monsters who try to keep us away from it. ...",
			"Then there is this enormous wall in the distance. Once we crossed the bridge, we will have to breach this monument. As I see it, you are working for the Inquisition now, I will hear no objection. You may even earn our gratitude.",
		},
		answers = {
			{
				"bridge",
				text = {
					"Our brother Mortis is constantly working on keeping the bridge intact. We tried some simple wood planks first but it didn't work out that... well. ...",
					"What we need is enough {mortar} to actually build a durable traverse. And we will need even more mortar to maintain it as it constantly gets attacked by vile critters.",
				},
				answers = {
					{
						"mortar", reset = true,
						text = {
							"We scouted some caves beneath the island which hold plenty of chalk to mix some good mortar. The entrances are not very far from here in fact. ...",
							"However, the entrances are somewhat... twisted. The entrance we had mapped to a certain cave one day, would lead to a completely different cave on the next. ...",
							"And even when emerging from one of the caves you never know where you are since its exits are just as deceptive. ...",
							"Once you gathered some chalk, you should also find gravel on the island. If you have a pick and a bucket, you should be able to collect enough fine gravel to mix some mortar. ...",
							"Do not forget to bring some buckets, if you are in short supply, brother Maun will hand some out to you - for a fee of course.",
						},
					},
				},
			},
		},
	},
	{
		"gratitude",
		text = "Oh, so you want a reward, hm? Well... let's see. What did you do for us - helping Mortis with his {repairs} and defended him?",
		answers = {
			{ "repairs", when = has_earned, text = tells_all, answers = { books } },
			{ "repairs", text = "Come back after you have done at least one of the tasks I talked you about.", reset = true },
		},
	},
	{
		"record", reset = true,
		text = function(player)
			local gold = record(player)
			return gold > 0 and ("You have %d inquisition gold registered in my book."):format(gold)
				or "I do not see inquisition gold registered in my book from you."
		end,
	},
	{
		"trade",
		when = function(player)
			return most(player) >= 1
		end,
		text = function(player)
			return ("Ah yes, you currently have %d of righteously earned inquisition gold in my book. %d inquisition gold equals one cluster. How many clusters do you want in exchange?"):format(record(player), roshamuul.PRICE)
		end,
		answers = how_many,
	},
	{
		"trade", reset = true,
		text = "You do not seem to have enough inquisition gold yet to trade for clusters, as it's registered in my book.",
	},
	{
		"bucket", also = { "supplies" }, reset = true,
		text = "Head to brother Maun if you are in need of basic supplies. He will help you - for a small fee.",
	},
	{
		"maun", reset = true,
		text = "Brother Maun is a valuable member of the Inquisition. He will help you out with supplies. Provided you can actually compensate of course.",
	},
})
