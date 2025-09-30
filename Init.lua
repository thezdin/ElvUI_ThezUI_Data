local E, _, V, P, G = unpack(ElvUI)
local Name, Private = ...

local L = E.Libs.ACL:GetLocale('ElvUI', E.global.general.locale)
local EP = LibStub('LibElvUIPlugin-1.0')
local PI = E:GetModule('PluginInstaller')

local AceAddon = E.Libs.AceAddon

local tonumber = tonumber
local GetAddOnMetadata = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata

Thezdin_Data = E:NewModule(Name, 'AceConsole-3.0', 'AceHook-3.0', 'AceEvent-3.0', 'AceTimer-3.0')
_G[Name] = Private

Private.Config = {}
Private.Credits = {}
Private.Logo = 'Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\phlogotiny.tga'
Private.Name = E:TextGradient('Thezdin', 0.6, 0.6, 0.6, 1, 0.78, 0.03)
Private.Texture = 'ThezUI'
Private.RequiredElvUI = tonumber(GetAddOnMetadata(Name, 'X-Required-ElvUI'))
Private.Version = tonumber(GetAddOnMetadata(Name, 'Version'))

E.private.Thezdin = E.private.Thezdin or {}
E.private.Thezdin.qualityOfLife = E.private.Thezdin.qualityOfLife or {}
E.private.Thezdin.qualityOfLife.automation = E.private.Thezdin.qualityOfLife.automation or {}
if E.private.Thezdin.qualityOfLife.automation.borederDarkmode then
  Private.Border = { bgFile = nil, edgeFile = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Borders\\ThezUI_Dark.tga", tileSize = 0, edgeSize = 16, insets = { left = 8, right = 8, top = 8, bottom = 8 } }
  Private.Separator = { bgFile = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ThezUI_Separator_Dark.tga", edgeFile = nil, tileSize = 0, edgeSize = 0, insets = { left = 0, right = 0, top = 0, bottom = 0 } }
  Private.vSeparator = { bgFile = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ThezUI_vSeparator_Dark.tga", edgeFile = nil, tileSize = 0, edgeSize = 0, insets = { left = 0, right = 0, top = 0, bottom = 0 } }
  Private.Circle = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\PortraitBorderMain_Dark.tga"
  Private.PortraitBorder = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\PortraitBorder(NoShadow)_Dark.tga"
else
  Private.Border = { bgFile = nil, edgeFile = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Borders\\ThezUI.tga", tileSize = 0, edgeSize = 16, insets = { left = 8, right = 8, top = 8, bottom = 8 } }
  Private.Separator = { bgFile = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ThezUI_Separator.tga", edgeFile = nil, tileSize = 0, edgeSize = 0, insets = { left = 0, right = 0, top = 0, bottom = 0 } }
  Private.vSeparator = { bgFile = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ThezUI_vSeparator.tga", edgeFile = nil, tileSize = 0, edgeSize = 0, insets = { left = 0, right = 0, top = 0, bottom = 0 } }
  Private.Circle = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\PortraitBorderMain.tga"
  Private.PortraitBorder = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\PortraitBorder(NoShadow).tga"
end

Private.BackgroundTexture = { bgFile = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\Square_White.tga", edgeFile = nil, tileSize = 0, edgeSize = 0, insets = { left = 0, right = 0, top = 0, bottom = 0 } }
Private.AbsorbTexture = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\Shield-Fill.tga"
Private.CastbarGlow = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\CastbarGlow.tga"
Private.ThezUI = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Statusbar\\ThezUI.tga"
Private.ClassIcon = {
  DEATHKNIGHT = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\DEATHKNIGHT.tga",
  DEMONHUNTER = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\DEMONHUNTER.tga",
  DRUID = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\DRUID.tga",
  EVOKER = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\EVOKER.tga",
  HUNTER = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\HUNTER.tga",
  MAGE = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\MAGE.tga",
  MONK = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\MONK.tga",
  PALADIN = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\PALADIN.tga",
  PRIEST = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\PRIEST.tga",
  ROGUE = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\ROGUE.tga",
  SHAMAN = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\SHAMAN.tga",
  WARLOCK = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\WARLOCK.tga",
  WARRIOR = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\ClassIcons\\WARRIOR.tga",
}

----------------------------------------------------------------------
------------------------------- Events -------------------------------
----------------------------------------------------------------------

function Thezdin_Data:PLAYER_ENTERING_WORLD(_, initLogin, isReload)
  if initLogin or isReload then
    Thezdin_Data:VersionCheck()
  end
end

function Thezdin_Data:RegisterEvents()
  Thezdin_Data:RegisterEvent('PLAYER_ENTERING_WORLD')
end

local function Initialize()
  if E.private.install_complete == nil then -- Installer skip
    E.private.install_complete = E.version
  end

  Thezdin_Data:RegisterEvents()

  EP:RegisterPlugin(Name, Thezdin_Data.Config)

  if E.global.Thezdin_Data.install_version == nil then -- Installer queue
    PI:Queue(Thezdin_Data.InstallerData)
  end
end

local function CallbackInitialize()
  Initialize()
end

E:RegisterModule(Name, CallbackInitialize)
