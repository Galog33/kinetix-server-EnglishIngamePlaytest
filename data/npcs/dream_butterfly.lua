local dreams = include("quests/upper_roshamuul")
local PAN = 20048

-- A task, as it stands: `offer` to take it and, once done, `ask` and `thanks`.
-- ASSUMED(15.40): the words of the offers, of who is not done and of who has to
-- wait; players wrote down only the rest.
local function task(rows, word, name, given)
	rows[#rows + 1] = {
		word,
		when = function(player) return dreams.is_done(player:own(), name) end,
		text = given.ask or given.thanks,
		reset = not given.ask,
		action = not given.ask and function(player) dreams.report(player:own(), name) end or nil,
		yes = given.ask and {
			text = given.thanks, reset = true,
			action = function(player) dreams.report(player:own(), name) end,
		} or nil,
		no = given.ask and { text = "Lost, lost, lost...", reset = true } or nil,
	}
	rows[#rows + 1] = {
		word, reset = true,
		when = function(player) return dreams.is_on(player:own(), name) end,
		text = function(player)
			return ("Not yet, not yet! %d of %d, and more to go, to go!"):format(
				dreams.done(player:own(), name), dreams.tasks[name].amount)
		end,
	}
	if given.waits then
		rows[#rows + 1] = {
			word, text = given.waits, reset = true,
			when = function(player) return dreams.get(player:own(), name) == dreams.REPORTED end,
		}
	end
	rows[#rows + 1] = {
		word, text = "Rest, rest, for now it is quiet. Come again later, later!", reset = true,
		when = function(player) return dreams.rests(player:own(), name) end,
	}
	rows[#rows + 1] = {
		word, text = given.offer,
		yes = {
			text = given.taken, reset = true,
			action = function(player)
				dreams.set(player:own(), name, dreams.ON)
				if given.also then
					given.also(player:own())
				end
			end,
		},
		no = { text = "Lost, lost, lost...", reset = true },
	}
end

local rows = {
	{
		"help", also = { "mission", "task" },
		text = "Oh, many things, many, many! Bad dreams to {soothe}, broken dreams to {mend}, or cleanse the land from {horrors} and {fears}. Choose, choose!",
	},
}

local POND = "Go to the southernmost here pond, use it to look beyond... take from the chest the essence and be blest!"
local TAR = "Go to the lake of tar, of tar! Up the stairs, among the books, your reward waits, it waits!"

task(rows, "horrors", "Horrors", {
	offer = "Retching horrors, they crawl, they sprawl! Will you end a hundred, a hundred of them?",
	taken = "Go, go! End them, one and all!",
	ask = "You went to kill the horrors, horrors? Let's see, let's see, hee, hee!",
	thanks = "Oh, we are thrilled, they are chilled, many killed! You can have their distilled quintessence as our thanks, many thanks!",
})
task(rows, "fears", "Fears", {
	offer = "Choking fears, they are near, too near! Will you end five hundred, five hundred of them?",
	taken = "Go, go! Face them, do not fear, not fear!",
	ask = "You killed the fierce fear, I hear?",
	thanks = "Ah, ah! The land can breathe easier. See their essence now restored - take it from us as reward, build a hoard, never grow bored!",
})
task(rows, "mend", "Mend", {
	offer = "Dreams, broken, scattered! Find them, bring them to the mouths of the faces in the ground, and free three, three of our brethren. Will you {mend} them?",
	taken = "Seek, seek in all that glimmers, and in the horrors, too!",
	thanks = "Some brethren free, I thank thee! Nightmares, too, oh phoo, oh phoo. Oh well. " .. POND,
	waits = POND,
})
task(rows, "soothe", "Soothe", {
	offer = "Bad dreams, astir, awhirr; they need your song, your song again. Will you {soothe} them?",
	taken = {
		"First take this and go to the river up high, up high in the mountains, wash out the sand, the dream sand ...",
		"Then go find a sneeze blossom that sings, sings a tune. ...",
		"Learn it to soothe a handful of bad dreams, dreams, and blow, blow the dream sand in their eyes!",
	},
	also = function(player) player:hand(PAN) end,
	thanks = "They sleep, they sleep, so deep, so deep! " .. TAR, -- ASSUMED(15.40): the words
	waits = TAR,
})

npc("Dream Butterfly", {
	outfit = { look = 589 },
	says = {
		"Soothe, mend, dance, defend; ah, horror and fear, too near, too near.",
		"Whirring, whirling, meandering, lost, lost, lost...",
	},
	messages = { greet = "Hello, stranger, stranger, stranger..." },
	answers = rows,
})
