local emperor = include("quests/emperor")

npc("Lizard Tunnel Guard", {
	job = "trader",
	outfit = { look = 338 },
	still = true,
}):setCallback(CALLBACK_GREET, function(_, creature)
	-- Whoever speaks here gives themselves away.
	local player = Player(creature):own()
	if emperor.at(player) >= 2 then
		emperor.caught(player)
		return false
	end
	return true
end)
