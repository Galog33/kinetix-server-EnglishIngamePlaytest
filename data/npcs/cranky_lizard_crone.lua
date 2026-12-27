-- Messages
local newaddon = "Here you are, enjoy your brand new addon!"
local noItems = "You do not have all the required items."
local already = "It seems you already have this addon, don't you try to mock me son!"

local npcHandler = npc("Cranky Lizard Crone", {
	job = "trader",
	outfit = { look = 339 },
	answers = {
		-- WAYFARER END --
		{ "addons", text = "I can offer you first & second addons of the following outfit: {Wayfarer}." },
		{ "storage", text = "Ask about {first addon} or {second addon}." },
		{ "outfit", text = "Ask about {first addon} or {second addon}." },
		{ "mission", text = "Ask about {first addon} or {second addon}." },
		{ "help", text = "llected all the required pieces, say 'yes' and voila - you got yourself an addon!" },
	},
})

--WAYFARER START --
function WayfarerFirst(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	if not player then
		return
	end

	if player:isPremium() then
		if player:getStorageValue(Storage.WayfarerOutfit) < 1 then
			if player:getItemCount(11701) > 0 then
				if player:removeItem(11701, 1) then
					npcHandler:say(newaddon, npc, creature)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
					player:addOutfitAddon(366, 1)
					player:addOutfitAddon(367, 1)
					player:setStorageValue(Storage.WayfarerOutfit, 1)
				end
			else
				npcHandler:say(noItems, npc, creature)
			end
		else
			npcHandler:say(already, npc, creature)
		end
	end
end

function WayfarerSecond(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	if not player then
		return
	end

	if player:isPremium() then
		if player:getStorageValue(Storage.WayfarerOutfit + 1) < 1 then
			if player:getItemCount(11700) > 0 then
				if player:removeItem(11700, 1) then
					npcHandler:say(newaddon, npc, creature)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
					player:addOutfitAddon(366, 2)
					player:addOutfitAddon(367, 2)
					player:setStorageValue(Storage.WayfarerOutfit + 1, 1)
				end
			else
				npcHandler:say(noItems, npc, creature)
			end
		else
			npcHandler:say(already, npc, creature)
		end
	end
end

npcHandler:answers({
	{
		"first addon",
		text = "To achieve the first storage addon you need to give me the Old Cape. Do you have them with you?",
		yes = { run = WayfarerFirst },
		no = "Alright then. Come back when you got all neccessary items.",
	},
	{
		"second addon",
		text = "To achieve the second storage addon you need to give me the Sedge Hat. Do you have them with you?",
		yes = { run = WayfarerSecond },
		no = "Alright then. Come back when you got all neccessary items.",
	},
})
