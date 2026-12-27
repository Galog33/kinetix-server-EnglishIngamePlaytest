-- New Year.
-- From the wiki: Ned Nobel sells fireworks rockets northeast of the entrance of Ab'Dendriel.
-- An event begins, and ends, as the server starts.
local is_on = Game.hasEvent("New Year")
local position = Position(32652, 31700, 7)

local startup = GlobalEvent("NewYearStartup")
function startup.onStartup()
	if is_on then
		local npc = Game.createNpc("Ned Nobel", position)
		if npc then
			npc:setMasterPos(npc:getPosition())
		else
			logger.warn("[NewYear] could not create Ned Nobel at {}", position)
		end
	end
	return true
end
startup:register()
