local farmine = include("quests/farmine")

local UNIVERSAL_TOOL = 10027

-- In all of its colours.
local PEDESTALS, PEDESTAL_PRICE = { 9063, 9064, 9065, 9066 }, 500

local function pedestals_of(player)
	local count = 0
	for _, kind in ipairs(PEDESTALS) do
		count = count + player:getItemCount(kind)
	end
	return count
end

npc("Telas", {
	job = "banker",
	outfit = { look = 133, head = 39, feet = 76, addons = 1 },
	shop = {
		{ "ancient stone", sell = 200 },
		{ "battle stone", sell = 290 },
		{ "broken gladiator shield", sell = 190 },
		{ "coal", sell = 20 },
		{ "crystal of balance", sell = 1000 },
		{ "crystal of focus", sell = 2000 },
		{ "crystal of power", sell = 3000 },
		{ "crystalline spikes", sell = 440 },
		{ "flintstone", sell = 800 },
		{ "gear crystal", sell = 200 },
		{ "gear wheel", sell = 500 },
		{ "huge chunk of crude iron", sell = 15000 },
		{ "magma clump", sell = 570 },
		{ "metal spike", sell = 320 },
		{ "piece of draconian steel", sell = 3000 },
		{ "piece of hell steel", sell = 500 },
		{ "piece of hellfire armor", sell = 550 },
		{ "piece of royal steel", sell = 10000 },
		{ "pulverized ore", sell = 400 },
		{ "shiny stone", sell = 500 },
		{ "stone nose", sell = 590 },
		{ "sulphurous stone", sell = 100 },
		{ "vein of ore", sell = 330 },
		{ "war crystal", sell = 460 },
	},
	messages = {
		greet = "Hello!",
	},
	answers = {
		-- He buys all of them at once, only from who asks. ASSUMED(15.40): his words.
		{
			"crystal pedestal",
			when = function(player)
				return pedestals_of(player) > 0
			end,
			text = function(player)
				local count = pedestals_of(player)
				return ("Do you want to sell %d crystal pedestal%s for %d gold?"):format(
					count, count > 1 and "s" or "", count * PEDESTAL_PRICE
				)
			end,
			yes = {
				text = "Here is your money.",
				action = function(player)
					local sold = 0
					for _, kind in ipairs(PEDESTALS) do
						local count = player:getItemCount(kind)
						if count > 0 and player:removeItem(kind, count) then
							sold = sold + count
						end
					end
					player:addMoney(sold * PEDESTAL_PRICE)
				end,
				reset = true,
			},
			no = "As you wish.",
		},
		{ "crystal pedestal", text = "You do not have any crystal pedestal with you." },
	},
}):answers(farmine.negotiation({
	name = "Telas",
	bribe = UNIVERSAL_TOOL,
	opens = "I have heard only little about this mine. I am a bit absorbed in my studies. But what does this mine have to do with me?",
	wins = {
		flatter = "Well, of course my worker golems are quite usefull and it might indeed be a good idea to see who they operate on realistic conditions. I will send some to farmine soon.",
		plea = "Well, if the situation is that desperate I think it is possible to send some of the golems to help the poor dwarfs out of their misery.",
		reason = "Well it sounds like a good idea to test my golems in some real environment. I think it is acceptable to send some of them to Farmine.",
	},
	fails = {
		threaten = "I don't think this kind of language is appropriate. It seems better to end this discussuion here and now.",
		impress = "Oh, come on. You obviously lack the scientific knowledge to back up what you are talking about. Sorry, I can't risk my reputation as scientist by sending probably malfunctioning golems to that mine.",
		bluff = "It's a bit insulting that you try to trick one of the smartest brains in the scientific comunity. I don't fall for it!",
		reason = "Oh no. My golems aren't yet in testing stage. There is no way I could risk them or the life of others by putting them under such a stress test too early.",
	},
	angry = "You are starting this discussion again? Why should I listen to you this time, do you have anything to convince me to let you even try?",
	again = "Oh how nice of you. I might have misjudged you. So let us return to this matter of worker golems. Do you have any better arguments this time?",
}))
