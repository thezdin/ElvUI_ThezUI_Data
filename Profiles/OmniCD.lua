local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)

local pairs = pairs

-- OmniCD profile
function Thezdin_Data:Setup_OmniCD(layout)
	if not E:IsAddOnEnabled('OmniCD') and E.Retail then
		Private:Print('OmniCD ' .. L["is not installed or enabled."])
		return
	end

	-- Profile names
	local name = 'Thezdin'

	-- Disable LibDualSpec to set the profile
	if E.Retail then
		OmniCDDB['namespaces']['LibDualSpec-1.0'] = {}
		OmniCDDB['namespaces']['LibDualSpec-1.0']['char'] = {}
		OmniCDDB['namespaces']['LibDualSpec-1.0']['char'][E.mynameRealm] = {}
		OmniCDDB['namespaces']['LibDualSpec-1.0']['char'][E.mynameRealm]['enabled'] = false
	end
	-- Global db
	OmniCDDB['cooldowns'] = {}
	OmniCDDB['global']['disableElvMsg'] = true
	OmniCDDB['version'] = 4

	-- Profile creation
	for _, profile in pairs({ name }) do
		OmniCDDB['profiles'][profile] = {}
		OmniCDDB['profiles'][profile]['General'] = {}
		OmniCDDB['profiles'][profile]['Party'] = {}
	end

	-- Main profile
	OmniCDDB['profiles'][name]['Party'] = {
		["party"] = {
			["extraBars"] = {
				["raidBar2"] = {
					["enabled"] = true,
					["manualPos"] = {
						["raidBar2"] = {
							["y"] = 476.5332930823133,
							["x"] = 419.4667861998132,
						},
					},
					["paddingX"] = 6,
					["scale"] = 1.04,
					["layout"] = "horizontal",
					["progressBar"] = false,
					["showName"] = false,
					["name"] = "Crowd Control",
					["locked"] = true,
					["columns"] = 4,
					["growUpward"] = true,
					["paddingY"] = 6,
				},
				["raidBar3"] = {
					["progressBar"] = false,
					["paddingY"] = 1,
					["enabled"] = true,
					["paddingX"] = 6,
					["layout"] = "horizontal",
					["name"] = "Raid Movement",
					["locked"] = true,
					["manualPos"] = {
						["raidBar3"] = {
							["y"] = 608.7999666472242,
							["x"] = 462.6667884528688,
						},
					},
					["scale"] = 0.99,
					["showName"] = false,
				},
				["raidBar1"] = {
					["truncateIconName"] = 0,
					["statusBarWidth"] = 60,
					["showRaidTargetMark"] = true,
					["barColors"] = {
						["rechargeColor"] = {
							["a"] = 0,
							["g"] = 0.7019608020782471,
						},
						["activeColor"] = {
							["a"] = 0,
						},
						["inactiveColor"] = {
							["a"] = 0,
						},
					},
					["anchor"] = "BOTTOMLEFT",
					["paddingY"] = 6,
					["reverseFill"] = false,
					["invertNameBar"] = false,
					["scale"] = 0.99,
					["growUpward"] = true,
					["textColors"] = {
						["useClassColor"] = {
							["inactive"] = true,
							["active"] = true,
						},
						["activeColor"] = {
							["a"] = 1,
							["b"] = 0,
							["g"] = 0,
							["r"] = 0,
						},
					},
					["locked"] = true,
					["manualPos"] = {
						["raidBar1"] = {
							["y"] = 237.5998821834655,
							["x"] = 512.8001244008592,
						},
					},
					["attach"] = "BOTTOMLEFT",
					["nameBar"] = true,
					["hideBorder"] = true,
					["bgColors"] = {
						["useClassColor"] = {
							["recharge"] = false,
						},
						["rechargeColor"] = {
							["a"] = 0,
							["g"] = 0.7019608020782471,
						},
						["activeColor"] = {
							["a"] = 0,
						},
					},
					["nameOfsY"] = -5,
					["hideSpark"] = true,
					["truncateStatusBarName"] = 4,
					["paddingX"] = 0,
				},
				["raidBar4"] = {
					["enabled"] = false,
					["manualPos"] = {
						["raidBar4"] = {
							["y"] = 215.7333120326184,
							["x"] = 419.4667861998132,
						},
					},
					["paddingX"] = 6,
					["scale"] = 1.04,
					["layout"] = "horizontal",
					["progressBar"] = false,
					["showName"] = false,
					["name"] = "Group Defensive",
					["locked"] = true,
					["columns"] = 4,
					["paddingY"] = 6,
				}
			},
			["highlight"] = {
				["glowBuffTypes"] = {
					["trinket"] = true,
					["offensive"] = true,
					["raidMovement"] = true,
				},
				["glowBuffs"] = false,
				["glow"] = false,
			},
			["spellFrame"] = {
				[388615] = 4,
				[51052] = 4,
				[196718] = 4,
				[102793] = 2,
				[370665] = 4,
				[108199] = 2,
				[47788] = 4,
				[408] = 2,
				[15286] = 4,
				[97462] = 4,
				[221562] = 2,
				[213871] = 4,
				[107570] = 2,
				[19577] = 2,
				[198838] = 4,
				[265202] = 4,
				[368412] = 4,
				[53480] = 4,
				[49576] = 2,
				[108968] = 4,
				[202162] = 4,
				[207399] = 4,
				[88625] = 2,
				[33206] = 4,
				[211881] = 2,
				[374227] = 4,
				[357170] = 4,
				[5211] = 2,
				[102342] = 4,
				[363534] = 4,
				[1022] = 4,
				[108280] = 4,
				[6940] = 4,
				[47476] = 2,
				[414660] = 4,
				[360827] = 4,
				[199448] = 4,
				[392060] = 2,
				[116849] = 4,
				[305483] = 2,
				[271466] = 4,
				[62618] = 4,
				[98008] = 4,
				[108281] = 4,
				[197268] = 4,
				[236273] = 4,
				[124974] = 4,
				[740] = 4,
				[148039] = 4,
				[31821] = 4,
				[64843] = 4,
				[115310] = 4,
				[204018] = 4,
			},
			["icons"] = {
				["chargeScale"] = 1,
				["scale"] = 1.05,
				["showTooltip"] = true,
				["swipeAlpha"] = 0.7000000000000001,
				["markEnhanced"] = false,
				["desaturateActive"] = true,
			},
			["general"] = {
				["showRange"] = true,
			},
			["position"] = {
				["layout"] = "doubleRow",
				["paddingX"] = 6,
				["breakPoint"] = "defensive",
				["preset"] = "TOPLEFT",
				["offsetX"] = 7,
				["anchor"] = "TOPRIGHT",
				["attach"] = "TOPLEFT",
				["paddingY"] = 6,
			},
			["priority"] = {
				["racial"] = 1,
				["immunity"] = 5,
				["defensive"] = 20,
				["covenant"] = 14,
				["offensive"] = 100,
			},

		},
		['arena'] = {
			['extraBars'] = {
				['raidBar0'] = {
					['hideSpark'] = true,
					['statusBarWidth'] = 280,
					['barColors'] = {
						['classColor'] = false,
						['inactiveColor'] = {
							['a'] = 0.90,
							['b'] = 0.05,
							['g'] = 0.05,
							['r'] = 0.05,
						},
						['rechargeColor'] = {
							['a'] = 0.90,
							['r'] = 0.05,
							['g'] = 0.05,
							['b'] = 0.05,
						},
						['activeColor'] = {
							['r'] = 0.05,
							['g'] = 0.05,
							['b'] = 0.05,
						},
						['useClassColor'] = {
							['inactive'] = false,
							['recharge'] = false,
							['active'] = false,
						},
					},
					['locked'] = true,
					['paddingY'] = 1,
					['manualPos'] = {
						['raidBar0'] = {
							['y'] = 417.7780917134624,
							['x'] = 256.3552796449858,
						},
					},
					['columns'] = 10,
					['bgColors'] = {
						['classColor'] = true,
						['rechargeColor'] = {
							['r'] = 0.54,
							['g'] = 0.56,
							['b'] = 0.61,
						},
						['activeColor'] = {
							['a'] = 1,
							['r'] = 0.54,
							['g'] = 0.56,
							['b'] = 0.61,
						},
						['useClassColor'] = {
							['recharge'] = false,
						},
					},
					['textColors'] = {
						['classColor'] = true,
						['inactiveColor'] = {
							['a'] = 1,
						},
						['rechargeColor'] = {
							['a'] = 1,
						},
						['activeColor'] = {
							['a'] = 1,
						},
						['useClassColor'] = {
							['inactive'] = true,
							['recharge'] = true,
							['active'] = true,
						},
					},
					['showInterruptedSpell'] = false,
					['scale'] = 0.6000000000000001,
				},
			},
			["highlight"] = {
				["glowBuffs"] = false,
				["glow"] = false,
				["glowBuffTypes"] = {
					["offensive"] = true,
					["trinket"] = true,
					["raidMovement"] = true,
				},
				["glowType"] = "actionBar",
			},
			['icons'] = {
				["swipeAlpha"] = 0.7000000000000001,
				["displayBorder"] = false,
				["chargeScale"] = 1,
				["showTooltip"] = true,
				["desaturateActive"] = true,
				["showForbearanceCounter"] = false,
				["markEnhanced"] = false,
				["scale"] = 0.99,
			},
			['position'] = {
				["anchor"] = "RIGHT",
				["paddingY"] = 1,
				["attachMore"] = "LEFT",
				["columns"] = 4,
				["paddingX"] = 1,
				["attach"] = "LEFT",
				["preset"] = "manual",
				["offsetX"] = 1,
				["anchorMore"] = "RIGHT",
			},

			['general'] = {
				['showPlayer'] = true,
			},
		},
	}

	-- Additional data
	for _, profile in pairs({ name }) do
		-- General db
		OmniCDDB['profiles'][profile]['General']['fonts'] = {
			['statusBar'] = {
				['font'] = 'Expressway',
				['ofsX'] = 0,
				['flag'] = 'OUTLINE',
				['size'] = 18,
			},
			['optionSmall'] = {
				['flag'] = 'OUTLINE',
				['font'] = 'Expressway',
			},
			['anchor'] = {
				['font'] = 'Expressway',
				['ofsX'] = 0,
				['flag'] = 'OUTLINE',
			},
			['icon'] = {
				['font'] = 'Expressway',
				['size'] = 12,
			},
			['option'] = {
				['flag'] = 'OUTLINE',
				['font'] = 'Expressway',
			},
		}
		OmniCDDB['profiles'][profile]['General']['textures'] = {
			['statusBar'] = {
				['BG'] = 'ThezUI',
				['bar'] = 'ThezUI',
			},
		}

		-- Party db
		OmniCDDB['profiles'][profile]['Party']['visibility'] = {
			["none"] = true,
		}
		OmniCDDB['profiles'][profile]['Party']['groupSize'] = {
			["party"] = 5,
			["scenario"] = 5,
			["raid"] = 5,
			["pvp"] = 5,
			["none"] = 5,
		}
		OmniCDDB['profiles'][profile]['Party']['noneZoneSetting'] = 'party'
		OmniCDDB['profiles'][profile]['Party']['scenarioZoneSetting'] = 'party'

		for _, frame in pairs({ 'party', 'arena' }) do
			OmniCDDB['profiles'][profile]['Party'][frame]['highlight'] = OmniCDDB['profiles'][profile]['Party'][frame]
				['highlight'] or {}
			OmniCDDB['profiles'][profile]['Party'][frame]['highlight'] = {
				["glowBuffs"] = false,
				["glow"] = false,
				["glowBuffTypes"] = {
					["offensive"] = true,
					["trinket"] = true,
					["raidMovement"] = true,
				}
			}
		end

		-- Spell IDs
		for _, frame in pairs({ 'party', 'arena' }) do
			OmniCDDB['profiles'][profile]['Party'][frame]['spells'] = {}
			OmniCDDB['profiles'][profile]['Party'][frame]['spells'] = {
				["186387"] = false,
				["216331"] = false,
				["431416"] = true,
				["114018"] = false,
				["384376"] = false,
				["357210"] = true,
				["8143"] = true,
				["12975"] = true,
				["406732"] = true,
				["197721"] = true,
				["383121"] = false,
				["200851"] = true,
				["370960"] = true,
				["124974"] = true,
				["19577"] = true,
				["370665"] = true,
				["368412"] = false,
				["187650"] = true,
				["235219"] = false,
				["107570"] = true,
				["192077"] = true,
				["108270"] = true,
				["102793"] = true,
				["386071"] = false,
				["322507"] = true,
				["157980"] = false,
				["204066"] = true,
				["221562"] = true,
				["387174"] = true,
				["403876"] = true,
				["414664"] = true,
				["115078"] = true,
				["200733"] = false,
				["108285"] = true,
				["55233"] = true,
				["209258"] = false,
				["383013"] = true,
				["20594"] = true,
				["378279"] = false,
				["108281"] = true,
				["404381"] = false,
				["198067"] = false,
				["137639"] = false,
				["5211"] = true,
				["22842"] = true,
				["498"] = true,
				["53480"] = true,
				["51485"] = true,
				["325197"] = true,
				["49039"] = true,
				["246287"] = true,
				["51533"] = false,
				["451235"] = true,
				["439843"] = true,
				["389539"] = true,
				["200183"] = true,
				["152173"] = false,
				["213644"] = true,
				["342246"] = false,
				["31230"] = false,
				["102359"] = true,
				["199448"] = true,
				["422750"] = true,
				["228049"] = true,
				["194844"] = true,
				["79206"] = true,
				["211881"] = true,
				["111898"] = false,
				["365585"] = true,
				["113724"] = true,
				["322118"] = true,
				["409293"] = true,
				["203720"] = true,
				["388007"] = true,
				["1044"] = true,
				["258860"] = false,
				["108238"] = true,
				["51514"] = true,
				["66"] = true,
				["262161"] = false,
				["215982"] = true,
				["108416"] = true,
				["359816"] = true,
				["392966"] = true,
				["401238"] = true,
				["200174"] = true,
				["198103"] = true,
				["197268"] = true,
				["374251"] = true,
				["853"] = true,
				["123040"] = true,
				["6789"] = true,
				["109304"] = true,
				["29166"] = true,
				["197862"] = true,
				["386394"] = false,
				["219809"] = true,
				["64901"] = true,
				["114556"] = false,
				["360806"] = true,
				["108920"] = true,
				["264735"] = true,
				["384631"] = false,
				["86949"] = false,
				["421453"] = true,
				["32375"] = true,
				["2094"] = true,
				["633"] = true,
				["374348"] = true,
				["198898"] = true,
				["184662"] = true,
				["31850"] = true,
				["55342"] = true,
				["19574"] = true,
				["167105"] = false,
				["204406"] = true,
				["8092"] = true,
				["374968"] = true,
				["372048"] = true,
				["275699"] = false,
				["197871"] = true,
				["1856"] = true,
				["319454"] = true,
				["217832"] = true,
				["51886"] = true,
				["88625"] = true,
				["370511"] = true,
				["2782"] = true,
				["387184"] = true,
				["212084"] = true,
				["192249"] = true,
				["88423"] = true,
				["116841"] = true,
				["386997"] = false,
				["358385"] = true,
				["73325"] = true,
				["110959"] = true,
				["34433"] = true,
				["343721"] = false,
				["384352"] = true,
				["19236"] = true,
			}
		end

		-- Spell IDs
		for _, frame in pairs({ 'party', 'arena' }) do
			OmniCDDB['profiles'][profile]['Party'][frame]['raidCDS'] = {}
			OmniCDDB['profiles'][profile]['Party'][frame]['raidCDS'] = {
				["31661"] = true,
				["114018"] = true,
				["211881"] = true,
				["357210"] = true,
				["51490"] = true,
				["113724"] = true,
				["132469"] = true,
				["202138"] = true,
				["115750"] = true,
				["108199"] = true,
				["124974"] = true,
				["19577"] = true,
				["1044"] = true,
				["370665"] = true,
				["106898"] = true,
				["8122"] = true,
				["202137"] = true,
				["107570"] = true,
				["207684"] = true,
				["204018"] = true,
				["102793"] = true,
				["46968"] = true,
				["5246"] = true,
				["408"] = true,
				["157981"] = true,
				["377449"] = true,
				["6262"] = true,
				["88625"] = true,
				["192058"] = true,
				["392060"] = true,
				["345228"] = true,
				["345231"] = true,
				["853"] = true,
				["207167"] = true,
				["434064"] = true,
				["383013"] = true,
				["99"] = true,
				["108968"] = true,
				["108281"] = true,
				["179057"] = true,
				["384636"] = true,
				["64843"] = false,
				["5211"] = true,
				["49576"] = true,
				["2094"] = true,
				["372048"] = true,
				["119381"] = true,
				["414660"] = true,
				["221562"] = true,
				["47476"] = true,
				["357214"] = true,
				["368970"] = true,
				["116844"] = true,
				["265202"] = false,
				["414664"] = true,
				["417050"] = true,
				["116841"] = true,
				["205636"] = true,
				["115310"] = false,
				["29166"] = true,
				["73325"] = true,
				["6940"] = true,
				["30283"] = true,
				["187650"] = true,
				["64044"] = true,
				["109248"] = true,
			}
		end

		for _, frame in pairs({ 'party', 'arena' }) do
			OmniCDDB['profiles'][profile]['Party'][frame]['priority'] = {}
			OmniCDDB['profiles'][profile]['Party'][frame]['priority'] = {
				["covenant"] = 14,
				["freedom"] = 5,
				["racial"] = 1,
				["offensive"] = 100,
				["immunity"] = 5,
				["externalDefensive"] = 80,
			}
		end
	end

	-- Set profile
	if layout == 'main' then
		OmniCDDB['profileKeys'][E.mynameRealm] = name
	end

	Private:Print(L["OmniCD profile has been set."])
end
