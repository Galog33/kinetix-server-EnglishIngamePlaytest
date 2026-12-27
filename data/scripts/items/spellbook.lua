-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spellbooks list the spells of who reads them.

-- One block for each level, from the lowest up.
local function list(spells, title, level)
	table.sort(spells, function(one, other)
		if one[level] == other[level] then
			return one.name < other.name
		end
		return one[level] < other[level]
	end)
	local lines, last = {}, nil
	for _, spell in ipairs(spells) do
		if spell[level] ~= last then
			last = spell[level]
			lines[#lines + 1] = (lines[1] and "\n" or "") .. title .. last
		end
		local mana = spell.manapercent > 0 and spell.manapercent .. "%" or spell.mana
		lines[#lines + 1] = ("  %s - %s : %s"):format(spell.words, spell.name, mana)
	end
	return table.concat(lines, "\n")
end

on.use({
	type = {
		3059, 6120, 8072, 8073, 8074, 8075, 8076, 8090, 11691, 14769, 16107, 20088, 20089, 20090, 21400, 22755, 25699,
		29431, 34153,
	},
	run = function(use)
		local by_level, by_magic = {}, {}
		for _, spell in ipairs(use.player:spells()) do
			if spell.level > 0 then
				by_level[#by_level + 1] = spell
			elseif spell.mlevel > 0 then
				by_magic[#by_magic + 1] = spell
			end
		end
		local text = list(by_level, "Spells for Level ", "level")
			.. "\n\n" .. list(by_magic, "Spells for Magic Level ", "mlevel")
		use.player:show_text(use.item:type(), text)
	end,
})
