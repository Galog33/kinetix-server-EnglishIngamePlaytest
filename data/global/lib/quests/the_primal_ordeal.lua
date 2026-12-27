-- A weaker one of a kind, which gives nothing: what the Primal Menace calls.
function RegisterPrimalPackBeast(name, template)
	local beast = table.copy(template)
	beast.name = "Primal Pack Beast"
	beast.description = "a primal pack beast"
	beast.health = math.floor(beast.health * 0.7 + 0.5)
	beast.experience, beast.loot, beast.bestiary, beast.corpse = nil, nil, nil, nil
	monster(name .. " (Primal)", beast)
end
