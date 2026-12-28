-- The fights that count for the taints of Bakragore
for name, position in pairs({
	bakragore = Position(33044, 32394, 15),
	chagorz = Position(33044, 32361, 15),
	ichgahal = Position(33008, 32333, 15),
	murcion = Position(33009, 32362, 15),
	vemiath = Position(33044, 32332, 15),
}) do
	Game.onBossFight(name, function(_, players)
		RottenBlood.startFight(name, position, players)
	end)
end
