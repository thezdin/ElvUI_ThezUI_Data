local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)

function Thezdin_Data:Setup_ElvUI(layout)
	-- AB conversion
	E.db["convertPages"] = true
	-- Protect movers error
	E.db.movers = E.db.movers or {}
	-- UI Scale
	E.global["general"]["UIScale"] = 0.53333333333333
	E.db["general"]["loginmessage"] = false

	-- Custom Texts
	if E.Retail or E.Mists then
		-- Boss
		E.db["unitframe"]["units"]["boss"]["customTexts"] = E.db["unitframe"]["units"]["boss"]["customTexts"] or {}
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"] = { ["enable"] = true }
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"] = { ["enable"] = true }
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"] = { ["enable"] = true }

		-- Focus
		E.db["unitframe"]["units"]["focus"]["customTexts"] = E.db["unitframe"]["units"]["focus"]["customTexts"] or {}
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"] = { ["enable"] = true }
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"] = { ["enable"] = true }
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"] = { ["enable"] = true }
	end
	-- Party
	E.db["unitframe"]["units"]["party"]["customTexts"] = E.db["unitframe"]["units"]["party"]["customTexts"] or {}
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"] = { ["enable"] = true }
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"] = { ["enable"] = true }
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"] = { ["enable"] = true }
	-- Raid1
	E.db["unitframe"]["units"]["raid1"]["customTexts"] = E.db["unitframe"]["units"]["raid1"]["customTexts"] or {}
	E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"] = { ["enable"] = true }
	E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"] = { ["enable"] = true }
	E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"] = { ["enable"] = true }
	-- Player
	E.db["unitframe"]["units"]["player"]["customTexts"] = E.db["unitframe"]["units"]["player"]["customTexts"] or {}
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"] = { ["enable"] = true }
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"] = { ["enable"] = true }
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"] = { ["enable"] = true }
	-- Target
	E.db["unitframe"]["units"]["target"]["customTexts"] = E.db["unitframe"]["units"]["target"]["customTexts"] or {}
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"] = { ["enable"] = true }
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"] = { ["enable"] = true }
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"] = { ["enable"] = true }

	-- Target of Target
	E.db["unitframe"]["units"]["targettarget"]["customTexts"] = E.db["unitframe"]["units"]["targettarget"]
		["customTexts"] or {}
	E.db["unitframe"]["units"]["targettarget"]["customTexts"]["TargetTarget:Name"] = { ["enable"] = true }

	-- Aurafilters: Defensives on Raidframes for all classes
	if E.Retail then
		E.global["unitframe"]["aurafilters"] = E.global["unitframe"]["aurafilters"] or {}

		local classes = { "Warrior", "Paladin", "Hunter", "Rogue", "Priest", "DeathKnight", "Shaman", "Mage", "Warlock",
			"Monk", "Druid", "DemonHunter", "Evoker", "Misc" }
		for _, class in pairs(classes) do
			local filterName = class .. "_DefensivesOnRaidFrames"
			E.global["unitframe"]["aurafilters"][filterName] = { ["enable"] = true }
			E.global["unitframe"]["aurafilters"][filterName]["type"] = "Whitelist"
			E.global["unitframe"]["aurafilters"][filterName]["spells"] = E.global["unitframe"]["aurafilters"]
				[filterName]["spells"] or {}
		end

		-- Configure spells for each class's defensives
		local classSpells = {
			Priest = { 498, 586, 19236, 47788, 232707, 232708, 27827, 215769, 10060, 33206, 271466, 47585, 81782, 443526 },
			Paladin = { 642, 204018, 1022, 228050, 389539, 184662, 205191, 498, 86659, 6940, 199448, 31850, 327193, 31821, 395180, 31884, 1044 },
			DeathKnight = { 48707, 49039, 48792, 410305, 55233, 194679, 145629, 81256 },
			DemonHunter = { 196555, 263648, 203819, 187827, 209426, 206804, 212800 },
			Druid = { 203554, 347621, 362486, 61336, 102342, 22812, 5215, 102558, 393903 },
			Evoker = { 378441, 357170, 363534, 370960, 363916, 383005, 374348, 410651, 374227 },
			Hunter = { 186265, 264735, 281195, 388035, 53480, 339461, 199483 },
			Mage = { 45438, 342246, 110909, 108978, 414658, 198111, 110960, 66, 32612, 198158, 113862 },
			Monk = { 353319, 125174, 116849, 122783, 202577, 120954, 122278, 115176 },
			Rogue = { 31224, 5277, 45182, 1966, 1784, 115191, 114018, 115834, 11327 },
			Shaman = { 409293, 8178, 207498, 108271, 383018, 325174, 118337, 201633, 108281 },
			Warlock = { 212295, 108416, 104773 },
			Warrior = { 871, 190456, 147833, 23920, 213871, 118038, 97463, 12975, 184364 },
			Misc = { 58984, 185710, 401238, 451924, 1232721 },
		}

		for className, spells in pairs(classSpells) do
			local filterName = className .. "_DefensivesOnRaidFrames"
			for _, spellId in pairs(spells) do
				E.global["unitframe"]["aurafilters"][filterName]["spells"][spellId] = E.global["unitframe"]
					["aurafilters"][filterName]["spells"][spellId] or {}
				E.global["unitframe"]["aurafilters"][filterName]["spells"][spellId]["enable"] = true
			end
		end
	end


	-- ElvUI Weakauras settings 20250926
	E.db["WeakAuras"]["cooldown"]["fonts"]["font"] = "Expressway"
	E.db["WeakAuras"]["cooldown"]["showModRate"] = true

	-- Actionbars 20250926
	E.db["actionbar"]["bar1"]["buttonSize"] = 40
	E.db["actionbar"]["bar1"]["buttonSpacing"] = 6
	E.db["actionbar"]["bar1"]["buttons"] = 10
	E.db["actionbar"]["bar1"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar1"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar1"]["countFontSize"] = 15
	E.db["actionbar"]["bar1"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar1"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar1"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["bar1"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar1"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar1"]["macroFontSize"] = 12
	E.db["actionbar"]["bar10"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar10"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar10"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar10"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar10"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar10"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar13"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar13"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar13"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar13"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar13"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar13"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar14"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar14"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar14"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar14"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar14"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar14"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar15"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar15"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar15"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar15"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar15"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar15"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar2"]["buttonSize"] = 36
	E.db["actionbar"]["bar2"]["buttonSpacing"] = 6
	E.db["actionbar"]["bar2"]["buttons"] = 11
	E.db["actionbar"]["bar2"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar2"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar2"]["countFontSize"] = 14
	E.db["actionbar"]["bar2"]["enabled"] = true
	E.db["actionbar"]["bar2"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar2"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar2"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["bar2"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar2"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar2"]["macroFontSize"] = 12
	E.db["actionbar"]["bar3"]["buttonSize"] = 39
	E.db["actionbar"]["bar3"]["buttonSpacing"] = 6
	E.db["actionbar"]["bar3"]["buttons"] = 12
	E.db["actionbar"]["bar3"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar3"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar3"]["countFontSize"] = 12
	E.db["actionbar"]["bar3"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar3"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar3"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["bar3"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar3"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar3"]["macroFontSize"] = 12
	E.db["actionbar"]["bar3"]["mouseover"] = true
	E.db["actionbar"]["bar4"]["backdrop"] = false
	E.db["actionbar"]["bar4"]["buttonSize"] = 39
	E.db["actionbar"]["bar4"]["buttonSpacing"] = 6
	E.db["actionbar"]["bar4"]["buttonsPerRow"] = 6
	E.db["actionbar"]["bar4"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar4"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar4"]["countFontSize"] = 12
	E.db["actionbar"]["bar4"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar4"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar4"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["bar4"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar4"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar4"]["macroFontSize"] = 12
	E.db["actionbar"]["bar4"]["mouseover"] = true
	E.db["actionbar"]["bar5"]["buttonSize"] = 39
	E.db["actionbar"]["bar5"]["buttonSpacing"] = 6
	E.db["actionbar"]["bar5"]["buttons"] = 12
	E.db["actionbar"]["bar5"]["buttonsPerRow"] = 12
	E.db["actionbar"]["bar5"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar5"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar5"]["countFontSize"] = 12
	E.db["actionbar"]["bar5"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar5"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar5"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["bar5"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar5"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar5"]["macroFontSize"] = 12
	E.db["actionbar"]["bar5"]["mouseover"] = true
	E.db["actionbar"]["bar6"]["buttonSize"] = 39
	E.db["actionbar"]["bar6"]["buttonSpacing"] = 6
	E.db["actionbar"]["bar6"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar6"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar6"]["countFontSize"] = 12
	E.db["actionbar"]["bar6"]["enabled"] = true
	E.db["actionbar"]["bar6"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar6"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar6"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["bar6"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar6"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar6"]["macroFontSize"] = 12
	E.db["actionbar"]["bar6"]["mouseover"] = true
	E.db["actionbar"]["bar7"]["buttonSpacing"] = 6
	E.db["actionbar"]["bar7"]["buttonsPerRow"] = 1
	E.db["actionbar"]["bar7"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar7"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar7"]["countFontSize"] = 12
	E.db["actionbar"]["bar7"]["enabled"] = true
	E.db["actionbar"]["bar7"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar7"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar7"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["bar7"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar7"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar7"]["macroFontSize"] = 12
	E.db["actionbar"]["bar7"]["mouseover"] = true
	E.db["actionbar"]["bar8"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar8"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar8"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar8"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar8"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar8"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar9"]["countFont"] = "Expressway"
	E.db["actionbar"]["bar9"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar9"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["bar9"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["bar9"]["macroFont"] = "Expressway"
	E.db["actionbar"]["bar9"]["macroFontOutline"] = "OUTLINE"
	E.db["actionbar"]["barPet"]["countFont"] = "Expressway"
	E.db["actionbar"]["barPet"]["countFontOutline"] = "OUTLINE"
	E.db["actionbar"]["barPet"]["countFontSize"] = 12
	E.db["actionbar"]["barPet"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["barPet"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["barPet"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["barPet"]["mouseover"] = true
	E.db["actionbar"]["colorSwipeNormal"]["a"] = 0.80000001192093
	E.db["actionbar"]["cooldown"]["fonts"]["font"] = "Expressway"
	E.db["actionbar"]["cooldown"]["fonts"]["fontSize"] = 28
	E.db["actionbar"]["cooldown"]["override"] = false
	E.db["actionbar"]["desaturateOnCooldown"] = true
	E.db["actionbar"]["extraActionButton"]["clean"] = true
	E.db["actionbar"]["extraActionButton"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["extraActionButton"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["extraActionButton"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["font"] = "Expressway"
	E.db["actionbar"]["fontOutline"] = "OUTLINE"
	E.db["actionbar"]["fontSize"] = 12
	E.db["actionbar"]["handleOverlay"] = false
	E.db["actionbar"]["hideCooldownBling"] = true
	E.db["actionbar"]["stanceBar"]["buttonSize"] = 39
	E.db["actionbar"]["stanceBar"]["buttonSpacing"] = 6
	E.db["actionbar"]["stanceBar"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["stanceBar"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["stanceBar"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["stanceBar"]["mouseover"] = true
	E.db["actionbar"]["vehicleExitButton"]["hotkeyFont"] = "Expressway"
	E.db["actionbar"]["vehicleExitButton"]["hotkeyFontOutline"] = "OUTLINE"
	E.db["actionbar"]["vehicleExitButton"]["hotkeyFontSize"] = 12
	E.db["actionbar"]["zoneActionButton"]["clean"] = true


	-- Auras 20250926
	E.db["auras"]["buffs"]["barTexture"] = "ThezUI"
	E.db["auras"]["buffs"]["countFont"] = "Expressway"
	E.db["auras"]["buffs"]["countFontOutline"] = "OUTLINE"
	E.db["auras"]["buffs"]["countFontSize"] = 12
	E.db["auras"]["buffs"]["fadeThreshold"] = -1
	E.db["auras"]["buffs"]["maxWraps"] = 2
	E.db["auras"]["buffs"]["size"] = 38
	E.db["auras"]["buffs"]["timeFont"] = "Expressway"
	E.db["auras"]["buffs"]["timeFontOutline"] = "OUTLINE"
	E.db["auras"]["buffs"]["timeFontSize"] = 12
	E.db["auras"]["buffs"]["timeYOffset"] = -3
	E.db["auras"]["buffs"]["verticalSpacing"] = 21
	E.db["auras"]["buffs"]["wrapAfter"] = 15
	E.db["auras"]["debuffs"]["barTexture"] = "ThezUI"
	E.db["auras"]["debuffs"]["countFont"] = "Expressway"
	E.db["auras"]["debuffs"]["countFontOutline"] = "OUTLINE"
	E.db["auras"]["debuffs"]["countFontSize"] = 12
	E.db["auras"]["debuffs"]["size"] = 59
	E.db["auras"]["debuffs"]["timeFont"] = "Expressway"
	E.db["auras"]["debuffs"]["timeFontOutline"] = "OUTLINE"
	E.db["auras"]["debuffs"]["timeFontSize"] = 12
	E.db["auras"]["debuffs"]["timeYOffset"] = -5

	-- Bags 20250926
	E.db["bags"]["bagBar"]["font"] = "Expressway"
	E.db["bags"]["bagButtonSpacing"] = 6
	E.db["bags"]["bagSize"] = 37
	E.db["bags"]["bagWidth"] = 487
	E.db["bags"]["bankButtonSpacing"] = 6
	E.db["bags"]["bankSize"] = 37
	E.db["bags"]["bankWidth"] = 698
	E.db["bags"]["clearSearchOnClose"] = true
	E.db["bags"]["colors"]["assignment"]["junk"]["b"] = 1
	E.db["bags"]["colors"]["assignment"]["junk"]["g"] = 1
	E.db["bags"]["colors"]["assignment"]["junk"]["r"] = 1
	E.db["bags"]["colors"]["assignment"]["tradegoods"]["b"] = 0.49019610881805
	E.db["bags"]["colors"]["assignment"]["tradegoods"]["g"] = 0.23137256503105
	E.db["bags"]["colors"]["assignment"]["tradegoods"]["r"] = 0.74117648601532
	E.db["bags"]["colors"]["items"]["questStarter"]["b"] = 0.41176474094391
	E.db["bags"]["colors"]["items"]["questStarter"]["g"] = 0.96078437566757
	E.db["bags"]["cooldown"]["fonts"]["font"] = "Expressway"
	E.db["bags"]["countFont"] = "Expressway"
	E.db["bags"]["countFontOutline"] = "OUTLINE"
	E.db["bags"]["countFontSize"] = 12
	E.db["bags"]["disableBagSort"] = true
	E.db["bags"]["itemInfoFont"] = "Expressway"
	E.db["bags"]["itemInfoFontOutline"] = "OUTLINE"
	E.db["bags"]["itemLevelFont"] = "Expressway"
	E.db["bags"]["itemLevelFontOutline"] = "OUTLINE"
	E.db["bags"]["itemLevelFontSize"] = 12
	E.db["bags"]["junkDesaturate"] = true
	E.db["bags"]["split"]["bag5"] = true
	E.db["bags"]["split"]["bagSpacing"] = 8
	E.db["bags"]["split"]["player"] = true
	E.db["bags"]["vendorGrays"]["details"] = true
	E.db["bags"]["vendorGrays"]["enable"] = true

	-- Chat 20250926
	E.db["chat"]["font"] = "Expressway"
	E.db["chat"]["fontOutline"] = "OUTLINE"
	E.db["chat"]["fontSize"] = 12
	E.db["chat"]["lfgIcons"] = false
	E.db["chat"]["panelBackdrop"] = "HIDEBOTH"
	E.db["chat"]["panelColor"]["a"] = 1
	E.db["chat"]["panelColor"]["b"] = 0.12549020349979
	E.db["chat"]["panelColor"]["g"] = 0.12549020349979
	E.db["chat"]["panelColor"]["r"] = 0.12549020349979
	E.db["chat"]["panelHeight"] = 210
	E.db["chat"]["panelWidth"] = 508
	E.db["chat"]["tabFont"] = "Expressway"
	E.db["chat"]["tabFontOutline"] = "OUTLINE"
	E.db["chat"]["tabSelector"] = "NONE"

	-- Cooldown 20250926
	E.db["cooldown"]["daysColor"]["b"] = 0.7294117808342
	E.db["cooldown"]["daysColor"]["g"] = 0.54901963472366
	E.db["cooldown"]["daysColor"]["r"] = 0.95686280727386
	E.db["cooldown"]["expiringColor"]["b"] = 0.22745099663734
	E.db["cooldown"]["expiringColor"]["g"] = 0.1803921610117
	E.db["cooldown"]["expiringColor"]["r"] = 0.67058825492859
	E.db["cooldown"]["fonts"]["enable"] = true
	E.db["cooldown"]["fonts"]["font"] = "Expressway"
	E.db["cooldown"]["fonts"]["fontSize"] = 20
	E.db["cooldown"]["hideBlizzard"] = true
	E.db["cooldown"]["hoursColor"]["b"] = 0.7294117808342
	E.db["cooldown"]["hoursColor"]["g"] = 0.54901963472366
	E.db["cooldown"]["hoursColor"]["r"] = 0.95686280727386
	E.db["cooldown"]["minutesColor"]["b"] = 0.027450982481241
	E.db["cooldown"]["minutesColor"]["g"] = 0.77647066116333
	E.db["cooldown"]["secondsColor"]["b"] = 0.027450982481241
	E.db["cooldown"]["secondsColor"]["g"] = 0.77647066116333
	E.db["cooldown"]["showModRate"] = true
	E.db["cooldown"]["threshold"] = 4
	E.db["cooldown"]["useIndicatorColor"] = true

	-- Data Bars 20250926
	E.db["databars"]["azerite"]["enable"] = false
	E.db["databars"]["azerite"]["font"] = "Expressway"
	E.db["databars"]["azerite"]["fontOutline"] = "OUTLINE"
	E.db["databars"]["experience"]["enable"] = false
	E.db["databars"]["experience"]["font"] = "Expressway"
	E.db["databars"]["experience"]["fontOutline"] = "OUTLINE"
	E.db["databars"]["honor"]["enable"] = false
	E.db["databars"]["honor"]["font"] = "Expressway"
	E.db["databars"]["honor"]["fontOutline"] = "OUTLINE"
	E.db["databars"]["petExperience"]["font"] = "Expressway"
	E.db["databars"]["petExperience"]["fontOutline"] = "OUTLINE"
	E.db["databars"]["reputation"]["font"] = "Expressway"
	E.db["databars"]["reputation"]["fontOutline"] = "OUTLINE"
	E.db["databars"]["statusbar"] = "ThezUI"
	E.db["databars"]["threat"]["enable"] = false
	E.db["databars"]["threat"]["font"] = "Expressway"
	E.db["databars"]["threat"]["fontOutline"] = "OUTLINE"

	-- Data Texts 20250926
	E.db["datatexts"]["font"] = "Expressway"
	E.db["datatexts"]["fontOutline"] = "OUTLINE"
	E.db["datatexts"]["panels"]["LeftChatDataPanel"]["enable"] = false
	E.db["datatexts"]["panels"]["RightChatDataPanel"]["enable"] = false
	E.db["datatexts"]["panels"]["MinimapPanel"]["enable"] = false
	E.db["datatexts"]["panels"]["MinimapTime"] = E.db["datatexts"]["panels"]["MinimapTime"] or {}
	E.db["datatexts"]["panels"]["MinimapTime"] = { ["enable"] = true }
	E.db["datatexts"]["panels"]["MinimapTime"][1] = "Time"
	E.db["datatexts"]["panels"]["MinimapTime"]["battleground"] = false
	E.db["datatexts"]["panels"]["MinimapTime"]["visibility"] = ""

	-- General ElvUI Settings 20250926
	E.db["general"]["interruptAnnounce"] = "NONE"
	E.db["general"]["addonCompartment"]["fontOutline"] = "OUTLINE"
	E.db["general"]["addonCompartment"]["fontSize"] = 14
	E.db["general"]["addonCompartment"]["hide"] = true
	E.db["general"]["afk"] = false
	E.db["general"]["afkChat"] = false
	E.db["general"]["afkSpin"] = false
	E.db["general"]["altPowerBar"]["enable"] = true
	E.db["general"]["altPowerBar"]["width"] = 250
	E.db["general"]["altPowerBar"]["height"] = 20
	E.db["general"]["altPowerBar"]["smoothbars"] = false
	E.db["general"]["altPowerBar"]["statusBar"] = "ThezUI"
	E.db["general"]["altPowerBar"]["statusBarColor"]["b"] = 0.027450982481241
	E.db["general"]["altPowerBar"]["statusBarColor"]["g"] = 0.77647066116333
	E.db["general"]["altPowerBar"]["statusBarColor"]["r"] = 1
	E.db["general"]["altPowerBar"]["statusBarColorGradient"] = false
	E.db["general"]["altPowerBar"]["font"] = "Expressway"
	E.db["general"]["altPowerBar"]["fontSize"] = 12
	E.db["general"]["altPowerBar"]["fontOutline"] = "OUTLINE"
	E.db["general"]["altPowerBar"]["textFormat"] = "NAMECURMAX"
	E.db["general"]["autoAcceptInvite"] = true
	E.db["general"]["autoTrackReputation"] = false
	E.db["general"]["autoRepair"] = "PLAYER"
	E.db["general"]["backdropcolor"]["b"] = 0.14117647707462
	E.db["general"]["backdropcolor"]["g"] = 0.14117647707462
	E.db["general"]["backdropcolor"]["r"] = 0.14117647707462
	E.db["general"]["backdropfadecolor"]["a"] = 1
	E.db["general"]["backdropfadecolor"]["b"] = 0.12549020349979
	E.db["general"]["backdropfadecolor"]["g"] = 0.12549020349979
	E.db["general"]["backdropfadecolor"]["r"] = 0.12549020349979
	E.db["general"]["bottomPanel"] = false
	E.db["general"]["bottomPanelSettings"]["transparent"] = false
	E.db["general"]["bottomPanelSettings"]["height"] = 5
	E.db["general"]["bottomPanelSettings"]["width"] = 0
	E.db["general"]["customGlow"]["duration"] = 1
	E.db["general"]["customGlow"]["startAnimation"] = true
	E.db["general"]["customGlow"]["style"] = "Proc Glow"
	E.db["general"]["customGlow"]["useColor"] = false
	E.db["general"]["customGlow"]["color"]["a"] = 1
	E.db["general"]["customGlow"]["color"]["b"] = 0
	E.db["general"]["customGlow"]["color"]["g"] = 0
	E.db["general"]["customGlow"]["color"]["r"] = 0
	E.db["general"]["font"] = "Expressway"
	E.db["general"]["fonts"]["cooldown"]["enable"] = true
	E.db["general"]["fonts"]["cooldown"]["font"] = "Expressway"
	E.db["general"]["fonts"]["cooldown"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["cooldown"]["size"] = 20
	E.db["general"]["fonts"]["errortext"]["enable"] = true
	E.db["general"]["fonts"]["errortext"]["font"] = "Expressway"
	E.db["general"]["fonts"]["errortext"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["errortext"]["size"] = 18
	E.db["general"]["fonts"]["mailbody"]["enable"] = false
	E.db["general"]["fonts"]["mailbody"]["font"] = "Expressway"
	E.db["general"]["fonts"]["mailbody"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["mailbody"]["size"] = 14
	E.db["general"]["fonts"]["objective"]["enable"] = false
	E.db["general"]["fonts"]["objective"]["font"] = "Expressway"
	E.db["general"]["fonts"]["objective"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["objective"]["size"] = 14
	E.db["general"]["fonts"]["pvpsubzone"]["enable"] = false
	E.db["general"]["fonts"]["pvpsubzone"]["font"] = "Expressway"
	E.db["general"]["fonts"]["pvpsubzone"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["pvpsubzone"]["size"] = 24
	E.db["general"]["fonts"]["pvpzone"]["enable"] = false
	E.db["general"]["fonts"]["pvpzone"]["font"] = "Expressway"
	E.db["general"]["fonts"]["pvpzone"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["pvpzone"]["size"] = 24
	E.db["general"]["fonts"]["questtitle"]["enable"] = false
	E.db["general"]["fonts"]["questtitle"]["font"] = "Expressway"
	E.db["general"]["fonts"]["questtitle"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["questtitle"]["size"] = 18
	E.db["general"]["fonts"]["questtext"]["enable"] = false
	E.db["general"]["fonts"]["questtext"]["font"] = "Expressway"
	E.db["general"]["fonts"]["questtext"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["questtext"]["size"] = 14
	E.db["general"]["fonts"]["questsmall"]["enable"] = false
	E.db["general"]["fonts"]["questsmall"]["font"] = "Expressway"
	E.db["general"]["fonts"]["questsmall"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["questsmall"]["size"] = 13
	E.db["general"]["fonts"]["talkingtitle"]["enable"] = false
	E.db["general"]["fonts"]["talkingtitle"]["font"] = "Expressway"
	E.db["general"]["fonts"]["talkingtitle"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["talkingtitle"]["size"] = 20
	E.db["general"]["fonts"]["talkingtext"]["enable"] = false
	E.db["general"]["fonts"]["talkingtext"]["font"] = "Expressway"
	E.db["general"]["fonts"]["talkingtext"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["talkingtext"]["size"] = 18
	E.db["general"]["fonts"]["worldsubzone"]["enable"] = false
	E.db["general"]["fonts"]["worldsubzone"]["font"] = "Expressway"
	E.db["general"]["fonts"]["worldsubzone"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["worldsubzone"]["size"] = 24
	E.db["general"]["fonts"]["worldzone"]["enable"] = false
	E.db["general"]["fonts"]["worldzone"]["font"] = "Expressway"
	E.db["general"]["fonts"]["worldzone"]["outline"] = "OUTLINE"
	E.db["general"]["fonts"]["worldzone"]["size"] = 26
	E.db["general"]["guildBank"]["countFont"] = "Expressway"
	E.db["general"]["guildBank"]["countFontOutline"] = "OUTLINE"
	E.db["general"]["guildBank"]["itemLevelFont"] = "Expressway"
	E.db["general"]["guildBank"]["itemLevelFontOutline"] = "OUTLINE"
	E.db["general"]["itemLevel"]["displayCharacterInfo"] = true
	E.db["general"]["itemLevel"]["displayInspectInfo"] = true
	E.db["general"]["itemLevel"]["itemLevelRarity"] = true
	E.db["general"]["itemLevel"]["itemLevelFont"] = "Expressway"
	E.db["general"]["itemLevel"]["itemLevelFontOutline"] = "OUTLINE"
	E.db["general"]["itemLevel"]["itemLevelFontSize"] = 12
	E.db["general"]["itemLevel"]["totalLevelFont"] = "Expressway"
	E.db["general"]["itemLevel"]["totalLevelFontOutline"] = "OUTLINE"
	E.db["general"]["itemLevel"]["totalLevelFontSize"] = 20
	E.db["general"]["loginmessage"] = false
	E.db["general"]["lootRoll"]["buttonSize"] = 19
	E.db["general"]["lootRoll"]["height"] = 22
	E.db["general"]["lootRoll"]["maxBars"] = 6
	E.db["general"]["lootRoll"]["spacing"] = 8
	E.db["general"]["lootRoll"]["statusBarTexture"] = "ThezUI"
	E.db["general"]["lootRoll"]["width"] = 325
	E.db["general"]["lootRoll"]["qualityItemLevel"] = true
	E.db["general"]["lootRoll"]["qualityName"] = true
	E.db["general"]["lootRoll"]["qualityStatusBar"] = true
	E.db["general"]["lootRoll"]["qualityStatusBarBackdrop"] = false
	E.db["general"]["lootRoll"]["style"] = "fullbar"
	E.db["general"]["lootRoll"]["statusBarTexture"] = "ThezUI"
	E.db["general"]["lootRoll"]["leftButtons"] = false
	E.db["general"]["minimap"]["clusterBackdrop"] = false
	E.db["general"]["minimap"]["icons"]["classHall"]["scale"] = 1
	E.db["general"]["minimap"]["icons"]["classHall"]["yOffset"] = 42
	E.db["general"]["minimap"]["icons"]["mail"]["position"] = "RIGHT"
	E.db["general"]["minimap"]["icons"]["mail"]["scale"] = 1.2
	E.db["general"]["minimap"]["icons"]["mail"]["texture"] = "ThezUI"
	E.db["general"]["minimap"]["icons"]["mail"]["xOffset"] = -5
	E.db["general"]["minimap"]["icons"]["mail"]["yOffset"] = 0
	E.db["general"]["minimap"]["locationFontSize"] = 17
	E.db["general"]["minimap"]["locationText"] = "SHOW"
	E.db["general"]["minimap"]["resetZoom"]["enable"] = true
	E.db["general"]["minimap"]["size"] = 260
	E.db["general"]["objectiveFrameAutoHide"] = false
	E.db["general"]["objectiveFrameAutoHideInKeystone"] = false
	E.db["general"]["privateAuras"]["countdownFrame"] = false
	E.db["general"]["tagUpdateRate"] = 0.5
	E.db["general"]["topPanel"] = false
	E.db["general"]["topPanelSettings"]["transparent"] = false
	E.db["general"]["topPanelSettings"]["height"] = 5
	E.db["general"]["topPanelSettings"]["width"] = 0
	E.db["general"]["totems"]["growthDirection"] = "HORIZONTAL"
	E.db["general"]["totems"]["keepSizeRatio"] = false
	E.db["general"]["totems"]["spacing"] = 6
	E.db["general"]["valuecolor"]["b"] = 0.027450982481241
	E.db["general"]["valuecolor"]["g"] = 0.77647066116333
	E.db["general"]["valuecolor"]["r"] = 1

	-- Movers 20250926
	E.db["movers"]["AlertFrameMover"] = "TOP,UIParent,TOP,0,-192"
	E.db["movers"]["AltPowerBarMover"] = "TOP,UIParent,TOP,0,-78"
	E.db["movers"]["BNETMover"] = "BOTTOMLEFT,UIParent,BOTTOMLEFT,46,280"
	E.db["movers"]["BelowMinimapContainerMover"] = "TOPRIGHT,UIParent,TOPRIGHT,-294,-316"
	E.db["movers"]["BossBannerMover"] = "TOP,UIParent,TOP,0,-51"
	E.db["movers"]["BossButton"] = "BOTTOM,UIParent,BOTTOM,86,560"
	E.db["movers"]["BossHeaderMover"] = "BOTTOMRIGHT,ElvUIParent,BOTTOMRIGHT,-572,497"
	E.db["movers"]["BuffsMover"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-311,-43"
	E.db["movers"]["DTPanelMinimapTimeMover"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-215,-223"
	E.db["movers"]["DebuffsMover"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-311,-160"
	E.db["movers"]["ElvAB_1"] = "BOTTOM,ElvUIParent,BOTTOM,0,356"
	E.db["movers"]["ElvAB_2"] = "BOTTOM,ElvUIParent,BOTTOM,0,314"
	E.db["movers"]["ElvAB_3"] = "BOTTOM,ElvUIParent,BOTTOM,-405,9"
	E.db["movers"]["ElvAB_4"] = "BOTTOM,ElvUIParent,BOTTOM,405,9"
	E.db["movers"]["ElvAB_5"] = "BOTTOM,ElvUIParent,BOTTOM,0,53"
	E.db["movers"]["ElvAB_6"] = "BOTTOM,ElvUIParent,BOTTOM,0,9"
	E.db["movers"]["ElvAB_7"] = "TOPRIGHT,UIParent,TOPRIGHT,-4,-495"
	E.db["movers"]["ElvUF_FocusCastbarMover"] = "BOTTOM,ElvUIParent,BOTTOM,-219,643"
	E.db["movers"]["ElvUF_FocusMover"] = "BOTTOM,ElvUIParent,BOTTOM,-248,673"
	E.db["movers"]["ElvUF_PartyMover"] = "BOTTOM,ElvUIParent,BOTTOM,-409,412"
	E.db["movers"]["ElvUF_PetMover"] = "BOTTOMLEFT,UIParent,BOTTOMLEFT,634,78"
	E.db["movers"]["ElvUF_PlayerMover"] = "BOTTOM,ElvUIParent,BOTTOM,-305,357"
	E.db["movers"]["ElvUF_Raid1Mover"] = "BOTTOMLEFT,UIParent,BOTTOMLEFT,142,188"
	E.db["movers"]["ElvUF_TargetCastbarMover"] = "TOP,ElvUIParent,TOP,-218,-643"
	E.db["movers"]["ElvUF_TargetMover"] = "TOP,ElvUIParent,TOP,-248,-591"
	E.db["movers"]["ElvUF_TargetTargetMover"] = "BOTTOM,ElvUIParent,BOTTOM,372,278"
	E.db["movers"]["ElvUIBagMover"] = "BOTTOMRIGHT,UIParent,BOTTOMRIGHT,-418,209"
	E.db["movers"]["ElvUIBankMover"] = "BOTTOMLEFT,UIParent,BOTTOMLEFT,45,256"
	E.db["movers"]["EventToastMover"] = "TOP,UIParent,TOP, 0,-149"
	E.db["movers"]["ThezUIAnchorMover"] = "BOTTOM,ElvUIParent,BOTTOM,0,408"
	E.db["movers"]["LeftChatMover"] = "BOTTOMLEFT,UIParent,BOTTOMLEFT,43,44"
	E.db["movers"]["MinimapButtonAnchor"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-34,-218"
	E.db["movers"]["MinimapMover"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-43,0"
	E.db["movers"]["MoverUIERRORS"] = "TOP,UIParent,TOP,-321,-123"
	E.db["movers"]["PHInstanceDifficultyFrameMover"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-46,-192"
	E.db["movers"]["PetAB"] = "TOPRIGHT,UIParent,TOPRIGHT,-45,-549"
	E.db["movers"]["PowerBarContainerMover"] = "BOTTOMLEFT,UIParent,BOTTOMLEFT,427,599"
	E.db["movers"]["PrivateAurasMover"] = "TOPRIGHT,UIParent,TOPRIGHT,-338,-263"
	E.db["movers"]["Thezdin_Bar_AnchorMover"] = "CENTER,UIParent,CENTER,300,200"
	E.db["movers"]["Thezdin_ExtraBar_AnchorMover"] = "CENTER,UIParent,CENTER,300,250"
	E.db["movers"]["Thezdin_ExtraIcon_AnchorMover"] = "BOTTOM,ElvUIParent,BOTTOM,227,566"
	E.db["movers"]["Thezdin_Icon_AnchorMover"] = "BOTTOM,ElvUIParent,BOTTOM,228,652"
	E.db["movers"]["Thezdin_Text_AnchorMover"] = "CENTER,UIParent,CENTER,0,0"
	E.db["movers"]["QuestWatchFrameMover"] = "TOPRIGHT,UIParent,TOPRIGHT,-102,-378"
	E.db["movers"]["QueueStatusMover"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-265,-55"
	E.db["movers"]["RightChatMover"] = "BOTTOMRIGHT,UIParent,BOTTOMRIGHT,-4,4"
	E.db["movers"]["ShiftAB"] = "BOTTOM,ElvUIParent,BOTTOM,225,98"
	E.db["movers"]["TooltipMover"] = "BOTTOMRIGHT,ElvUIParent,BOTTOMRIGHT,-287,5"
	E.db["movers"]["TopCenterContainerMover"] = "TOP,UIParent,TOP,0,-124"
	E.db["movers"]["TotemTrackerMover"] = "BOTTOMLEFT,UIParent,BOTTOMLEFT,564,4"
	E.db["movers"]["VehicleLeaveButton"] = "BOTTOM,UIParent,BOTTOM,0,123"
	E.db["movers"]["ZoneAbility"] = "BOTTOM,UIParent,BOTTOM,140,560"

	-- Tooltip 20250926
	E.db["tooltip"]["colorAlpha"] = 1
	E.db["tooltip"]["font"] = "Expressway"
	E.db["tooltip"]["fontOutline"] = "OUTLINE"
	E.db["tooltip"]["headerFont"] = "Expressway"
	E.db["tooltip"]["headerFontOutline"] = "OUTLINE"
	E.db["tooltip"]["headerFontSize"] = 12
	E.db["tooltip"]["healthBar"]["font"] = "Expressway"
	E.db["tooltip"]["healthBar"]["fontOutline"] = "OUTLINE"
	E.db["tooltip"]["healthBar"]["statusPosition"] = "DISABLED"
	E.db["tooltip"]["role"] = false
	E.db["tooltip"]["showMount"] = false
	E.db["tooltip"]["targetInfo"] = false

	--General Unitframe 20250926
	E.db["unitframe"]["cooldown"]["fonts"]["font"] = "Expressway"
	E.db["unitframe"]["cooldown"]["override"] = false
	E.db["unitframe"]["cooldown"]["showModRate"] = true
	E.db["unitframe"]["font"] = "Expressway"
	E.db["unitframe"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["maxAllowedGroups"] = false
	E.db["unitframe"]["statusbar"] = "ThezUI"
	E.db["unitframe"]["thinBorders"] = true

	-- Colors 20250926
	E.db["unitframe"]["colors"]["aurabar_backdrop"]["b"] = 0.43137258291245
	E.db["unitframe"]["colors"]["aurabar_backdrop"]["g"] = 0.43137258291245
	E.db["unitframe"]["colors"]["aurabar_backdrop"]["r"] = 0.43137258291245
	E.db["unitframe"]["colors"]["classResources"]["PALADIN"]["b"] = 0.023529414087534
	E.db["unitframe"]["colors"]["classResources"]["PALADIN"]["g"] = 0.78823536634445
	E.db["unitframe"]["colors"]["classResources"]["PALADIN"]["r"] = 1
	E.db["unitframe"]["colors"]["colorhealthbyvalue"] = false
	E.db["unitframe"]["colors"]["customaurabarbackdrop"] = true
	E.db["unitframe"]["colors"]["customhealthbackdrop"] = true
	E.db["unitframe"]["colors"]["custompowerbackdrop"] = true
	E.db["unitframe"]["colors"]["debuffHighlight"]["Bleed"]["a"] = 1
	E.db["unitframe"]["colors"]["debuffHighlight"]["Bleed"]["b"] = 0.60000002384186
	E.db["unitframe"]["colors"]["debuffHighlight"]["Bleed"]["g"] = 0.20000001788139
	E.db["unitframe"]["colors"]["debuffHighlight"]["Curse"]["a"] = 1
	E.db["unitframe"]["colors"]["debuffHighlight"]["Curse"]["r"] = 0.60000002384186
	E.db["unitframe"]["colors"]["debuffHighlight"]["Disease"]["a"] = 1
	E.db["unitframe"]["colors"]["debuffHighlight"]["Disease"]["g"] = 0.40000003576279
	E.db["unitframe"]["colors"]["debuffHighlight"]["Disease"]["r"] = 0.60000002384186
	E.db["unitframe"]["colors"]["debuffHighlight"]["Magic"]["a"] = 1
	E.db["unitframe"]["colors"]["debuffHighlight"]["Magic"]["g"] = 0.60000002384186
	E.db["unitframe"]["colors"]["debuffHighlight"]["Magic"]["r"] = 0.20000001788139
	E.db["unitframe"]["colors"]["debuffHighlight"]["Poison"]["a"] = 1
	E.db["unitframe"]["colors"]["debuffHighlight"]["Poison"]["g"] = 0.60000002384186
	E.db["unitframe"]["colors"]["frameGlow"]["mouseoverGlow"]["enable"] = false
	E.db["unitframe"]["colors"]["frameGlow"]["mouseoverGlow"]["texture"] = "ThezUI"
	E.db["unitframe"]["colors"]["frameGlow"]["targetGlow"]["class"] = false
	E.db["unitframe"]["colors"]["healPrediction"]["absorbs"]["a"] = 1
	E.db["unitframe"]["colors"]["healPrediction"]["absorbs"]["b"] = 1
	E.db["unitframe"]["colors"]["healPrediction"]["absorbs"]["g"] = 0.86274516582489
	E.db["unitframe"]["colors"]["healPrediction"]["absorbs"]["r"] = 0.47450983524323
	E.db["unitframe"]["colors"]["healPrediction"]["healAbsorbs"]["a"] = 1
	E.db["unitframe"]["colors"]["healPrediction"]["healAbsorbs"]["b"] = 0.21960785984993
	E.db["unitframe"]["colors"]["healPrediction"]["healAbsorbs"]["g"] = 0.21960785984993
	E.db["unitframe"]["colors"]["healPrediction"]["healAbsorbs"]["r"] = 0.63529413938522
	E.db["unitframe"]["colors"]["healPrediction"]["overabsorbs"]["a"] = 1
	E.db["unitframe"]["colors"]["healPrediction"]["overabsorbs"]["b"] = 1
	E.db["unitframe"]["colors"]["healPrediction"]["overhealabsorbs"]["a"] = 1
	E.db["unitframe"]["colors"]["healPrediction"]["overhealabsorbs"]["b"] = 0.21960785984993
	E.db["unitframe"]["colors"]["healPrediction"]["overhealabsorbs"]["g"] = 0.21960785984993
	E.db["unitframe"]["colors"]["healPrediction"]["overhealabsorbs"]["r"] = 0.63529413938522
	E.db["unitframe"]["colors"]["healPrediction"]["personal"]["b"] = 0.50196078431373
	E.db["unitframe"]["colors"]["health"]["b"] = 0.12549020349979
	E.db["unitframe"]["colors"]["health"]["g"] = 0.12549020349979
	E.db["unitframe"]["colors"]["health"]["r"] = 0.12549020349979
	E.db["unitframe"]["colors"]["health_backdrop"]["b"] = 0.30196079611778
	E.db["unitframe"]["colors"]["health_backdrop"]["g"] = 0.30196079611778
	E.db["unitframe"]["colors"]["health_backdrop"]["r"] = 0.30196079611778
	E.db["unitframe"]["colors"]["power"]["ENERGY"]["b"] = 0.10196079313755
	E.db["unitframe"]["colors"]["power"]["ENERGY"]["g"] = 0.85098046064377
	E.db["unitframe"]["colors"]["power"]["FOCUS"]["b"] = 0.25098040699959
	E.db["unitframe"]["colors"]["power"]["FOCUS"]["g"] = 0.50196081399918
	E.db["unitframe"]["colors"]["power"]["FURY"]["b"] = 0.99215692281723
	E.db["unitframe"]["colors"]["power"]["FURY"]["g"] = 0.258823543787
	E.db["unitframe"]["colors"]["power"]["FURY"]["r"] = 0.78823536634445
	E.db["unitframe"]["colors"]["power"]["INSANITY"]["b"] = 0.80000007152557
	E.db["unitframe"]["colors"]["power"]["INSANITY"]["r"] = 0.40000003576279
	E.db["unitframe"]["colors"]["power"]["MANA"]["b"] = 0.90196084976196
	E.db["unitframe"]["colors"]["power"]["MANA"]["g"] = 0.79215693473816
	E.db["unitframe"]["colors"]["power"]["MANA"]["r"] = 0.04313725605607
	E.db["unitframe"]["colors"]["power"]["PAIN"]["g"] = 0.61176472902298
	E.db["unitframe"]["colors"]["power"]["RAGE"]["b"] = 0.30196079611778
	E.db["unitframe"]["colors"]["power"]["RAGE"]["g"] = 0.20000001788139
	E.db["unitframe"]["colors"]["power"]["RAGE"]["r"] = 0.90196084976196
	E.db["unitframe"]["colors"]["power"]["RUNIC_POWER"]["b"] = 0.60000002384186
	E.db["unitframe"]["colors"]["power"]["RUNIC_POWER"]["g"] = 0.45098042488098
	E.db["unitframe"]["colors"]["power"]["RUNIC_POWER"]["r"] = 0.34901961684227
	E.db["unitframe"]["colors"]["power_backdrop"]["b"] = 0.30196079611778
	E.db["unitframe"]["colors"]["power_backdrop"]["g"] = 0.30196079611778
	E.db["unitframe"]["colors"]["power_backdrop"]["r"] = 0.30196079611778
	E.db["unitframe"]["colors"]["reaction"]["BAD"]["b"] = 0.21960785984993
	E.db["unitframe"]["colors"]["reaction"]["BAD"]["g"] = 0.21960785984993
	E.db["unitframe"]["colors"]["reaction"]["BAD"]["r"] = 0.63529413938522
	E.db["unitframe"]["colors"]["reaction"]["GOOD"]["b"] = 0.5137255191803
	E.db["unitframe"]["colors"]["reaction"]["GOOD"]["g"] = 0.78039222955704
	E.db["unitframe"]["colors"]["reaction"]["GOOD"]["r"] = 0.50588238239288
	E.db["unitframe"]["colors"]["reaction"]["NEUTRAL"]["b"] = 0.027450982481241
	E.db["unitframe"]["colors"]["reaction"]["NEUTRAL"]["g"] = 0.77647066116333
	E.db["unitframe"]["colors"]["reaction"]["NEUTRAL"]["r"] = 1
	E.db["unitframe"]["colors"]["tapped"]["b"] = 0.43137258291245
	E.db["unitframe"]["colors"]["tapped"]["g"] = 0.43137258291245
	E.db["unitframe"]["colors"]["tapped"]["r"] = 0.43137258291245

	-- Focus 20250926
	if not E.Classic then
		E.db["unitframe"]["units"]["focus"]["CombatIcon"]["texture"] = "ThezUI"
		E.db["unitframe"]["units"]["focus"]["aurabar"]["detachedWidth"] = 270
		E.db["unitframe"]["units"]["focus"]["aurabar"]["maxBars"] = 6
		E.db["unitframe"]["units"]["focus"]["auras"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["auras"]["sourceText"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["buffIndicator"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["buffs"]["anchorPoint"] = "TOPLEFT"
		E.db["unitframe"]["units"]["focus"]["buffs"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["buffs"]["height"] = 24
		E.db["unitframe"]["units"]["focus"]["buffs"]["keepSizeRatio"] = false
		E.db["unitframe"]["units"]["focus"]["buffs"]["maxDuration"] = 0
		E.db["unitframe"]["units"]["focus"]["buffs"]["perrow"] = 5
		E.db["unitframe"]["units"]["focus"]["buffs"]["priority"] = "Blacklist,Personal,nonPersonal"
		E.db["unitframe"]["units"]["focus"]["buffs"]["sizeOverride"] = 24
		E.db["unitframe"]["units"]["focus"]["buffs"]["sourceText"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["buffs"]["spacing"] = 6
		E.db["unitframe"]["units"]["focus"]["buffs"]["xOffset"] = -1
		E.db["unitframe"]["units"]["focus"]["buffs"]["yOffset"] = 6
		E.db["unitframe"]["units"]["focus"]["castbar"]["customTextFont"]["enable"] = true
		E.db["unitframe"]["units"]["focus"]["castbar"]["customTextFont"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["castbar"]["customTimeFont"]["enable"] = true
		E.db["unitframe"]["units"]["focus"]["castbar"]["customTimeFont"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["castbar"]["height"] = 16
		E.db["unitframe"]["units"]["focus"]["castbar"]["iconAttached"] = false
		E.db["unitframe"]["units"]["focus"]["castbar"]["iconAttachedTo"] = "Castbar"
		E.db["unitframe"]["units"]["focus"]["castbar"]["iconSize"] = 26
		E.db["unitframe"]["units"]["focus"]["castbar"]["iconXOffset"] = -7
		E.db["unitframe"]["units"]["focus"]["castbar"]["textColor"]["b"] = 1
		E.db["unitframe"]["units"]["focus"]["castbar"]["textColor"]["g"] = 1
		E.db["unitframe"]["units"]["focus"]["castbar"]["textColor"]["r"] = 1
		E.db["unitframe"]["units"]["focus"]["castbar"]["width"] = 136
		E.db["unitframe"]["units"]["focus"]["castbar"]["xOffsetText"] = 2
		E.db["unitframe"]["units"]["focus"]["castbar"]["xOffsetTime"] = -2
		E.db["unitframe"]["units"]["focus"]["colorOverride"] = "FORCE_ON"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"]["attachTextTo"] = "Health"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"]["enable"] = true
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"]["justifyH"] = "RIGHT"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"]["size"] = 15
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"]["text_format"] = "[Thezdin:perhp]"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"]["xOffset"] = -8
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Health"]["yOffset"] = 0
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"]["attachTextTo"] = "Health"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"]["enable"] = true
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"]["justifyH"] = "LEFT"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"]["size"] = 15
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"]["text_format"] =
		"[health:current:shortvalue]"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"]["xOffset"] = 4
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:HealthCurrent"]["yOffset"] = 0
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"]["attachTextTo"] = "Power"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"]["enable"] = true
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"]["justifyH"] = "LEFT"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"]["size"] = 16
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"]["text_format"] = "[classcolor][Thezdin:name]"
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"]["xOffset"] = 4
		E.db["unitframe"]["units"]["focus"]["customTexts"]["Focus:Name"]["yOffset"] = 36
		E.db["unitframe"]["units"]["focus"]["debuffs"]["anchorPoint"] = "TOPLEFT"
		E.db["unitframe"]["units"]["focus"]["debuffs"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["debuffs"]["countFontSize"] = 18
		E.db["unitframe"]["units"]["focus"]["debuffs"]["countPosition"] = "TOP"
		E.db["unitframe"]["units"]["focus"]["debuffs"]["countYOffset"] = 12
		E.db["unitframe"]["units"]["focus"]["debuffs"]["growthX"] = "RIGHT"
		E.db["unitframe"]["units"]["focus"]["debuffs"]["height"] = 32
		E.db["unitframe"]["units"]["focus"]["debuffs"]["keepSizeRatio"] = false
		E.db["unitframe"]["units"]["focus"]["debuffs"]["maxDuration"] = 0
		E.db["unitframe"]["units"]["focus"]["debuffs"]["perrow"] = 4
		E.db["unitframe"]["units"]["focus"]["debuffs"]["priority"] =
		"Blacklist,Dispellable,Personal,RaidDebuffs,CCDebuffs,Friendly:Dispellable"
		E.db["unitframe"]["units"]["focus"]["debuffs"]["sizeOverride"] = 32
		E.db["unitframe"]["units"]["focus"]["debuffs"]["sourceText"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["focus"]["debuffs"]["spacing"] = 6
		E.db["unitframe"]["units"]["focus"]["debuffs"]["yOffset"] = 6
		E.db["unitframe"]["units"]["focus"]["disableTargetGlow"] = true
		E.db["unitframe"]["units"]["focus"]["healPrediction"]["absorbStyle"] = "WRAPPED"
		E.db["unitframe"]["units"]["focus"]["height"] = 37
		E.db["unitframe"]["units"]["focus"]["infoPanel"]["height"] = 20
		E.db["unitframe"]["units"]["focus"]["name"]["text_format"] = ""
		E.db["unitframe"]["units"]["focus"]["orientation"] = "RIGHT"
		E.db["unitframe"]["units"]["focus"]["portrait"]["overlayAlpha"] = 0.3
		E.db["unitframe"]["units"]["focus"]["power"]["detachedWidth"] = 268
		E.db["unitframe"]["units"]["focus"]["strataAndLevel"]["frameLevel"] = 2
		E.db["unitframe"]["units"]["focus"]["strataAndLevel"]["frameStrata"] = "HIGH"
		E.db["unitframe"]["units"]["focus"]["threatStyle"] = "NONE"
		E.db["unitframe"]["units"]["focus"]["width"] = 140
	end

	-- Boss 20250926
	if not E.Classic then
		E.db["unitframe"]["units"]["boss"]["auras"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["auras"]["sourceText"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["buffIndicator"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["buffIndicator"]["enable"] = false
		E.db["unitframe"]["units"]["boss"]["buffs"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["buffs"]["enable"] = false
		E.db["unitframe"]["units"]["boss"]["buffs"]["sourceText"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["castbar"]["customTextFont"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["castbar"]["customTimeFont"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["castbar"]["enable"] = false
		E.db["unitframe"]["units"]["boss"]["colorOverride"] = "FORCE_OFF"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"]["attachTextTo"] = "Health"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"]["enable"] = true
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"]["justifyH"] = "RIGHT"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"]["size"] = 15
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"]["text_format"] = "[Thezdin:perhp]"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"]["xOffset"] = -8
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Health"]["yOffset"] = 0
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"]["attachTextTo"] = "Health"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"]["enable"] = true
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"]["justifyH"] = "LEFT"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"]["size"] = 15
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"]["text_format"] =
		"[health:current:shortvalue]"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"]["xOffset"] = 4
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:HealthCurrent"]["yOffset"] = 0
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"]["attachTextTo"] = "Power"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"]["enable"] = true
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"]["justifyH"] = "LEFT"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"]["size"] = 16
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"]["text_format"] =
		"[Thezdin:raidmarker][classcolor][Thezdin:name]"
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"]["xOffset"] = 4
		E.db["unitframe"]["units"]["boss"]["customTexts"]["Boss:Name"]["yOffset"] = 36
		E.db["unitframe"]["units"]["boss"]["debuffs"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["debuffs"]["enable"] = false
		E.db["unitframe"]["units"]["boss"]["debuffs"]["sizeOverride"] = 48
		E.db["unitframe"]["units"]["boss"]["debuffs"]["sourceText"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["boss"]["debuffs"]["spacing"] = 6
		E.db["unitframe"]["units"]["boss"]["debuffs"]["xOffset"] = -7
		E.db["unitframe"]["units"]["boss"]["debuffs"]["yOffset"] = -1
		E.db["unitframe"]["units"]["boss"]["healPrediction"]["absorbStyle"] = "WRAPPED"
		E.db["unitframe"]["units"]["boss"]["healPrediction"]["enable"] = true
		E.db["unitframe"]["units"]["boss"]["health"]["text_format"] = ""
		E.db["unitframe"]["units"]["boss"]["height"] = 37
		E.db["unitframe"]["units"]["boss"]["name"]["text_format"] = ""
		E.db["unitframe"]["units"]["boss"]["power"]["text_format"] = ""
		E.db["unitframe"]["units"]["boss"]["privateAuras"]["enable"] = false
		E.db["unitframe"]["units"]["boss"]["raidicon"]["enable"] = false
		E.db["unitframe"]["units"]["boss"]["spacing"] = 8
		E.db["unitframe"]["units"]["boss"]["width"] = 210
	end

	-- Party  20250926
	E.db["unitframe"]["units"]["party"]["CombatIcon"]["texture"] = "ThezUI"
	E.db["unitframe"]["units"]["party"]["ROLE2"] = "DAMAGER"
	E.db["unitframe"]["units"]["party"]["ROLE3"] = "HEALER"
	E.db["unitframe"]["units"]["party"]["auras"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["auras"]["sourceText"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["buffIndicator"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["buffIndicator"]["enable"] = false
	E.db["unitframe"]["units"]["party"]["buffs"]["anchorPoint"] = "TOP"
	E.db["unitframe"]["units"]["party"]["buffs"]["attachTo"] = "HEALTH"
	E.db["unitframe"]["units"]["party"]["buffs"]["clickThrough"] = true
	E.db["unitframe"]["units"]["party"]["buffs"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["buffs"]["countFontSize"] = 18
	E.db["unitframe"]["units"]["party"]["buffs"]["countPosition"] = "TOP"
	E.db["unitframe"]["units"]["party"]["buffs"]["countYOffset"] = 10
	E.db["unitframe"]["units"]["party"]["buffs"]["enable"] = true
	E.db["unitframe"]["units"]["party"]["buffs"]["growthX"] = "LEFT"
	E.db["unitframe"]["units"]["party"]["buffs"]["perrow"] = 3
	E.db["unitframe"]["units"]["party"]["buffs"]["priority"] =
	"Warrior_DefensivesOnRaidFrames,Paladin_DefensivesOnRaidFrames,Hunter_DefensivesOnRaidFrames,Rogue_DefensivesOnRaidFrames,Priest_DefensivesOnRaidFrames,DeathKnight_DefensivesOnRaidFrames,Shaman_DefensivesOnRaidFrames,Mage_DefensivesOnRaidFrames,Warlock_DefensivesOnRaidFrames,Monk_DefensivesOnRaidFrames,Druid_DefensivesOnRaidFrames,DemonHunter_DefensivesOnRaidFrames,Evoker_DefensivesOnRaidFrames,Misc_DefensivesOnRaidFrames"
	E.db["unitframe"]["units"]["party"]["buffs"]["sizeOverride"] = 28
	E.db["unitframe"]["units"]["party"]["buffs"]["sourceText"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["buffs"]["sourceText"]["length"] = 8
	E.db["unitframe"]["units"]["party"]["buffs"]["spacing"] = 6
	E.db["unitframe"]["units"]["party"]["buffs"]["strataAndLevel"]["frameStrata"] = "HIGH"
	E.db["unitframe"]["units"]["party"]["buffs"]["strataAndLevel"]["useCustomStrata"] = true
	E.db["unitframe"]["units"]["party"]["buffs"]["yOffset"] = -20
	E.db["unitframe"]["units"]["party"]["castbar"]["customTextFont"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["castbar"]["customTimeFont"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["classbar"]["altPowerTextFormat"] = ""
	E.db["unitframe"]["units"]["party"]["classbar"]["enable"] = false
	E.db["unitframe"]["units"]["party"]["colorOverride"] = "FORCE_OFF"

	if E.Retail then
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"]["attachTextTo"] = "Health"
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"]["enable"] = true
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"]["justifyH"] = "CENTER"
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"]["size"] = 14
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"]["text_format"] =
		"||cFFa23838[healabsorbs]||r"
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"]["xOffset"] = 0
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:HealAbsorb"]["yOffset"] = -22
	end

	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["attachTextTo"] = "Health"
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["enable"] = true
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["justifyH"] = "CENTER"
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["size"] = 25

	if E.Retail then
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["text_format"] =
		"||cffffc607[Thezdin:perhp]||r"
	elseif E.Classic or E.Mists then
		E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["text_format"] = "||cffffc607[perhp]||r"
	end

	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["xOffset"] = 0
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Health"]["yOffset"] = 0
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"]["attachTextTo"] = "Health"
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"]["enable"] = true
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"]["justifyH"] = "LEFT"
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"]["size"] = 17
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"]["text_format"] =
	"[classcolor][Thezdin:role][name:short][Thezdin:leader][Thezdin:raidmarker]"
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"]["xOffset"] = 2
	E.db["unitframe"]["units"]["party"]["customTexts"]["Party:Name"]["yOffset"] = 30
	E.db["unitframe"]["units"]["party"]["debuffs"]["anchorPoint"] = "BOTTOMLEFT"
	E.db["unitframe"]["units"]["party"]["debuffs"]["attachTo"] = "HEALTH"
	E.db["unitframe"]["units"]["party"]["debuffs"]["clickThrough"] = true
	E.db["unitframe"]["units"]["party"]["debuffs"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["debuffs"]["countFontSize"] = 18
	E.db["unitframe"]["units"]["party"]["debuffs"]["countPosition"] = "TOP"
	E.db["unitframe"]["units"]["party"]["debuffs"]["countYOffset"] = 10
	E.db["unitframe"]["units"]["party"]["debuffs"]["maxDuration"] = 0
	E.db["unitframe"]["units"]["party"]["debuffs"]["perrow"] = 3
	E.db["unitframe"]["units"]["party"]["debuffs"]["priority"] = "Blacklist,Dispellable,RaidDebuffs"
	E.db["unitframe"]["units"]["party"]["debuffs"]["sizeOverride"] = 35
	E.db["unitframe"]["units"]["party"]["debuffs"]["sortMethod"] = "INDEX"
	E.db["unitframe"]["units"]["party"]["debuffs"]["sourceText"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["debuffs"]["spacing"] = 6
	E.db["unitframe"]["units"]["party"]["debuffs"]["xOffset"] = 3
	E.db["unitframe"]["units"]["party"]["debuffs"]["yOffset"] = 3
	E.db["unitframe"]["units"]["party"]["groupBy"] = "ROLE"
	E.db["unitframe"]["units"]["party"]["growthDirection"] = "DOWN_LEFT"
	E.db["unitframe"]["units"]["party"]["healPrediction"]["absorbStyle"] = "WRAPPED"
	E.db["unitframe"]["units"]["party"]["healPrediction"]["enable"] = true
	E.db["unitframe"]["units"]["party"]["health"]["text_format"] = ""
	E.db["unitframe"]["units"]["party"]["height"] = 85
	E.db["unitframe"]["units"]["party"]["horizontalSpacing"] = -1
	E.db["unitframe"]["units"]["party"]["name"]["position"] = "TOPLEFT"
	E.db["unitframe"]["units"]["party"]["name"]["text_format"] = ""
	E.db["unitframe"]["units"]["party"]["petsGroup"]["buffIndicator"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["power"]["enable"] = false
	E.db["unitframe"]["units"]["party"]["power"]["text_format"] = ""
	E.db["unitframe"]["units"]["party"]["privateAuras"]["enable"] = false
	E.db["unitframe"]["units"]["party"]["raidRoleIcons"]["enable"] = false
	E.db["unitframe"]["units"]["party"]["raidicon"]["enable"] = false
	E.db["unitframe"]["units"]["party"]["rdebuffs"]["enable"] = false
	E.db["unitframe"]["units"]["party"]["rdebuffs"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["party"]["rdebuffs"]["showDispellableDebuff"] = false
	E.db["unitframe"]["units"]["party"]["readycheckIcon"]["position"] = "CENTER"
	E.db["unitframe"]["units"]["party"]["readycheckIcon"]["size"] = 40
	E.db["unitframe"]["units"]["party"]["resurrectIcon"]["size"] = 40
	E.db["unitframe"]["units"]["party"]["roleIcon"]["enable"] = false
	E.db["unitframe"]["units"]["party"]["summonIcon"]["size"] = 40
	E.db["unitframe"]["units"]["party"]["targetsGroup"]["threatStyle"] = "HEALTHBORDER"
	E.db["unitframe"]["units"]["party"]["threatPrimary"] = false
	E.db["unitframe"]["units"]["party"]["threatStyle"] = "HEALTHBORDER"
	E.db["unitframe"]["units"]["party"]["visibility"] = "[@raid6,exists] hide;show"
	E.db["unitframe"]["units"]["party"]["width"] = 166

	-- Player  20250926
	E.db["movers"]["ElvUF_PlayerMover"] = "BOTTOM,ElvUIParent,BOTTOM,-305,357"
	E.db["unitframe"]["units"]["player"]["CombatIcon"]["texture"] = "ThezUI"
	E.db["unitframe"]["units"]["player"]["RestIcon"]["enable"] = false
	E.db["unitframe"]["units"]["player"]["RestIcon"]["texture"] = "ThezUI"
	E.db["unitframe"]["units"]["player"]["aurabar"]["enable"] = false
	E.db["unitframe"]["units"]["player"]["auras"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["auras"]["sourceText"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["buffIndicator"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["buffs"]["attachTo"] = "FRAME"
	E.db["unitframe"]["units"]["player"]["buffs"]["clickThrough"] = true
	E.db["unitframe"]["units"]["player"]["buffs"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["buffs"]["countFontSize"] = 18
	E.db["unitframe"]["units"]["player"]["buffs"]["countPosition"] = "TOP"
	E.db["unitframe"]["units"]["player"]["buffs"]["countYOffset"] = 12
	E.db["unitframe"]["units"]["player"]["buffs"]["height"] = 32
	E.db["unitframe"]["units"]["player"]["buffs"]["keepSizeRatio"] = false
	E.db["unitframe"]["units"]["player"]["buffs"]["perrow"] = 4
	E.db["unitframe"]["units"]["player"]["buffs"]["sizeOverride"] = 32
	E.db["unitframe"]["units"]["player"]["buffs"]["sourceText"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["buffs"]["spacing"] = 6
	E.db["unitframe"]["units"]["player"]["buffs"]["xOffset"] = -1
	E.db["unitframe"]["units"]["player"]["buffs"]["yOffset"] = 6
	E.db["unitframe"]["units"]["player"]["castbar"]["customTextFont"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["castbar"]["customTimeFont"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["castbar"]["enable"] = false
	E.db["unitframe"]["units"]["player"]["castbar"]["width"] = 140
	E.db["unitframe"]["units"]["player"]["classbar"]["enable"] = false
	E.db["unitframe"]["units"]["player"]["colorOverride"] = "FORCE_ON"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["attachTextTo"] = "Health"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["enable"] = true
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["justifyH"] = "LEFT"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["size"] = 15
	if E.Retail then
		E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["text_format"] = "[Thezdin:perhp]"
	elseif E.Classic or E.Mists then
		E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["text_format"] = "[perhp]"
	end
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["xOffset"] = 8
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Health"]["yOffset"] = 0
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"]["attachTextTo"] = "Health"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"]["enable"] = true
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"]["justifyH"] = "RIGHT"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"]["size"] = 15
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"]["text_format"] =
	"[health:current:shortvalue]"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"]["xOffset"] = -4
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:HealthCurrent"]["yOffset"] = 0
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"]["attachTextTo"] = "Power"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"]["enable"] = true
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"]["justifyH"] = "LEFT"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"]["size"] = 16
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"]["text_format"] =
	"[classcolor][Thezdin:name][Thezdin:leader][Thezdin:raidmarker]"
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"]["xOffset"] = 4
	E.db["unitframe"]["units"]["player"]["customTexts"]["Player:Name"]["yOffset"] = 36
	E.db["unitframe"]["units"]["player"]["debuffs"]["attachTo"] = "BUFFS"
	E.db["unitframe"]["units"]["player"]["debuffs"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["debuffs"]["countFontSize"] = 18
	E.db["unitframe"]["units"]["player"]["debuffs"]["countPosition"] = "TOP"
	E.db["unitframe"]["units"]["player"]["debuffs"]["countYOffset"] = 12
	E.db["unitframe"]["units"]["player"]["debuffs"]["enable"] = false
	E.db["unitframe"]["units"]["player"]["debuffs"]["height"] = 32
	E.db["unitframe"]["units"]["player"]["debuffs"]["keepSizeRatio"] = false
	E.db["unitframe"]["units"]["player"]["debuffs"]["perrow"] = 4
	E.db["unitframe"]["units"]["player"]["debuffs"]["sizeOverride"] = 32
	E.db["unitframe"]["units"]["player"]["debuffs"]["sourceText"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["player"]["debuffs"]["spacing"] = 6
	E.db["unitframe"]["units"]["player"]["debuffs"]["yOffset"] = 6
	E.db["unitframe"]["units"]["player"]["disableMouseoverGlow"] = true
	E.db["unitframe"]["units"]["player"]["enable"] = false
	E.db["unitframe"]["units"]["player"]["fader"]["casting"] = false
	E.db["unitframe"]["units"]["player"]["fader"]["combat"] = false
	E.db["unitframe"]["units"]["player"]["fader"]["health"] = false
	E.db["unitframe"]["units"]["player"]["fader"]["hover"] = false
	E.db["unitframe"]["units"]["player"]["fader"]["instanceDifficulties"]["none"] = true
	E.db["unitframe"]["units"]["player"]["fader"]["instanceDifficulties"]["raidHeroic"] = true
	E.db["unitframe"]["units"]["player"]["fader"]["instanceDifficulties"]["raidMythic"] = true
	E.db["unitframe"]["units"]["player"]["fader"]["instanceDifficulties"]["raidNormal"] = true
	E.db["unitframe"]["units"]["player"]["fader"]["minAlpha"] = 0
	E.db["unitframe"]["units"]["player"]["fader"]["playertarget"] = false
	E.db["unitframe"]["units"]["player"]["fader"]["power"] = false
	E.db["unitframe"]["units"]["player"]["fader"]["smooth"] = 0
	E.db["unitframe"]["units"]["player"]["fader"]["vehicle"] = false
	E.db["unitframe"]["units"]["player"]["healPrediction"]["absorbStyle"] = "WRAPPED"
	E.db["unitframe"]["units"]["player"]["health"]["position"] = "RIGHT"
	E.db["unitframe"]["units"]["player"]["health"]["text_format"] = ""
	E.db["unitframe"]["units"]["player"]["health"]["xOffset"] = -2
	E.db["unitframe"]["units"]["player"]["height"] = 37
	E.db["unitframe"]["units"]["player"]["portrait"]["overlayAlpha"] = 0.3
	E.db["unitframe"]["units"]["player"]["power"]["detachedWidth"] = 268
	E.db["unitframe"]["units"]["player"]["power"]["position"] = "LEFT"
	E.db["unitframe"]["units"]["player"]["power"]["text_format"] = ""
	E.db["unitframe"]["units"]["player"]["power"]["xOffset"] = 2
	E.db["unitframe"]["units"]["player"]["pvp"]["position"] = "CENTER"
	E.db["unitframe"]["units"]["player"]["raidRoleIcons"]["enable"] = false
	E.db["unitframe"]["units"]["player"]["raidicon"]["enable"] = false
	E.db["unitframe"]["units"]["player"]["resurrectIcon"]["enable"] = false
	E.db["unitframe"]["units"]["player"]["smartAuraPosition"] = "FLUID_DEBUFFS_ON_BUFFS"
	E.db["unitframe"]["units"]["player"]["strataAndLevel"]["frameLevel"] = 2
	E.db["unitframe"]["units"]["player"]["strataAndLevel"]["frameStrata"] = "HIGH"
	E.db["unitframe"]["units"]["player"]["threatStyle"] = "NONE"
	E.db["unitframe"]["units"]["player"]["width"] = 140

	--Target  20250926
	E.db["unitframe"]["units"]["target"]["CombatIcon"]["texture"] = "ThezUI"
	E.db["unitframe"]["units"]["target"]["aurabar"]["enable"] = false
	E.db["unitframe"]["units"]["target"]["auras"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["auras"]["sourceText"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["buffIndicator"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["buffs"]["anchorPoint"] = "TOPLEFT"
	E.db["unitframe"]["units"]["target"]["buffs"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["buffs"]["countFontSize"] = 18
	E.db["unitframe"]["units"]["target"]["buffs"]["countPosition"] = "TOP"
	E.db["unitframe"]["units"]["target"]["buffs"]["countYOffset"] = 12
	E.db["unitframe"]["units"]["target"]["buffs"]["growthX"] = "RIGHT"
	E.db["unitframe"]["units"]["target"]["buffs"]["height"] = 32
	E.db["unitframe"]["units"]["target"]["buffs"]["keepSizeRatio"] = false
	E.db["unitframe"]["units"]["target"]["buffs"]["perrow"] = 4
	E.db["unitframe"]["units"]["target"]["buffs"]["sizeOverride"] = 32
	E.db["unitframe"]["units"]["target"]["buffs"]["sourceText"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["buffs"]["spacing"] = 6
	E.db["unitframe"]["units"]["target"]["buffs"]["xOffset"] = -1
	E.db["unitframe"]["units"]["target"]["buffs"]["yOffset"] = 6
	E.db["unitframe"]["units"]["target"]["castbar"]["customTextFont"]["enable"] = true
	E.db["unitframe"]["units"]["target"]["castbar"]["customTextFont"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["castbar"]["customTimeFont"]["enable"] = true
	E.db["unitframe"]["units"]["target"]["castbar"]["customTimeFont"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["castbar"]["height"] = 16
	E.db["unitframe"]["units"]["target"]["castbar"]["iconAttached"] = false
	E.db["unitframe"]["units"]["target"]["castbar"]["iconAttachedTo"] = "Castbar"
	E.db["unitframe"]["units"]["target"]["castbar"]["iconSize"] = 26
	E.db["unitframe"]["units"]["target"]["castbar"]["iconXOffset"] = -7
	E.db["unitframe"]["units"]["target"]["castbar"]["textColor"]["b"] = 1
	E.db["unitframe"]["units"]["target"]["castbar"]["textColor"]["g"] = 1
	E.db["unitframe"]["units"]["target"]["castbar"]["textColor"]["r"] = 1
	E.db["unitframe"]["units"]["target"]["castbar"]["width"] = 136
	E.db["unitframe"]["units"]["target"]["castbar"]["xOffsetText"] = 2
	E.db["unitframe"]["units"]["target"]["castbar"]["xOffsetTime"] = -2
	E.db["unitframe"]["units"]["target"]["colorOverride"] = "FORCE_ON"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["attachTextTo"] = "Health"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["enable"] = true
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["justifyH"] = "RIGHT"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["size"] = 15
	if E.Retail then
		E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["text_format"] = "[Thezdin:perhp]"
	elseif E.Classic or E.Mists then
		E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["text_format"] = "[perhp]"
	end
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["xOffset"] = -8
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Health"]["yOffset"] = 0
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"]["attachTextTo"] = "Health"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"]["enable"] = true
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"]["justifyH"] = "LEFT"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"]["size"] = 15
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"]["text_format"] =
	"[health:current:shortvalue]"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"]["xOffset"] = 4
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:HealthCurrent"]["yOffset"] = 0
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"]["attachTextTo"] = "Power"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"]["enable"] = true
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"]["justifyH"] = "LEFT"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"]["size"] = 16
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"]["text_format"] =
	"[classcolor][Thezdin:name][Thezdin:leader][Thezdin:raidmarker]"
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"]["xOffset"] = 4
	E.db["unitframe"]["units"]["target"]["customTexts"]["Target:Name"]["yOffset"] = 36
	E.db["unitframe"]["units"]["target"]["debuffs"]["anchorPoint"] = "TOPLEFT"
	E.db["unitframe"]["units"]["target"]["debuffs"]["countFont"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["debuffs"]["countFontSize"] = 18
	E.db["unitframe"]["units"]["target"]["debuffs"]["countPosition"] = "TOP"
	E.db["unitframe"]["units"]["target"]["debuffs"]["countYOffset"] = 12
	E.db["unitframe"]["units"]["target"]["debuffs"]["growthX"] = "RIGHT"
	E.db["unitframe"]["units"]["target"]["debuffs"]["height"] = 32
	E.db["unitframe"]["units"]["target"]["debuffs"]["keepSizeRatio"] = false
	E.db["unitframe"]["units"]["target"]["debuffs"]["maxDuration"] = 0
	E.db["unitframe"]["units"]["target"]["debuffs"]["perrow"] = 4
	E.db["unitframe"]["units"]["target"]["debuffs"]["priority"] =
	"Blacklist,Dispellable,Personal,RaidDebuffs,CCDebuffs,Friendly:Dispellable"
	E.db["unitframe"]["units"]["target"]["debuffs"]["sizeOverride"] = 32
	E.db["unitframe"]["units"]["target"]["debuffs"]["sourceText"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["target"]["debuffs"]["spacing"] = 6
	E.db["unitframe"]["units"]["target"]["debuffs"]["yOffset"] = 6
	E.db["unitframe"]["units"]["target"]["healPrediction"]["absorbStyle"] = "WRAPPED"
	E.db["unitframe"]["units"]["target"]["health"]["text_format"] = ""
	E.db["unitframe"]["units"]["target"]["height"] = 37
	E.db["unitframe"]["units"]["target"]["name"]["text_format"] = ""
	E.db["unitframe"]["units"]["target"]["portrait"]["overlayAlpha"] = 0.3
	E.db["unitframe"]["units"]["target"]["power"]["detachedWidth"] = 268
	E.db["unitframe"]["units"]["target"]["power"]["text_format"] = ""
	E.db["unitframe"]["units"]["target"]["raidRoleIcons"]["enable"] = false
	E.db["unitframe"]["units"]["target"]["raidicon"]["enable"] = false
	E.db["unitframe"]["units"]["target"]["resurrectIcon"]["enable"] = false
	E.db["unitframe"]["units"]["target"]["smartAuraPosition"] = "FLUID_DEBUFFS_ON_BUFFS"
	E.db["unitframe"]["units"]["target"]["strataAndLevel"]["frameLevel"] = 2
	E.db["unitframe"]["units"]["target"]["strataAndLevel"]["frameStrata"] = "HIGH"
	E.db["unitframe"]["units"]["target"]["threatStyle"] = "NONE"
	E.db["unitframe"]["units"]["target"]["width"] = 140


	E.db["unitframe"]["units"]["targettarget"]["enable"] = false
	E.db["unitframe"]["units"]["targettarget"]["colorOverride"] = "FORCE_ON"
	E.db["unitframe"]["units"]["targettarget"]["customTexts"]["TargetTarget:Name"]["attachTextTo"] = "Power"
	E.db["unitframe"]["units"]["targettarget"]["customTexts"]["TargetTarget:Name"]["font"] = "Expressway"
	E.db["unitframe"]["units"]["targettarget"]["customTexts"]["TargetTarget:Name"]["fontOutline"] = "OUTLINE"
	E.db["unitframe"]["units"]["targettarget"]["customTexts"]["TargetTarget:Name"]["justifyH"] = "LEFT"
	E.db["unitframe"]["units"]["targettarget"]["customTexts"]["TargetTarget:Name"]["size"] = 15
	E.db["unitframe"]["units"]["targettarget"]["customTexts"]["TargetTarget:Name"]["text_format"] =
	"[classcolor][Thezdin:name]"
	E.db["unitframe"]["units"]["targettarget"]["customTexts"]["TargetTarget:Name"]["xOffset"] = 2
	E.db["unitframe"]["units"]["targettarget"]["customTexts"]["TargetTarget:Name"]["yOffset"] = 28
	E.db["unitframe"]["units"]["targettarget"]["height"] = 28
	E.db["unitframe"]["units"]["targettarget"]["name"]["text_format"] = ""
	E.db["unitframe"]["units"]["targettarget"]["power"]["height"] = 6

	-- Blacklist auras.
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"] = E.global["unitframe"]["aurafilters"]["Blacklist"]
		["spells"] or {}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][25771] = { ["enable"] = false }
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][264689] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][371070] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][374609] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][382912] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][387441] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][387847] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][390435] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][407475] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][426897] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][449042] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][440313] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][441795] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][449042] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][463767] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}
	E.global["unitframe"]["aurafilters"]["Blacklist"]["spells"][245102] = {
		["enable"] = true,
		["priority"] = 0,
		["stackThreshold"] = 0
	}


	-- Thezdin Plugin (Modules) 20250926

	-- Rectangle Minimap 20250926
	E.db["Thezdin"]["minimap"]["Rectangle"] = true

	-- Minimap Buttons 20250926
	E.db["Thezdin"]["minimapbutton"]["enable"] = true
	E.db["Thezdin"]["minimapbutton"]["skinStyle"] = 'HORIZONTAL'
	E.db["Thezdin"]["minimapbutton"]["layoutDirection"] = 'NORMAL'
	E.db["Thezdin"]["minimapbutton"]["backdrop"] = false
	E.db["Thezdin"]["minimapbutton"]["buttonSize"] = 40
	E.db["Thezdin"]["minimapbutton"]["mouseover"] = false
	E.db["Thezdin"]["minimapbutton"]["border"] = true
	E.db["Thezdin"]["minimapbutton"]["buttonsPerRow"] = 4

	-- Minimap Instance Difficulty 20250926
	E.db["Thezdin"]["minimapid"]["enable"] = true
	E.db["Thezdin"]["minimapid"]["hideBlizzard"] = true
	E.db["Thezdin"]["minimapid"]["align"] = "RIGHT"
	E.db["Thezdin"]["minimapid"]["font"]["name"] = "Expressway"
	E.db["Thezdin"]["minimapid"]["font"]["size"] = 20
	E.db["Thezdin"]["minimapid"]["font"]["style"] = "OUTLINE"

	-- Overshield Absorb 20250926
	E.db["Thezdin"]["overshield"]["Absorb"] = true

	-- Custom Health Backdrop  20250926
	E.db["Thezdin"]["cbackdrop"]["Backdrop"] = true
	E.db["Thezdin"]["cbackdrop"]["customtexture"] = 'Health Background'

	-- Thezdin Plugin (Borders)  20250926
	E.db["Thezdin"]["border"]["Arena"] = true
	E.db["Thezdin"]["border"]["Arenasep"] = true
	E.db["Thezdin"]["border"]["AssistUnits"] = true
	E.db["Thezdin"]["border"]["Boss"] = true
	E.db["Thezdin"]["border"]["Bosssep"] = true
	E.db["Thezdin"]["border"]["Focus"] = true
	E.db["Thezdin"]["border"]["Focussep"] = true
	E.db["Thezdin"]["border"]["Party"] = true
	E.db["Thezdin"]["border"]["Partysep"] = true
	E.db["Thezdin"]["border"]["Pet"] = true
	E.db["Thezdin"]["border"]["Petsep"] = true
	E.db["Thezdin"]["border"]["Player"] = true
	E.db["Thezdin"]["border"]["Playersep"] = true
	E.db["Thezdin"]["border"]["Target"] = true
	E.db["Thezdin"]["border"]["TargetofTarget"] = true
	E.db["Thezdin"]["border"]["TargetofTargetsep"] = true
	E.db["Thezdin"]["border"]["Targetsep"] = true
	E.db["Thezdin"]["border"]["focuspor"] = true
	E.db["Thezdin"]["border"]["playerpor"] = true
	E.db["Thezdin"]["border"]["playerporframelevel"] = 1
	E.db["Thezdin"]["border"]["targetpor"] = true
	E.db["Thezdin"]["border"]["targettargetpor"] = true

	-- unitframe glowline. 20250926
	E.db["Thezdin"]["unitframe"]["unitFramesGlowline"] = true
	E.db["Thezdin"]["unitframe"]["unitFramesGlowlineWidth"] = 5

	-- Custom Target Border 20250926
	E.db["Thezdin"]["targetGlow"]["foreground"] = true

	-- QoL 20250926
	E.db["Thezdin"]["qualityOfLife"]["driveButton"] = true
	E.db["Thezdin"]["qualityOfLife"]["mplusimprovements"] = true

	-- Portraits 20250926
	E.db["Thezdin"]["portraits"]["bossBorderColor"] = true
	E.db["Thezdin"]["portraits"]["bossMirror"] = true
	E.db["Thezdin"]["portraits"]["bosspor"] = true
	E.db["Thezdin"]["portraits"]["focusBorderColor"] = true
	E.db["Thezdin"]["portraits"]["focusMirror"] = true
	E.db["Thezdin"]["portraits"]["focusPosition"] = "LEFT"
	E.db["Thezdin"]["portraits"]["focuspor"] = true
	E.db["Thezdin"]["portraits"]["petPosition"] = "right"
	E.db["Thezdin"]["portraits"]["playerBorderColor"] = true
	E.db["Thezdin"]["portraits"]["playerPosition"] = "left"
	E.db["Thezdin"]["portraits"]["playerpor"] = true
	E.db["Thezdin"]["portraits"]["targetBorderColor"] = true
	E.db["Thezdin"]["portraits"]["targetMirror"] = true
	E.db["Thezdin"]["portraits"]["targetpor"] = true
	E.db["Thezdin"]["portraits"]["targettargetPosition"] = "right"

	-- Thezdin Plugin (Skins) 20250926
	--Blizzard 20250926
	E.db["Thezdin"]["skins"]["addonList"] = true
	E.db["Thezdin"]["skins"]["auctionHouse"] = true
	E.db["Thezdin"]["skins"]["bags"] = true
	E.db["Thezdin"]["skins"]["bgmap"] = true
	E.db["Thezdin"]["skins"]["bgscore"] = true
	E.db["Thezdin"]["skins"]["binding"] = true
	E.db["Thezdin"]["skins"]["blizzardOptions"] = true
	E.db["Thezdin"]["skins"]["channels"] = true
	E.db["Thezdin"]["skins"]["character"] = true
	E.db["Thezdin"]["skins"]["communities"] = true
	E.db["Thezdin"]["skins"]["debugTools"] = true
	E.db["Thezdin"]["skins"]["dressingRoom"] = true
	E.db["Thezdin"]["skins"]["eventTrace"] = true
	E.db["Thezdin"]["skins"]["friends"] = true
	E.db["Thezdin"]["skins"]["gossip"] = true
	E.db["Thezdin"]["skins"]["guildControl"] = true
	E.db["Thezdin"]["skins"]["guildRegistrar"] = true
	E.db["Thezdin"]["skins"]["help"] = true
	E.db["Thezdin"]["skins"]["inspect"] = true
	E.db["Thezdin"]["skins"]["inputMethodEditor"] = true
	E.db["Thezdin"]["skins"]["lookingForGroup"] = true
	E.db["Thezdin"]["skins"]["loot"] = true
	E.db["Thezdin"]["skins"]["macro"] = true
	E.db["Thezdin"]["skins"]["mail"] = true
	E.db["Thezdin"]["skins"]["merchant"] = true
	E.db["Thezdin"]["skins"]["mirrorTimers"] = true
	E.db["Thezdin"]["skins"]["misc"] = true
	E.db["Thezdin"]["skins"]["petition"] = true
	E.db["Thezdin"]["skins"]["quest"] = true
	E.db["Thezdin"]["skins"]["questChoice"] = true
	E.db["Thezdin"]["skins"]["raid"] = true
	E.db["Thezdin"]["skins"]["itemSocketing"] = true
	E.db["Thezdin"]["skins"]["spellBook"] = true
	E.db["Thezdin"]["skins"]["stable"] = true
	E.db["Thezdin"]["skins"]["tabard"] = true
	E.db["Thezdin"]["skins"]["talent"] = true
	E.db["Thezdin"]["skins"]["flightMap"] = true
	E.db["Thezdin"]["skins"]["taxi"] = true
	E.db["Thezdin"]["skins"]["timeManager"] = true
	E.db["Thezdin"]["skins"]["tooltips"] = true
	E.db["Thezdin"]["skins"]["trade"] = true
	E.db["Thezdin"]["skins"]["tradeskill"] = true
	E.db["Thezdin"]["skins"]["trainer"] = true
	E.db["Thezdin"]["skins"]["tutorial"] = true
	E.db["Thezdin"]["skins"]["worldMap"] = true

	if E.Mists or E.Retail then
		E.db["Thezdin"]["skins"]["achievementFrame"] = true
		E.db["Thezdin"]["skins"]["alertframes"] = true
		E.db["Thezdin"]["skins"]["archaeology"] = true
		E.db["Thezdin"]["skins"]["barbershop"] = true
		E.db["Thezdin"]["skins"]["calendar"] = true
		E.db["Thezdin"]["skins"]["collections"] = true
		E.db["Thezdin"]["skins"]["encounterJournal"] = true
		E.db["Thezdin"]["skins"]["guildBank"] = true
		E.db["Thezdin"]["skins"]["pvp"] = true
		E.db["Thezdin"]["skins"]["petBattle"] = true
		E.db["Thezdin"]["skins"]["transmogrify"] = true
	end

	if not E.Retail then
		E.db["Thezdin"]["skins"]["questTimers"] = true
	end

	if E.Retail then
		E.db["Thezdin"]["skins"]["adventureMap"] = true
		E.db["Thezdin"]["skins"]["alliedRaces"] = true
		E.db["Thezdin"]["skins"]["animaDiversionFrame"] = true
		E.db["Thezdin"]["skins"]["artifactFrame"] = true
		E.db["Thezdin"]["skins"]["azerite"] = true
		E.db["Thezdin"]["skins"]["azeriteEssence"] = true
		E.db["Thezdin"]["skins"]["azeriteRespec"] = true
		E.db["Thezdin"]["skins"]["blackMarket"] = true
		E.db["Thezdin"]["skins"]["campsites"] = true
		E.db["Thezdin"]["skins"]["chromieTime"] = true
		E.db["Thezdin"]["skins"]["cooldownManager"] = true
		E.db["Thezdin"]["skins"]["contribution"] = true
		E.db["Thezdin"]["skins"]["covenantPreview"] = true
		E.db["Thezdin"]["skins"]["covenantRenown"] = true
		E.db["Thezdin"]["skins"]["covenantSanctum"] = true
		E.db["Thezdin"]["skins"]["deathRecap"] = true
		E.db["Thezdin"]["skins"]["editModeManager"] = true
		E.db["Thezdin"]["skins"]["expansionLandingPage"] = true
		E.db["Thezdin"]["skins"]["garrison"] = true
		E.db["Thezdin"]["skins"]["genericTrait"] = true
		E.db["Thezdin"]["skins"]["gmChat"] = true
		E.db["Thezdin"]["skins"]["guide"] = true
		E.db["Thezdin"]["skins"]["guild"] = true
		E.db["Thezdin"]["skins"]["islandQueue"] = true
		E.db["Thezdin"]["skins"]["islandsPartyPose"] = true
		E.db["Thezdin"]["skins"]["itemInteraction"] = true
		E.db["Thezdin"]["skins"]["itemUpgrade"] = true
		E.db["Thezdin"]["skins"]["lfguild"] = true
		E.db["Thezdin"]["skins"]["losscontrol"] = true
		E.db["Thezdin"]["skins"]["majorFactions"] = true
		E.db["Thezdin"]["skins"]["nonraid"] = true
		E.db["Thezdin"]["skins"]["objectiveTracker"] = true
		E.db["Thezdin"]["skins"]["obliterum"] = true
		E.db["Thezdin"]["skins"]["orderHall"] = true
		E.db["Thezdin"]["skins"]["perksProgram"] = true
		E.db["Thezdin"]["skins"]["playerChoice"] = true
		E.db["Thezdin"]["skins"]["runeforge"] = true
		E.db["Thezdin"]["skins"]["scrappingMachine"] = true
		E.db["Thezdin"]["skins"]["soulbinds"] = true
		E.db["Thezdin"]["skins"]["talkinghead"] = true
		E.db["Thezdin"]["skins"]["torghastLevelPicker"] = true
		E.db["Thezdin"]["skins"]["voidstorage"] = true
		E.db["Thezdin"]["skins"]["weeklyRewards"] = true
		E.db["Thezdin"]["skins"]["ticketStatus"] = true
	elseif E.Mists then
		E.db["Thezdin"]["skins"]["arenaRegistrar"] = true
		E.db["Thezdin"]["skins"]["reforge"] = true
	elseif E.Classic then
		E.db["Thezdin"]["skins"]["engraving"] = true
		E.db["Thezdin"]["skins"]["battlefield"] = true
		E.db["Thezdin"]["skins"]["craft"] = true
	end


	-- Addons 20250926
	E.db["Thezdin"]["skins"]["BigWigs"] = true
	E.db["Thezdin"]["skins"]["Auctionator"] = true
	E.db["Thezdin"]["skins"]["BugSack"] = true
	E.db["Thezdin"]["skins"]["OmniCD"] = true
	E.db["Thezdin"]["skins"]["RareScanner"] = true
	E.db["Thezdin"]["skins"]["Weakauras"] = true
	E.db["Thezdin"]["skins"]["Baganator"] = true
	E.db["Thezdin"]["skins"]["Details"] = true
	E.db["Thezdin"]["skins"]["DBM-Core"] = true
	E.db["Thezdin"]["skins"]["Leatrix_Plus"] = true
	E.db["Thezdin"]["skins"]["OpenAll"] = true
	E.db["Thezdin"]["skins"]["RXPGuides"] = true
	E.db["Thezdin"]["skins"]["Atlas"] = true
	E.db["Thezdin"]["skins"]["SimpleAddonManager"] = true
	E.db["Thezdin"]["skins"]["OPie"] = true

	if E.Retail then
		E.db["Thezdin"]["skins"]["WarpDeplete"] = true
		E.db["Thezdin"]["skins"]["RaiderIO"] = true
		E.db["Thezdin"]["skins"]["Simulationcraft"] = true
		E.db["Thezdin"]["skins"]["MazeHelper"] = true
		E.db["Thezdin"]["skins"]["TalentTreeTweaks"] = true
		E.db["Thezdin"]["skins"]["TalentLoadoutsEx"] = true
		E.db["Thezdin"]["skins"]["ChoreTracker"] = true
	end

	if E.Classic then
		E.db["Thezdin"]["skins"]["Ranker"] = true
		E.db["Thezdin"]["skins"]["NovaSpellRankChecker"] = true
		E.db["Thezdin"]["skins"]["AtlasLootClassic"] = true
	end

	if E.Mists then
	end

	if E.Mists or E.Retail then
		E.db["Thezdin"]["skins"]["Hekili"] = true
	end

	if E.Classic or E.Mists then
		E.db["Thezdin"]["skins"]["ThreatClassic2"] = true
		E.db["Thezdin"]["skins"]["NovaWorldBuffs"] = true
		E.db["Thezdin"]["skins"]["WhatsTraining"] = true
		E.db["Thezdin"]["skins"]["LFGBulletinBoard"] = true
	end

	if E.Classic or E.Retail then
		E.db["Thezdin"]["skins"]["Spy"] = true
	end


	-- ElvUI Skins 20250926
	E.db["Thezdin"]["skins"]["actionBarsBackdrop"] = true
	E.db["Thezdin"]["skins"]["actionBarsButton"] = true
	E.db["Thezdin"]["skins"]["afk"] = true
	E.db["Thezdin"]["skins"]["altPowerBar"] = true
	E.db["Thezdin"]["skins"]["minimapAuras"] = true
	E.db["Thezdin"]["skins"]["chatDataPanels"] = true
	E.db["Thezdin"]["skins"]["castbar"] = true
	E.db["Thezdin"]["skins"]["chatPanels"] = true
	E.db["Thezdin"]["skins"]["chatVoicePanel"] = true
	E.db["Thezdin"]["skins"]["classBars"] = true
	E.db["Thezdin"]["skins"]["dataPanels"] = true
	E.db["Thezdin"]["skins"]["dataBars"] = true
	E.db["Thezdin"]["skins"]["lootRoll"] = true
	E.db["Thezdin"]["skins"]["options"] = true
	E.db["Thezdin"]["skins"]["panels"] = true
	E.db["Thezdin"]["skins"]["raidUtility"] = true
	E.db["Thezdin"]["skins"]["staticPopup"] = true
	E.db["Thezdin"]["skins"]["statusReport"] = true
	E.db["Thezdin"]["skins"]["totemTracker"] = true
	E.db["Thezdin"]["skins"]["tooltips"] = true
	E.db["Thezdin"]["skins"]["Minimap"] = true
	E.db["Thezdin"]["skins"]["nameplates"] = true
	E.db["Thezdin"]["skins"]["unitframeAuras"] = true


	-- Profiles 20250926
	if layout == 'main' then
		E.db["unitframe"]["units"]["player"]["enable"] = true
		E.db["unitframe"]["units"]["targettarget"]["enable"] = true

		-- Raid
		E.db["Thezdin"]["border"]["raiddps"] = true

		-- Raid 1
		E.db["unitframe"]["units"]["raid1"]["buffIndicator"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["colorOverride"] = "FORCE_ON"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["attachTextTo"] = "Health"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["enable"] = true
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["justifyH"] = "CENTER"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["size"] = 16
		if E.Retail then
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["text_format"] =
			"||cffffc607[Thezdin:perhp]||r"
		elseif E.Classic or E.Mists then
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["text_format"] = "||cffffc607[perhp]||r"
		end
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["xOffset"] = 0
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["yOffset"] = 0
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["attachTextTo"] = "Health"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["enable"] = true
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["justifyH"] = "LEFT"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["size"] = 13
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["text_format"] =
		"[group][classcolor][Thezdin:role][name:short][Thezdin:leader][Thezdin:raidmarker]"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["xOffset"] = 2
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["yOffset"] = 20

		E.db["unitframe"]["units"]["raid1"]["debuffs"]["clickThrough"] = true
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["countFontSize"] = 16
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["countPosition"] = "TOP"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["countYOffset"] = 8
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["enable"] = true
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["growthX"] = "LEFT"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["maxDuration"] = 0
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["perrow"] = 2
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["priority"] = "Blacklist,Dispellable,RaidDebuffs"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["sizeOverride"] = 32
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["sortMethod"] = "INDEX"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["spacing"] = 6
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["xOffset"] = 7
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["yOffset"] = -1

		E.db["unitframe"]["units"]["raid1"]["disableFocusGlow"] = true
		E.db["unitframe"]["units"]["raid1"]["groupsPerRowCol"] = 4
		E.db["unitframe"]["units"]["raid1"]["groupSpacing"] = 15

		E.db["unitframe"]["units"]["raid1"]["growthDirection"] = "DOWN_RIGHT"
		E.db["unitframe"]["units"]["raid1"]["healPrediction"]["absorbStyle"] = "WRAPPED"
		E.db["unitframe"]["units"]["raid1"]["healPrediction"]["enable"] = true
		E.db["unitframe"]["units"]["raid1"]["health"]["text_format"] = ""
		E.db["unitframe"]["units"]["raid1"]["height"] = 30
		E.db["unitframe"]["units"]["raid1"]["horizontalSpacing"] = 100
		E.db["unitframe"]["units"]["raid1"]["name"]["text_format"] = ""
		E.db["unitframe"]["units"]["raid1"]["numGroups"] = 8
		E.db["unitframe"]["units"]["raid1"]["orientation"] = "LEFT"
		E.db["unitframe"]["units"]["raid1"]["power"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["raidRoleIcons"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["raidicon"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["rdebuffs"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["rdebuffs"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["readycheckIcon"]["position"] = "CENTER"
		E.db["unitframe"]["units"]["raid1"]["readycheckIcon"]["size"] = 40
		E.db["unitframe"]["units"]["raid1"]["resurrectIcon"]["size"] = 40
		E.db["unitframe"]["units"]["raid1"]["roleIcon"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["summonIcon"]["size"] = 40
		E.db["unitframe"]["units"]["raid1"]["threatStyle"] = "HEALTHBORDER"
		E.db["unitframe"]["units"]["raid1"]["verticalSpacing"] = 10
		E.db["unitframe"]["units"]["raid1"]["visibility"] = "[@raid6,noexists] hide;show"
		E.db["unitframe"]["units"]["raid1"]["width"] = 160

		E.db["unitframe"]["units"]["party"]["visibility"] = "[@raid6,exists][@party1,noexists] hide;show"

		-- Movers for DPS/TANK layout.
		E.db["movers"]["ElvUF_PartyMover"] = "BOTTOM,ElvUIParent,BOTTOM,-409,412"
		E.db["movers"]["ElvUF_TargetMover"] = "BOTTOM,ElvUIParent,BOTTOM,305,357"
		E.db["movers"]["ElvUF_FocusMover"] = "TOP,ElvUIParent,TOP,-248,-591"
		E.db["movers"]["ElvUF_Raid1Mover"] = "TOPLEFT,UIParent,TOPLEFT,43,-287"
		E.db["movers"]["ElvUF_FocusCastbarMover"] = "BOTTOM,ElvUIParent,BOTTOM,-219,643"
		E.db["movers"]["ElvUF_TargetCastbarMover"] = "BOTTOM,ElvUIParent,BOTTOM,336,327"
	elseif layout == 'healing' then
		E.db["unitframe"]["units"]["player"]["enable"] = false

		-- Raid
		E.db["Thezdin"]["border"]["raid"] = true
		E.db["Thezdin"]["border"]["raidbackdrop"] = true

		-- Raid 1
		E.db["unitframe"]["units"]["raid1"]["auras"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["auras"]["sourceText"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["buffIndicator"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["buffIndicator"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["buffs"]["anchorPoint"] = "TOP"
		E.db["unitframe"]["units"]["raid1"]["buffs"]["attachTo"] = "HEALTH"
		E.db["unitframe"]["units"]["raid1"]["buffs"]["clickThrough"] = true
		E.db["unitframe"]["units"]["raid1"]["buffs"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["buffs"]["countFontSize"] = 18
		E.db["unitframe"]["units"]["raid1"]["buffs"]["countPosition"] = "TOP"
		E.db["unitframe"]["units"]["raid1"]["buffs"]["countYOffset"] = 10
		E.db["unitframe"]["units"]["raid1"]["buffs"]["enable"] = true
		E.db["unitframe"]["units"]["raid1"]["buffs"]["growthX"] = "LEFT"
		E.db["unitframe"]["units"]["raid1"]["buffs"]["priority"] =
		"Warrior_DefensivesOnRaidFrames,Paladin_DefensivesOnRaidFrames,Hunter_DefensivesOnRaidFrames,Rogue_DefensivesOnRaidFrames,Priest_DefensivesOnRaidFrames,DeathKnight_DefensivesOnRaidFrames,Shaman_DefensivesOnRaidFrames,Mage_DefensivesOnRaidFrames,Warlock_DefensivesOnRaidFrames,Monk_DefensivesOnRaidFrames,Druid_DefensivesOnRaidFrames,DemonHunter_DefensivesOnRaidFrames,Evoker_DefensivesOnRaidFrames,Misc_DefensivesOnRaidFrames"
		E.db["unitframe"]["units"]["raid1"]["buffs"]["sizeOverride"] = 28
		E.db["unitframe"]["units"]["raid1"]["buffs"]["sourceText"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["buffs"]["sourceText"]["length"] = 8
		E.db["unitframe"]["units"]["raid1"]["buffs"]["spacing"] = 6
		E.db["unitframe"]["units"]["raid1"]["buffs"]["strataAndLevel"]["frameStrata"] = "HIGH"
		E.db["unitframe"]["units"]["raid1"]["buffs"]["strataAndLevel"]["useCustomStrata"] = true
		E.db["unitframe"]["units"]["raid1"]["buffs"]["yOffset"] = -20
		E.db["unitframe"]["units"]["raid1"]["colorOverride"] = "FORCE_OFF"

		if E.Retail then
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"]["attachTextTo"] = "Health"
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"]["enable"] = true
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"]["font"] = "Expressway"
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"]["fontOutline"] = "OUTLINE"
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"]["justifyH"] = "CENTER"
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"]["size"] = 14
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"]["text_format"] =
			"||cFFa23838[healabsorbs]||r"
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"]["xOffset"] = 0
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:HealAbsorb"]["yOffset"] = -22
		end

		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["attachTextTo"] = "Health"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["enable"] = true
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["justifyH"] = "CENTER"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["size"] = 23

		if E.Retail then
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["text_format"] =
			"||cffffc607[Thezdin:perhp]||r"
		elseif E.Classic or E.Mists then
			E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["text_format"] = "||cffffc607[perhp]||r"
		end

		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["xOffset"] = 0
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Health"]["yOffset"] = 0
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["attachTextTo"] = "Health"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["enable"] = true
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["fontOutline"] = "OUTLINE"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["justifyH"] = "LEFT"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["size"] = 15
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["text_format"] =
		"[classcolor][Thezdin:role][name:short][Thezdin:leader][Thezdin:raidmarker]"
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["xOffset"] = 2
		E.db["unitframe"]["units"]["raid1"]["customTexts"]["Raid1:Name"]["yOffset"] = 29
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["anchorPoint"] = "BOTTOMLEFT"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["attachTo"] = "HEALTH"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["clickThrough"] = true
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["countFont"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["countFontSize"] = 15
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["countPosition"] = "TOP"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["countYOffset"] = 8
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["enable"] = true
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["maxDuration"] = 0
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["sizeOverride"] = 30
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["sourceText"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["spacing"] = 6
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["xOffset"] = 4
		E.db["unitframe"]["units"]["raid1"]["debuffs"]["yOffset"] = 3
		E.db["unitframe"]["units"]["raid1"]["disableFocusGlow"] = true
		E.db["unitframe"]["units"]["raid1"]["growthDirection"] = "LEFT_DOWN"
		E.db["unitframe"]["units"]["raid1"]["healPrediction"]["absorbStyle"] = "WRAPPED"
		E.db["unitframe"]["units"]["raid1"]["healPrediction"]["enable"] = true
		E.db["unitframe"]["units"]["raid1"]["health"]["text_format"] = ""
		E.db["unitframe"]["units"]["raid1"]["height"] = 80
		E.db["unitframe"]["units"]["raid1"]["name"]["text_format"] = ""
		E.db["unitframe"]["units"]["raid1"]["numGroups"] = 8
		E.db["unitframe"]["units"]["raid1"]["orientation"] = "LEFT"
		E.db["unitframe"]["units"]["raid1"]["power"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["raidRoleIcons"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["raidicon"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["rdebuffs"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["rdebuffs"]["font"] = "Expressway"
		E.db["unitframe"]["units"]["raid1"]["readycheckIcon"]["position"] = "CENTER"
		E.db["unitframe"]["units"]["raid1"]["readycheckIcon"]["size"] = 40
		E.db["unitframe"]["units"]["raid1"]["resurrectIcon"]["size"] = 40
		E.db["unitframe"]["units"]["raid1"]["roleIcon"]["enable"] = false
		E.db["unitframe"]["units"]["raid1"]["summonIcon"]["size"] = 40
		E.db["unitframe"]["units"]["raid1"]["threatStyle"] = "HEALTHBORDER"
		E.db["unitframe"]["units"]["raid1"]["visibility"] = "[@raid6,noexists] hide;show"
		E.db["unitframe"]["units"]["raid1"]["width"] = 160



		-- Movers for Healing layout.
		E.db["movers"]["ElvUF_PartyMover"] = "BOTTOM,ElvUIParent,BOTTOM,-409,412"
		E.db["movers"]["ElvUF_Raid1Mover"] = "BOTTOMLEFT,UIParent,BOTTOMLEFT,142,188"
		E.db["movers"]["ElvUF_TargetMover"] = "TOP,ElvUIParent,TOP,-248,-591"
		E.db["movers"]["ElvUF_FocusMover"] = "BOTTOM,ElvUIParent,BOTTOM,-248,673"
		E.db["movers"]["ElvUF_FocusCastbarMover"] = "BOTTOM,ElvUIParent,BOTTOM,-219,643"
		E.db["movers"]["ElvUF_TargetCastbarMover"] = "TOP,ElvUIParent,TOP,-218,-643"

		E.db["unitframe"]["units"]["party"]["visibility"] = "[@raid6,exists] hide;show"
		E.db["unitframe"]["units"]["party"]["showPlayer"] = true
	end
end
