-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The poison poured in the caldrons weakens the cobras for a while.
local WEAK_UNTIL = 30056

function Monster:handleCobraOnSpawn()
	if Game.getStorageValue(WEAK_UNTIL) >= os.time() then
		self:setHealth(self:getMaxHealth() * 0.75)
		self:getPosition():sendMagicEffect(CONST_ME_GREEN_RINGS)
	end
end
