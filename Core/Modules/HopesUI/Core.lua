local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)
local WMF = E:NewModule('ThezUI', 'AceHook-3.0', 'AceEvent-3.0', 'AceTimer-3.0');

function WMF:ThezUIMainFrame()
  -- Mover for ThezUI
  ThezUIAnchor = CreateFrame("Frame", "ThezUIAnchor", E.UIParent, 'BackdropTemplate')
  ThezUIAnchor:Point('CENTER', UIParent, 'CENTER')
  ThezUIAnchor:Size(470, 38)
  ThezUIAnchor:SetFrameStrata("BACKGROUND")

  E:CreateMover(ThezUIAnchor, "ThezUIAnchorMover", L["ThezUIMover"], nil, nil, nil, "ALL")

  -- Creation of the main border.
  local ThezUIMainFrame = CreateFrame("Frame", "ThezUIMainFrame", UIParent, "BackdropTemplate")
  ThezUIMainFrame:SetBackdrop(Private.Border)
  ThezUIMainFrame:SetFrameStrata("LOW")
  ThezUIMainFrame:SetFrameLevel(30)
  ThezUIMainFrame:SetSize(470, 38)
  ThezUIMainFrame:SetScale(E.private.Thezdin_Data.thezui.scaleSlider or 1)
  ThezUIMainFrame:SetPoint("CENTER", ThezUIAnchor, 0, 0)

  -- Background for the Main border frame.
  local Background = CreateFrame("Frame", nil, ThezUIMainFrame, "BackdropTemplate")
  Background:SetBackdrop(Private.BackgroundTexture)
  Background:SetFrameStrata("BACKGROUND")
  Background:SetPoint("TOPLEFT", ThezUIMainFrame, 7, -7)
  Background:SetPoint("BOTTOMRIGHT", ThezUIMainFrame, -7, 7)
  Background:SetBackdropColor(0.125, 0.125, 0.125, 1)

  -- Separator for the Main border frame.
  local Separator = CreateFrame("Frame", "ThezUISeparatorFrame", ThezUIMainFrame, "BackdropTemplate")
  Separator:SetBackdrop(Private.Separator)
  Separator:SetFrameLevel(ThezUIMainFrame:GetFrameLevel() - 1)
  Separator:SetSize(100, 18)
  Separator:SetPoint("LEFT", ThezUIMainFrame, 9, -12)
  Separator:SetPoint("RIGHT", ThezUIMainFrame, -9, 0)
  Separator:Show()
  if not E.private.Thezdin_Data.thezui.Bottombar then Separator:Hide() end

  -- Naming of sections.
  ThezUIMainFrame.Background = Background
  ThezUIMainFrame.Separator = Separator

  -- Added other functions to the Mainframe.
  self:Circle()
  self:CircleClass()

  if E.private.Thezdin_Data.thezui.PowerBar then self:PowerBar() end
  if E.private.Thezdin_Data.thezui.Castbar then self:CastBar() end
  if E.private.Thezdin_Data.thezui.Bottombar then self:Bottombar() end
  if E.private.Thezdin_Data.thezui.combatTimer then self:CombatTimer() end
  if E.private.Thezdin_Data.thezui.Classbar and not E.Classic then self:ClassBar() end
  if E.private.Thezdin_Data.thezui.vigorBar and E.Retail then self:VigorBar() end
end

-- Handler for SPELLS_CHANGED
function WMF:SPELLS_CHANGED()
  self:CircleClassHero()
end

-- Initialize
function WMF:Initialize()
  if not E.private.Thezdin_Data.thezui.Frame then return end

  self:ThezUIMainFrame()

  if E.private.Thezdin_Data.thezui.HeroTalent and E.Retail then self:RegisterEvent("SPELLS_CHANGED") end
end

E:RegisterModule(WMF:GetName())
