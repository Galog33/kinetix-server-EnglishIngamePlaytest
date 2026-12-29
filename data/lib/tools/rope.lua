-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Climbs out of a hole, or pulls up who or what is down one. The server does
-- it; where is said in items/digging.toml.
return function(use)
	return use.at ~= nil and use.player:use_rope(use.at)
end
