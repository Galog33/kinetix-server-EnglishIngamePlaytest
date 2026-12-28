-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the NPCs of Rookgaard answer to "hint": one after the other, and then
-- from the first again. An answer uses it with `run = StdModule.rookgaardHints`.
local hints = {
	"If you don't know the meaning of an icon on the right side, move the mouse cursor on it and wait a moment.",
	"Send private messages to other players by right-clicking on the player or the player's name and select 'Message to ....'. You can also open a 'private message channel' and type in the name of the player.",
	"Use the shortcuts 'SHIFT' to look, 'CTRL' for use and 'ALT' for attack when clicking on an object or player.",
	"If you already know where you want to go, click on the automap and your character will walk there automatically if the location is reachable and not too far away.",
	"To open or close skills, battle or VIP list, click on the corresponding button to the right.",
	"'Capacity' restricts the amount of things you can carry with you. It raises with each level.",
	"Always have a look on your health bar. If you see that you do not regenerate health points anymore, eat something.",
	"Always eat as much food as possible. This way, you'll regenerate health points for a longer period of time.",
	"After you have killed a monster, you have 10 seconds in which the corpse is not movable and no one else but you can loot it.",
	"Be careful when you approach three or more monsters because you only can block the attacks of two. In such a situation even a few rats can do severe damage or even kill you.",
	"There are many ways to gather food. Many creatures drop food but you can also pick blueberries or bake your own bread. If you have a fishing rod and worms in your inventory, you can also try to catch a fish.",
	"Dying hurts! Better run away than risk your life. You are going to lose experience and skill points when you die.",
	"When you switch to 'Offensive Fighting', you deal out more damage but you also get hurt more easily.",
	"When you are on low health and need to run away from a monster, switch to 'Defensive Fighting' and the monster will hit you less severely.",
	"Many creatures try to run away from you. Select 'Chase Opponent' to follow them.",
	"The deeper you enter a dungeon, the more dangerous it will be. Approach every dungeon with utmost care or an unexpected creature might kill you. This will result in losing experience and skill points.",
	"Due to the perspective, some objects in Tibia are not located at the spot they seem to appear (ladders, windows, lamps). Try clicking on the floor tile the object would lie on.",
	"If you want to trade an item with another player, right-click on the item and select 'Trade with ...', then click on the player with whom you want to trade.",
	"Stairs, ladders and dungeon entrances are marked as yellow dots on the automap.",
	"You can get food by killing animals or monsters. You can also pick blueberries or bake your own bread. If you are too lazy or own too much money, you can also buy food.",
	"Quest containers can be recognised easily. They don't open up regularly but display a message 'You have found ....'. They can only be opened once.",
	"Better run away than risk to die. You'll lose experience and skill points each time you die.",
	"You can form a party by right-clicking on a player and selecting 'Invite to Party'. The party leader can also enable 'Shared Experience' by right-clicking on him- or herself.",
	"You can assign spells, the use of items, or random text to 'hotkeys'. You find them under 'Options'.",
	"You can also follow other players. Just right-click on the player and select 'Follow'.",
	"You can found a party with your friends by right-clicking on a player and selecting 'Invite to Party'. If you are invited to a party, right-click on yourself and select 'Join Party'.",
	"Only found parties with people you trust. You can attack people in your party without getting a skull. This is helpful for training your skills, but can be abused to kill people without having to fear negative consequences.",
	"The leader of a party has the option to distribute gathered experience among all players in the party. If you are the leader, right-click on yourself and select 'Enable Shared Experience'.",
	"There is nothing more I can tell you. If you are still in need of some {hints}, I can repeat them for you.",
}

function StdModule.rookgaardHints(npc, player, _, _, told)
	local handler = told.npcHandler
	if not handler:checkInteraction(npc, player) then
		return false
	end
	-- Kept from -1, as nothing was heard before the first.
	local heard = player:getStorageValue(Storage.RookgaardHints) + 1
	if not hints[heard + 1] then
		heard = 0
	end
	handler:say(hints[heard + 1], npc, player)
	player:setStorageValue(Storage.RookgaardHints, hints[heard + 2] and heard or -1)
	return true
end
