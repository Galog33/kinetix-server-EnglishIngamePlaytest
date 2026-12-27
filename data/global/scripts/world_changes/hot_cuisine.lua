-- Hot Cuisine: Jean Pierre only stays west of the fortress of the blue djinns in August.
--
-- An event begins, and ends, as the server starts.
local is_on = Game.hasEvent("Hot Cuisine")
local startup = GlobalEvent("HotCuisineStartup")
function startup.onStartup()
	if is_on then
		WorldQuest.placeNpc("Jean Pierre", Position(33066, 32530, 6))
	end
	return true
end
startup:register()
