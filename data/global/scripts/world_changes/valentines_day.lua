-- Valentine's Day: Valentina sells her presents in Greenshore on February 14 only.
--
-- An event begins, and ends, as the server starts.
local is_on = Game.hasEvent("Valentine's Day")
local startup = GlobalEvent("ValentinesDayStartup")
function startup.onStartup()
	if is_on then
		WorldQuest.placeNpc("Valentina", Position(32271, 32052, 7))
	end
	return true
end
startup:register()
