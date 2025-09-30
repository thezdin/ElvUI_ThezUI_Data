local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)
local CH = E:GetModule('Chat')
local DT = E:GetModule('DataTexts')
local AceAddon = E.Libs.AceAddon
local C_UI_Reload = C_UI.Reload
local format, print = format, print
local hooksecurefunc = hooksecurefunc
local SetCVar = SetCVar
local S = E:GetModule('Skins')
local GameMenuFrame = _G.GameMenuFrame

E.PopupDialogs.Thezdin_Data_AltSetup = {
	text = L["|cff919191ThezUI|r\nWant to setup Profiles on this Character?"],
	button1 = "DPS/TANK",
	button2 = "HEAL",
	button3 = "CANCEL",
	OnAccept = function() Thezdin_Data:SetupAlts("main") end,
	OnCancel = function() Thezdin_Data:SetupAlts("healing") end,
	whileDead = 1,
	hideOnEscape = false,
}

-- Chat print
function Private:Print(msg)
	print(Private.Name .. ': ' .. msg)
end

function Thezdin_Data:ImportWeakAura(frame, strata, weakaura)
	if frame and strata then
		frame:SetFrameStrata(strata)
	end

	WeakAuras.Import(weakaura)
end

function Thezdin_Data:SetupAlts(profileType)
	E.private.Thezdin.install_version = Private.Version

	-- Elvui
	if profileType == 'main' then
		E.data:SetProfile('Thezdin - DPS/TANK')
		E.PopupDialogs['THEZUI_INSTALL'].OnAccept = Thezdin_Data.Setup_ThezUI

		Private:Print('|cff66FF66' .. L["Applied ElvUI profile: "] .. 'Thezdin - DPS/TANK')
	elseif profileType == 'healing' then
		E.data:SetProfile('Thezdin - HEALING')
		E.PopupDialogs['THEZUI_INSTALL'].OnAccept = Thezdin_Data.Setup_ThezUI
		Private:Print('|cff66FF66' .. L["Applied ElvUI profile: "] .. 'Thezdin - HEALING')
	end

	-- plater
	if not E:IsAddOnEnabled('Plater') then
		Private:Print('Plater ' .. L["is not installed or enabled."])
	else
		if not _G.PlaterDB.profiles['Thezdin'] then
			Private:Print("|cffff0000" .. L["No existing Thezdin Plater profile found."])
		else
			_G.Plater.db:SetProfile('Thezdin')
			Private:Print('|cff66FF66' .. L["Applied Plater profile: "] .. 'Thezdin')
		end
	end

	-- bigwigs
	if not E:IsAddOnEnabled('BigWigs') then
		Private:Print('BigWigs ' .. L["is not installed or enabled."])
	else
		if not _G.BigWigs3DB.profiles['Thezdin'] then
			Private:Print("|cffff0000" .. L["No existing Thezdin BigWigs profile found."])
		else
			BigWigs3DB["profileKeys"][E.mynameRealm] = "Thezdin"
			Private:Print('|cff66FF66' .. L["Applied BigWigs profile: "] .. 'Thezdin')
		end
	end

	-- warp
	if not E:IsAddOnEnabled('WarpDeplete') then
		Private:Print('WarpDeplete ' .. L["is not installed or enabled."])
	else
		if not _G.WarpDepleteDB.profiles['Thezdin'] then
			Private:Print("|cffff0000" .. L["No existing Thezdin WarpDeplete profile found."])
		else
			WarpDepleteDB['profileKeys'][E.mynameRealm] = "Thezdin"
			Private:Print('|cff66FF66' .. L["Applied WarpDeplete profile: "] .. 'Thezdin')
		end
	end

	-- omnicd
	if not E:IsAddOnEnabled('OmniCD') then
		Private:Print('OmniCD ' .. L["is not installed or enabled."])
	else
		if not _G.OmniCDDB.profiles['Thezdin'] then
			Private:Print("|cffff0000" .. L["No existing Thezdin OmniCD profile found."])
		else
			OmniCDDB['profileKeys'][E.mynameRealm] = "Thezdin"
			Private:Print('|cff66FF66' .. L["Applied OmniCD profile: "] .. 'Thezdin')
		end
	end

	-- details
	if not E:IsAddOnEnabled('Details') then
		Private:Print('Details ' .. L["is not installed or enabled."])
		if not Details:GetProfile('Thezdin') then
			Private:Print("|cffff0000" .. L["No existing Thezdin Details profile found."])
		else
			Details:ApplyProfile('Thezdin')
			Private:Print('|cff66FF66' .. L["Applied Details profile: "] .. 'Thezdin')
		end
	end

	-- PrivateDB for ElvUI
	Thezdin_Data:Setup_PrivateDB()

	-- Push the update
	E:StaggeredUpdateAll()

	E:StaticPopup_Show("THEZUI_INSTALL")
	E:StaticPopup_Show('Thezdin_RL')
end

function Thezdin_Data:Setup_GlobalDB()
	E.DataTexts:BuildPanelFrame('MinimapTime')
	E.global["datatexts"]["customPanels"]["MinimapTime"]["backdrop"] = false
	E.global["datatexts"]["customPanels"]["MinimapTime"]["border"] = false
	E.global["datatexts"]["customPanels"]["MinimapTime"]["fonts"]["enable"] = true
	E.global["datatexts"]["customPanels"]["MinimapTime"]["fonts"]["font"] = "Expressway"
	E.global["datatexts"]["customPanels"]["MinimapTime"]["fonts"]["fontSize"] = 27
	E.global["datatexts"]["customPanels"]["MinimapTime"]["height"] = 44
	E.global["datatexts"]["customPanels"]["MinimapTime"]["name"] = "MinimapTime"
	E.global["datatexts"]["customPanels"]["MinimapTime"]["numPoints"] = 1
	E.global["datatexts"]["customPanels"]["MinimapTime"]["width"] = 100
end

function Thezdin_Data:Setup_PrivateDB()
	-- General Masque disable.
	E.private["auras"]["masque"]["buffs"] = false
	E.private["auras"]["masque"]["debuffs"] = false
	-- Textures
	E.private["general"]["normTex"] = "ThezUI"
	E.private["general"]["glossTex"] = "Health Fill"
	E.private["skins"]["parchmentRemoverEnable"] = true
	-- Borders
	E.private["general"]["raidUtility"] = false
	-- Disable ElvUI Nameplaes since I use Plater.
	E.private["nameplates"]["enable"] = false
	-- Cosmetic Tab under general
	E.private["general"]["chatBubbleFont"] = "Expressway"
	E.private["general"]["chatBubbleFontOutline"] = "OUTLINE"
	E.private["general"]["chatBubbles"] = "disabled"
	E.private["general"]["glossTex"] = "Health Background"
	E.private["general"]["minimap"]["hideTracking"] = true
	E.private["general"]["nameplateFont"] = "Expressway"
	E.private["general"]["nameplateLargeFont"] = "Expressway"
	E.private["general"]["normTex"] = "ThezUI"
	E.private["general"]["raidUtility"] = false
	E.private["general"]["replaceCombatText"] = true
	E.private["general"]["totemTracker"] = false
	-- Fonts tab under General
	E.private["general"]["dmgfont"] = "Expressway"
	E.private["general"]["replaceCombatText"] = true
	E.private["general"]["replaceCombatFont"] = true
	E.private["general"]["namefont"] = "Expressway"
	E.private["general"]["replaceNameFont"] = true
	E.private["general"]["lootRoll"] = true
	-- totem tracker
	E.private["general"]["totemTracker"] = false
	-- minimap
	E.private["general"]["minimap"]["enable"] = true
	E.private["general"]["minimap"]["hideTracking"] = true
	E.private["general"]["minimap"]["hideClassHallReport"] = false
	-- border
	E.private["Thezdin"]["qualityOfLife"]["automation"]["autoAcceptQuests"] = true
	E.private["Thezdin"]["qualityOfLife"]["automation"]["detailsResize"] = true
	E.private["Thezdin"]["qualityOfLife"]["automation"]["easyDelete"] = true
	E.private["Thezdin"]["qualityOfLife"]["automation"]["resurrect"] = true

	E.private["bags"]["enable"] = false
	E.private["nameplates"]["enable"] = false
end

function Thezdin_Data:Setup_Layout(layout)
	-- Disable LibDualSpec to set the profile
	if E.Retail or E.Mists then
		ElvDB['namespaces']['LibDualSpec-1.0'] = ElvDB['namespaces']['LibDualSpec-1.0'] or {}
		ElvDB['namespaces']['LibDualSpec-1.0']['char'] = ElvDB['namespaces']['LibDualSpec-1.0']['char'] or {}
		ElvDB['namespaces']['LibDualSpec-1.0']['char'][E.mynameRealm] = ElvDB['namespaces']['LibDualSpec-1.0']['char']
			[E.mynameRealm] or {}
		ElvDB['namespaces']['LibDualSpec-1.0']['char'][E.mynameRealm]['enabled'] = false
	end

	-- Create a fresh profile in ElvUI
	if layout == 'main' then
		E.data:SetProfile('Thezdin - DPS/TANK')
	elseif layout == 'healing' then
		E.data:SetProfile('Thezdin - HEALING')
	end

	-- Global and Private Setup
	Thezdin_Data:Setup_GlobalDB()
	Thezdin_Data:Setup_PrivateDB()

	-- E.db & Movers
	if layout == 'main' then
		Thezdin_Data:Setup_ElvUI('main')
	elseif layout == 'healing' then
		Thezdin_Data:Setup_ElvUI('healing')
	end

	-- Push the update
	E:StaggeredUpdateAll()

	Private:Print(L["Layout has been set."])
end

function Thezdin_Data:VersionCheck()
	if E.private.Thezdin_Data.install_version == nil and E.global.Thezdin_Data.install_version == Private.Version then
		E.private.Thezdin_Data.install_version = Private.Version
		E:StaticPopup_Show("Thezdin_Data_AltSetup")
	end
end
