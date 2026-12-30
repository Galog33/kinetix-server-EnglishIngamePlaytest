local grimvale = include("quests/grimvale")
local feud, stage = grimvale.the_feud, grimvale.feud
local errands = include("quests/errands")

local GOBLIN_ZOMBIE = 33948

local function has_cask(player)
	for _, kind in ipairs({ grimvale.EMPTY_CASK, unpack(grimvale.CASKS) }) do
		if player:carries(kind) > 0 then
			return true
		end
	end
	return false
end

-- ASSUMED(15.40): all of his words.
npc("Rhargu", {
	outfit = { look = 1300, head = 57, body = 96, legs = 38, feet = 105 },
	messages = {
		greet = "Grrr... a human! You smell like... food. What do you want?",
		farewell = "Hehehe.",
	},
	answers = {
		feud.step({
			word = "curse", from = stage.FIND_RHARGU,
			says = "The curse? The others down here serve bones and call it strength. Rhargu doesn't. Rhargu could help you to burn that shrine. But Rhargu is hungry! Will you bring food?",
			yes = {
				reset = true,
				text = {
					"Good! A haunch of boar. A hydra egg, but hard-boiled, there is a campfire not far from here. Five lion's manes, for the taste. ...",
					"And five cave rats, salted! Catch them with a net, put salt on them and stuff them into this cask. Ask me about the {curse} again when you have everything.",
				},
				action = feud.moves({
					to = stage.FOOD,
					run = function(player) player:hand(grimvale.EMPTY_CASK) end,
				}),
			},
			no = "Then go away, or Rhargu eats you.",
		}),
		{
			"curse", when = function(player)
				return feud.at(player:own()) == stage.FOOD and errands.carries(player, grimvale.FOOD)
			end,
			reset = true,
			text = {
				"All of it! Rhargu will have a feast! Here, take this torch and burn the skulls on the pile of stones. ...",
				"And this cask is for you. Rhargu had a goblin zombie to eat, but it was too old. Hehehe.",
			},
			action = function(player)
				errands.take(player, grimvale.FOOD)
				player = player:own()
				grimvale.set(player, "Feud", stage.BURN)
				player:hand(grimvale.TORCH)
				player:hand(GOBLIN_ZOMBIE)
			end,
		},
		feud.step({
			word = "cask", from = stage.FOOD,
			when = function(player) return not has_cask(player) end,
			run = function(player) player:hand(grimvale.EMPTY_CASK) end,
			says = "You lost the cask? Did you eat the rats yourself? Here is another one.",
		}),
		feud.step({
			word = "curse", from = stage.FOOD, also = { "food" },
			says = "Rhargu is still hungry! A haunch of boar, a hard-boiled hydra egg, five lion's manes and a {cask} with five salted cave rats.",
		}),
		feud.step({
			word = "lost torch", from = { stage.BURN, stage.BLESS },
			when = function(player) return player:carries(grimvale.TORCH) == 0 and player:carries(grimvale.BLESSED_TORCH) == 0 end,
			run = function(player) player:hand(grimvale.TORCH) end,
			says = "How can you lose a burning torch? Here, take another one.",
		}),
		feud.step({ word = "curse", from = { stage.BURN, stage.BLESS }, says = "Burn that shrine! And don't lose the torch." }),
		{ "curse", text = "Curse? Rhargu likes to be what he is.", reset = true },
	},
})
