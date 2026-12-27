-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Takes the empty parcels that gifts of the store came in out of the inbox.
local PARCEL, PLACES = 3504, 10

local function empty_parcels(container, found)
	for _, item in ipairs(container:contents() or {}) do
		if item:type() == PARCEL and item:free_places() == PLACES then
			found[#found + 1] = item
		else
			empty_parcels(item, found)
		end
	end
	return found
end

on.login(function(player)
	local inbox = player:store_inbox()
	local parcels = inbox and empty_parcels(inbox, {}) or {}
	for _, parcel in ipairs(parcels) do
		parcel:remove()
	end
	if #parcels > 0 then
		player:message(("%d empty parcel%s removed from your store inbox!"):format(#parcels, #parcels == 1 and " was" or "s were"))
	end
end)
