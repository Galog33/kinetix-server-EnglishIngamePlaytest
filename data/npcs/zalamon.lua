local emperor = include("quests/emperor")
local revolution = include("quests/storyline").new("U8_54.ChildrenOfTheRevolution.")

local TACTICAL_MAP, TOME_OF_KNOWLEDGE, SERPENT_CREST = 637, 10217, 10199
local NAIL, WOOD, NAILS = 953, 5901, 3

-- What he draws on the map of the player.
local FLAG, HERE, DOT = 5, 4, 3

local function mark_the_temple(player)
	player:mark_map(Position(33177, 31193, 7), FLAG, "Temple of Equilibrium")
end

local function mark_the_village(player)
	player:mark_map(Position(33235, 31177, 7), HERE, "entrance of the camp")
	player:mark_map(Position(33257, 31172, 7), DOT, "building 1 which you have to spy")
	player:mark_map(Position(33227, 31163, 7), DOT, "building 2 which you have to spy")
	player:mark_map(Position(33230, 31156, 7), DOT, "building 3 which you have to spy")
end

local function has_spied(player)
	for building = 1, 3 do
		if revolution.get(player, "SpyBuilding0" .. building) ~= 1 then
			return false
		end
	end
	return true
end

local function has_the_materials(player)
	player = player:own()
	return player:carries(NAIL) >= NAILS and player:carries(WOOD) >= 1
end

local function builds_a_crate(player)
	player = player:own()
	if player:exchange({ carried = { { NAIL, NAILS }, { WOOD, 1 } }, gives = { { emperor.CRATE, 1 } } }) then
		if emperor.at(player) == 1 then
			emperor.set(player, { Questline = 2, Mission01 = 2 })
		end
		emperor.mark_the_tunnel(player)
	end
end

local function brings(kind)
	return function(player) return player:own():carries(kind) > 0 end
end

local zalamon = npc("Zalamon", {
	job = "sailor",
	outfit = { look = 115 },
	messages = {
		greet = "Not many travellerzz zzezze dayzz. I hope you bring good newzz.",
	},
})

zalamon:answers({
	------------------------------------------ Children of the Revolution
	revolution.step({
		from = 0,
		says = {
			"Zzo you are offering your help to a lizzard? Hmm, unuzzual. I don't know if I can fully truzzt you yet. ...",
			"You'll have to work to earn my truzzt. Are you zzure you want to offer me your help?",
		},
		yes = {
			text = {
				"Zzen indeed, I have a tazzk for you. Lizzten carefully and you might even learn zzomezzing. A wizze being hearzz one zzing and underzztandzz ten. ...",
				"Zze mountainzz to zze norzz are overrun by corrupted lizzardzz. ...",
				"Beyond zzem, you'll find a lush valley, zze Muggy Plainzz. Find out about zzeir planzz, zzeir tacticzz. Zze lizzardzz' art of war izz characterizzed by dizzguizze and zzecrezzy. ...",
				"A traveller told me about a barricaded zzettlement zzey ezztablished. It'zz a weak and in all zzeir arroganzze, poorly guarded outpozzt beyond zze mountainzz. ...",
				"If you can find any documentzz about zzeir zztrategiezz, zze rezzizztanzze will be very grateful. ...",
				"Are you interezzted, palezzkin?",
			},
			yes = {
				text = "Be warned. Zze mountain pazzezz have been dezzerted for zzeveral weekzz now. No one made it acrozz and I fear you won't meet a zzingle friendly zzoul up zzere.",
				reset = true,
				action = revolution.moves({ to = 1, sets = { Mission00 = 1 } }),
			},
		},
	}),
	revolution.step({
		from = 2,
		says = "What newzz do you bring? Did you find any cluezz about zzeir whereaboutzz?",
		yes = {
			text = "Exzztraordinary. We are mozzt fortunate to have zzezze documentzz in our handzz now. Zzizz would zzertainly help me to build an effective rezzizztanzze. Will you give zzem to me?",
			answers = {
				{
					"yes",
					text = {
						"Aaah, zzezze look zzertainly interezzting. Zzezze manuzzcriptzz show uzz zzeveral locationzz of zze enemy troopzz. ...",
						"I'm imprezzed, zzoftzzkin. Maybe you can be of zzome more help.",
					},
					reset = true,
					when = brings(TACTICAL_MAP),
					action = function(player)
						player:own():take(TACTICAL_MAP, 1)
						revolution.set(player:own(), { Questline = 3, Mission00 = 2 })
					end,
				},
			},
		},
	}),
	revolution.step({
		from = 3,
		says = {
			"Zzurely you have zzeen zze black pondzz and puddlezz all over zze mountain pazz, palezzkin. It izz zze corruption zzat pervadezz zze landzz. It would be wizze not to drink or tazzte from zzem. ...",
			"It zzoakzz zze land, itzz people and even zze air itzzelf. But zzere are zztill zzpotzz not tainted by zze darknezz. ...",
			"A temple, norzzwezzt of zze barricaded outpozzt wizztood zze evil influenzze. However, I lozzt contact to itzz inhabitantzz when zze lizzardzz tightened zzeir grip. ...",
			"No one made it zzrough zze mountainzz for quite zzome time now - exzzept you. Maybe you can find out what happened zzere?",
		},
		yes = {
			text = "I've marked itzz location on your map. Go and find out what happened zzere. In zze pazzt it wazz known azz zze Temple of Equilibrium.",
			reset = true,
			action = revolution.moves({ to = 4, sets = { Mission01 = 1 }, run = mark_the_temple }),
		},
	}),
	revolution.step({ from = 5, says = {
		"Zzo you found zze temple... lozzt you zzay. It wazz our lazzt remaining bazztion of hope for help from wizzin zze plainzz. ...",
		"Zzat meanzz zze plainzz are now in zze handzz of zze emperor and hizz army. I'm afraid zzat even zze great gate izz zzealed and zze landzz beyond it tainted azz well. ...",
		"Dark timezz, and I fear we know nozzing about our enemy yet.",
	}, to = 6, sets = { Mission01 = 3 } }),
	revolution.step({
		from = 6,
		says = {
			"Large partzz of zze empire are tainted. I zzee now zzat zzere izz almozzt nozzing left of our onzze zzo zztrong zzivilizzation. But I zztill don't know which danger our enemy really pozzezz. ...",
			"Zzere uzzed to be a remote and quiet zzettlement in zze middle of zze valley. If it hazz not been dezztroyed by zze corruption, I'm zzure zze army of zze emperor will have confizzcated it to gazzer rezzourzzezz. ...",
			"If you can get inzzide zze village, find out anyzzing you can about zzeir zzituation. Zze clever hawk hidezz itzz clawzz. ...",
			"I'm mozzt interezzted in zzeir weaponzz, food and zze zztrengzz of zzeir forzzezz. ...",
			"Are you prepared for zzizz mizzion?",
		},
		yes = {
			text = {
				"I'll mark zze entranzze to Chaochai on your map. ...",
				"Conzzentrate on one location at a time. Zze one who chazzezz after two harezz, won't catch even one.",
			},
			reset = true,
			action = revolution.moves({ to = 7, sets = { Mission02 = 1 }, run = mark_the_village }),
		},
	}),
	revolution.step({ from = 7, when = has_spied, says = {
		"Zzizz izz mozzt unfortunate. Zzo many warriorzz? Large amountzz of food? And how many weaponzz did you zzay? I zzee, hmm. ...",
		"Direct confrontation izz futile. We'll have to find ozzer wayzz to approach zze emperor and hizz army.",
	}, to = 8, sets = { Mission02 = 5 } }),
	revolution.step({
		from = 8,
		says = {
			"Your lazzt excurzzion revealed a terrifying truzz. Zze enemy'zz forzzezz are overwhelming, zzeir zztrengzz probably unrivaled. We cannot attack an army of zzizz zzize unlezz - unlezz we zzin out zzeir rankzz a little. ...",
			"A zzingle individual can be azz zztrong azz an army if he zztrikezz zze army azz a whole. ...",
			"Are you ready for your nexzzt tazzk?",
		},
		yes = {
			text = {
				"Not far to zze eazzt of zze village, you'll find rizze fieldzz. Zzey uzze zzem to rezztore zzeir food suppliezz. ...",
				"In zze zztorage accrozz zzizz room, you'll find a zzpecial poizzon which will zzignificantly weaken zzem if uzzed on zze water and zzoil zze rizze growzz in. ...",
				"Are you fully prepared for zzizz?",
			},
			yes = {
				text = {
					"Good. Zze fieldzz should be not far from Xiachai in zze eazzt. Go to zze top terrazze and mix zze poizzon wizz zze water. ...",
					"{Poizzon} izz often uzzed by cowardzz, yet it grantzz great power to zze opprezzed.",
				},
				reset = true,
				action = revolution.moves({ to = 9, sets = { Mission03 = 1 } }),
			},
		},
	}),
	revolution.step({ from = 9, word = "poison", also = { "poizzon" }, says = "Zze emperor of zze dragonzz hazz tranzzformed himzzelf into an undead creature to lazzt for all eternity, to cheat deazz. Hizz corruption flowzz to zzozze he bound, and from zzem to zzozze zzey bound, and from zzem into zze land." }),
	revolution.step({ from = 11, says = {
		"You accomplished an important tazzk in breaking zze defenzze of zze emperor. Not everyzzing might be lozzt yet. ...",
		"I've got anozzer mizzion for you which will be even more dangerouzz zzan zze lazzt one. Return to me when you're ready.",
	}, to = 12, sets = { Mission03 = 3 } }),
	revolution.step({
		from = 12,
		says = {
			"Wizz zze enemy'zz forzzezz weakened like zzizz, we will be able to zzneak pazzt zze defenzze and furzzer inzzpect zze norzz. You should travel to zze mountain range furzzer eazzt of zze village. ...",
			"Zze old route to zze gate hazz been taken by darknezz. You'll have to find ozzer wayzz. Are you up to zzizz, palezzkin?",
		},
		yes = {
			text = {
				"Perhapzz you can find a way to enter zze norzz of zze valley and find a pazzage to zze great gate itzzelf. Zzearch any templezz or zzettlementzz you come accrozz for hidden pazzagezz. ...",
				"I wish for a zzafe return wizz good newzz.",
			},
			reset = true,
			action = revolution.moves({
				to = 13,
				run = function(player)
					if revolution.get(player, "Mission04") <= 1 then
						revolution.set(player, { Mission04 = 1 })
					end
				end,
			}),
		},
	}),
	{
		"symbols",
		text = {
			"Mh, zze zzymbolzz of zze chamber you dezzcribe are very common in our culture, palezzkin. You should have come accrozz zzem in many a plazze already. ...",
			"Zze zzymbolzz zzeem to be arranged in zzome way you zzay? Were zzere any notizzeable devizzezz? Zzwitchezz or leverzz?",
		},
		when = function(player) return revolution.get(player:own(), "StrangeSymbols") == 1 end,
		yes = {
			text = {
				"Interezzting. It'zz a riddle, zzoftzzkin. Zzuch gamezz are very popular in our culture. I believe zze leverzz will alter zze arrangement. ...",
				"Not too far from zze lever, zzere muzzt be a hint of zzome zzort. An image of how zze zzymbolzz muzzt be arranged. Zzurely zze mechanizzm will trigger a zzecret pazzage, maybe a moving wall or a portal. ...",
				"Zzizz should be our pazz to zze great gate. Head to zze zztorage onzze again. Zzere should be zzome extra greazzy oil which should work wizz zzuch a large mechanizzm. Zze leverzz should zzen be movable again.",
			},
			reset = true,
			action = revolution.moves({ sets = { StrangeSymbols = 2, Mission04 = 3 } }),
		},
	},
	revolution.step({
		from = 17,
		says = {
			"You have zzolved zze riddle? Imprezzive, palezzkin. Zze humming you hear in zze chamber mozzt zzertainly comezz from a magic portal zzomewhere in zze temple. ...",
			"Have you zzearched zze ozzer chamberzz for any magical devizzezz or portalzz?",
		},
		yes = {
			text = {
				"Zzen zzizz izz zze way which will lead you to zze great gate. ...",
				"By zze way, before I forget it - zzinzze you are zzkilled in zzolving riddlezz, maybe you can make uzze of zzizz old tome I've found? It containzz ancient knowledge and truly izz a tezztament of our culture, treat it wizz care. ...",
				"I may alzzo have anozzer mizzion for you if you are interezzted.",
			},
			reset = true,
			action = revolution.moves({
				to = 18,
				sets = { Mission04 = 6 },
				run = function(player) player:hand(TOME_OF_KNOWLEDGE, 1) end,
			}),
		},
	}),
	revolution.step({
		from = 18,
		says = {
			"If I'm correct, zze portal in zze chamber beyond zze mechanizzm will lead you to zze great gate. It izz perfectly pozzible, however, zzat you will not be tranzzported directly into zze area. ...",
			"You will razzer be brought to a plazze clozze by your goal. Where exzzactly, I cannot zzay. ...",
			"Take all your courage and walk zze pazz zzrough zze portal. At leazzt TRY it - after all, I didn't make you my pupil for nozzing, Kohei. Are you prepared?",
		},
		yes = {
			text = {
				"You did well on your quezzt zzo far. I hope you will reach zze great gate in time. If we are lucky, it will zztill be open. ...",
				"If not, it will already be overrun by enemy zzoldierzz. Direct confrontation will be inevitable in zzat cazze, palezzkin. Now clear your mind and approach zze portal.",
			},
			reset = true,
			action = revolution.moves({ to = 19, sets = { Mission05 = 1, teleportAccess = 1 } }),
		},
	}),
	revolution.step({
		from = 20,
		says = {
			"Too clozze, far too clozze. I felt a huge impact not long after you left. Zze war machinery of zze emperor muzzt finally have been zztarted. ...",
			"I focuzzed and could only hope zzat I would reach you before everyzzing wazz too late. If I hadn't been able to tranzzport you here, our cauzze would have been lozzt. ...",
			"I'm afraid we cannot continue zzizz fight here today. Zze rezzizztanzze izz zztill fragile. I'm afraid, zzere izz zztill much left to do. We'll have to prepare for war. ...",
			"You've helped uzz a great deal during zzezze dark hourzz, I've got zzomezzing for you my friend. Pleazze, take zzizz zzerpent crezzt azz a zzign of my deep rezzpect. ...",
			"Rezzt for now, you will need it - you have earned it.",
		},
		to = 21,
		sets = { Mission05 = 3 },
		run = function(player)
			player:hand(SERPENT_CREST, 1)
			player:gain_experience(10000)
		end,
	}),

	------------------------------------------------ Wrath of the Emperor
	emperor.step({
		from = 0,
		when = function(player) return revolution.at(player) == 21 end,
		says = {
			"Zze attackzz have weakened our enemy zzignificantly. Yet, your quezzt continuezz. Bezzidezz zzome tazzkzz you could take, zze zzreat of zze emperor izz zztill hanging over our headzz like a rain cloud. ...",
			"Zzo, are you indeed willing to continue zze fight for our cauzze?",
		},
		yes = {
			text = {
				"You continue to imprezz, zzoftzzkin. ...",
				"A contact of zze rezzizztanzze izz located furzzer in zze norzz of Zao. ...",
				"Zze emperor will drag hizz forzzezz to zze great gate now to bolzzter hizz defenzze. Zzinzze we attacked zze gate directly, he will not expect uzz taking a completely different route to reach zze norzzern territoriezz. ...",
				"I azzume you are already geared up and ready to conquer zze norzz?",
			},
			yes = {
				text = {
					"Your determination izz highly appreciated. To zzneak pazzt zze eyezz of zze enemy, you will have to uzze a diverzzion. Zzere are zzeveral old tunnelzz beneazz zze zzoil of Zzao. ...",
					"One of zzem izz uzzed azz a maintenanzze connection by enemy lizardzz. To enter it, you will have to uzze a dizzguizze. Zzomezzing like a crate perhapzz. ...",
					"Mh, if you can find zzome nailzz - 3 should be enough - and 1 piezze of wood, I should be able to create an appropriate cazzing. Return to me if you found zze itemzz and we will talk about zze next zztep.",
				},
				reset = true,
				action = emperor.moves({ to = 1, sets = { Mission01 = 1 } }),
			},
		},
	}),
	-- Also for who lost the crate on the way.
	emperor.step({
		from = { 1, 2 },
		says = "Ah you have returned. I azzume you already found zzome itemzz to build a proper dizzguizze?",
		yes = {
			text = {
				"Very good, I am confident zzizz will zzuffizze. Now I can build and mark a {crate} large enough for you to fit in - while zztill being able to breazze of courzze - and I will mark it in our tongue zzo it will look lezz zzuzzpizziouzz. ...",
				"Wizz zzeir eyezz towardzz zze gate, your chanzzezz to zzlip zzrough have never been better. I will keep zze zzpare materialzz here wizz me, we can alwayzz build a new one if you need to.",
			},
			answers = {
				{
					"crate",
					text = "Ah I zzee. You are ready for your mizzion and waiting for me to create and mark zze crate?",
					answers = {
						{ "yes", text = {
							"Alright. Let uzz create a crate. Hm. Let me zzee. ...",
							"Good. Zzat will do. ...",
							"Zze maintenanzze tunnelzz are in zze eazzt of zze plainzz, near ze coazt. Here, I will mark zzem on your map. ...",
							"Uzze zze dizzguizze wizzely, try to hide in zze dark and avoid being zzeen at all cozzt. ...",
							"Onzze you have reached zze norzz, you can find zze rezzizztanzze hideout at zze ozzer zzpot I marked on your map. Now hurry.",
						}, reset = true, when = has_the_materials, action = builds_a_crate },
						{ "yes", text = "Mh, if you can find zzome nailzz - 3 should be enough - and 1 piezze of wood, I should be able to create an appropriate cazzing.", reset = true },
					},
				},
			},
		},
	}),
	emperor.step({
		from = 6,
		says = {
			"You ezztablished zze connection to zze hideout, good. But zzizz izz no time to rezzt. Your new tazzk will be quite different. ...",
			"Zze gardenzz are plagued by a creature. Zze former keeper of zzizz garden became an abomination of madnezz zzat needzz to be zztopped. ...",
			"He hidezz deep underground and it will be dangerouzz to challenge him in hizz lair but I am willing to rizzk it. ...",
			"Find him, dezztroy him, bring me hizz - I uhm, mean it izz utterly nezzezzary for you to deliver me a proof of hizz deazz. ...",
			"Now go - what are you waiting for, zzoftzzkin? Ready to finish what needzz to be finished?",
		},
		yes = {
			text = {
				"Fine. I guezz poizzoning zzome of hizz plantzz will be enough to lure him out of hizz conzzealment. Zzizz plant poizzon here should allow you to do zzome zzignificant damage, take it. ...",
				"You can find him eazzt of zze corrupted gardenzz. Zzere uzzed to be a zzmall domizzile zzere but it hazz probably been conzzumed by zze corruption zzo beware. And now - go.",
			},
			reset = true,
			action = emperor.moves({
				to = 7,
				sets = { Mission03 = 1 },
				run = function(player) player:hand(emperor.PLANT_POISON, 1) end,
			}),
		},
	}),
	emperor.step({
		from = 7,
		says = "Go to zze gardenzz formerly maintained by zze keeper. You will probably find him zzomewhere in zze eazzt near hizz former domizzile.",
	}),
	emperor.step({
		from = 8,
		says = "Zzo... you finished him. Show me hizz head, will you?",
		answers = {
			{
				"yes",
				text = "Zzizz izz not hizz head but clearly belonged to zze keeper. I - I am imprezzed. You can go now. Leave me alone for a zzecond.",
				reset = true,
				when = brings(emperor.TAIL),
				action = function(player)
					player:own():take(emperor.TAIL, 1)
					emperor.set(player:own(), { Questline = 9, Mission03 = 3 })
				end,
			},
		},
	}),
	emperor.step({ from = 9, says = {
		"At zze dawn of time, zze children of zze Great Zznake were numerouzz. Zzey daringly colonizzed many partzz of zze world. But all bravery did not help againzzt zze sheer number of enemiezz zzey encountered. ...",
		"And while zze entitiezz zze unbelieverzz call godzz battled for power out of vanity, zze fazze of zze world changed violently. ...",
		"Many zzentrezz of our magnifizzent zzivilizzation were dezztroyed and only two realmzz zzat we know of remained intact but lozzt contact to each ozzer. ...",
		"In vizzionzz, zze Great Zznake revealed to Zalamon zze exzzizztenzze of ozzer lizzard people in a vazzt jungle in a far away land. ...",
		"Zzough zze lizardzz of zze land failed zze Great Zznake and lozzt itzz favour, zzey are zztill in pozzezzion of ancient reliczz of immenzze power, onzze imbued by zze Great Zznake himzzelf. ...",
		"I had vizzionzz of an - item. Yezz. It may be uzzeful for uzz - I mean you, ezzpecially you. ...",
		"We need a zzeptre of power zzat can be found in zze underground of an ancient temple. It hazz been overrun by zzavage apezz and you will have to fight zzem and zze ancient guardianzz of zze temple azz well. Get uzz zzat zzeptre wherever it might be. ...",
		"It wazz revealed zzat it hazz been zzplit into 3 partzz for reazzonzz zzat are of no importanzze anymore. Zzizz powerful devizze could help uzz in our battle againzzt zze emperor. ...",
		"A shaft, a cuzzp, and an emerald form a zzeptre of zzuch power zzat zze partzz were hidden and are now guarded by vile creaturezz. ...",
		"Find it. Retrieve it. And bring it back to me.",
	}, to = 10, sets = { Mission04 = 1 } }),
	emperor.step({
		from = 11,
		says = "You - azzembled zze zzeptre? Hand it out, give it to me, will you?",
		answers = {
			{
				"yes",
				text = "Finally. At lazzt. Zze zzeptre izz - ourzz. Ourzz of courzze. A weapon we should uzze wizzely for our cauzze. I need a zzecond or two. Do you leave me already?",
				reset = true,
				when = brings(emperor.SCEPTRE),
				action = function(player)
					player:own():take(emperor.SCEPTRE, 1)
					emperor.set(player:own(), { Questline = 12, Mission04 = 3 })
				end,
			},
		},
	}),
	emperor.step({ from = 12, says = {
		"Now we need to get clozzer to zze emperor himzzelf. A hive of beezz would defend zzeir queen wizz zzeir lives in cazze an enemy gained entranzze. Zzizz makezz a formidable defenzze line, nearly inviolable. ...",
		"But a zztranger directly in zze midzzt of zze hive will be acczzepted - after all it izz not pozzible to overcome zzuch a formidable defenzze which izz nearly inviolable, or izz it? Ha. ...",
		"Now zzat you overcame zzeir linezz of defenzze at zze great gate, you only need to find a way to enter zzeir home. ...",
		"Head zztraight to zze entranzze of zze zzity. If you can convinzze zze guardzz to let you enter zze zzity, you should be able to reach our contact zzere wizz eazze. ...",
		"We have alzzo forged zome paperzz for you and zzent zzem to zze zzity. Your victory in zze arena iz well known in our land. Wizz zze help of zzezze paperzz you will pretend zzat zzome of zze higher officialzz want to talk to you about your battle. ...",
		"Zzizz way you will be able to enter zze zzity of zze dragon emperor and meet our contact zzere in zze imperial offizze. He will give you zze next inzztructionzz.",
	}, to = 13, sets = { Mission05 = 1 } }),
})

zalamon:answers(include("quests/rebel_talk").answers("zalamon", function(player)
	return player:quest("U8_54.ChildrenOfTheRevolution.Questline") >= 21 and player:quest("U8_6.WrathOfTheEmperor.Mission11") < 2
end))
