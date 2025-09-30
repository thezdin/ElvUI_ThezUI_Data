local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)
local WMF = E:GetModule('ThezUI', 'AceHook-3.0', 'AceEvent-3.0', 'AceTimer-3.0')

local oUF = E.oUF
local UF = E:GetModule('UnitFrames')

local CreateFrame = CreateFrame
local CreateTexture = CreateTexture
local CreateFontString = CreateFontString

local blizzcastback = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Statusbar\\blizzcastback.tga"
local blizzcast = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Statusbar\\blizzcast.tga"
local blizzcastchannel = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Statusbar\\blizzcastchannel.tga"
local blizzcastnonbreakable = "Interface\\AddOns\\ElvUI_Thezdin\\Media\\Statusbar\\blizzcastnonbreakable.tga"

-- Construct player cast bar
function WMF:ConstructPlayerCastbar(frame)
    local castbar = CreateFrame("StatusBar", nil, frame)
    castbar:SetParent(ThezUIMainFrame)
    -- Initialize ModuleStatusBars for this castbar
    UF.statusbars[castbar] = true
    castbar.ModuleStatusBars = UF.statusbars -- not oUF

    castbar.PostCastInterruptible = UF.PostCastInterruptible
    castbar.PostCastFail = UF.PostCastFail
    castbar.PostCastStop = UF.PostCastStop
    castbar.UpdatePipStep = UF.UpdatePipStep
    castbar.PostUpdatePip = UF.PostUpdatePip
    castbar.CreatePip = UF.BuildPip

    castbar.PostCastStart = function(self)
        if ThezUI_PowerFrame.Power then
            ThezUI_PowerFrame.Power:Hide()
        end
    end

    castbar.PostCastStop = function(self)
        if ThezUI_PowerFrame.Power then
            ThezUI_PowerFrame.Power:Show()
        end
    end

    castbar.PostCastInterruptible = function(self)
        if ThezUI_PowerFrame.Power then
            ThezUI_PowerFrame.Power:Show()
        end
    end

    castbar.PostCastFail = function(self)
        if ThezUI_PowerFrame.Power then
            ThezUI_PowerFrame.Power:Show()
        end
    end

    -- Empowered handling
    castbar.pipColor = UF.db.colors.empoweredCast
    if castbar.Pips then
        for stage, pip in next, castbar.Pips do
            UF:CastBar_UpdatePip(castbar, pip, stage)
        end
    end

    -- Castbar properties
    if not castbar.CastbarChanged then
        castbar:HookScript("OnValueChanged", function(self)
            if self.channeling then
                self:SetStatusBarTexture(blizzcastchannel)
                self:SetStatusBarColor(1, 1, 1, 1)
                self.bg:SetTexture(blizzcastback)
                self.bg:SetVertexColor(1, 1, 1)
            elseif not self.notInterruptible and self.unit and self.unit ~= "player" then
                self:SetStatusBarTexture(blizzcast)
                self:SetStatusBarColor(1, 1, 1, 1)
                self.bg:SetTexture(blizzcastback)
                self.bg:SetVertexColor(1, 1, 1)
            elseif self.notInterruptible then
                self:SetStatusBarTexture(blizzcastnonbreakable)
                self:SetStatusBarColor(1, 1, 1, 1)
                self.bg:SetTexture(blizzcastback)
                self.bg:SetVertexColor(1, 1, 1)
            else
                self:SetStatusBarTexture(blizzcast)
                self:SetStatusBarColor(1, 1, 1, 1)
                self.bg:SetTexture(blizzcastback)
                self.bg:SetVertexColor(1, 1, 1)
            end
        end)
        frame.CastbarSkinned = true
    end

    local castbarHeight = E.private.Thezdin_Data.thezui.Bottombar and 16 or 20
    local castbarOffsetY = E.private.Thezdin_Data.thezui.Bottombar and 3 or 0

    castbar:SetSize(203, castbarHeight)
    castbar:SetPoint("RIGHT", _G.ThezUIMainFrame, "RIGHT", -8, castbarOffsetY)
    castbar:SetFrameLevel(_G.ThezUIMainFrame:GetFrameLevel() - 3)

    -- Background
    castbar.bg = castbar:CreateTexture(nil, 'BORDER')
    castbar.bg:SetTexture(blizzcastback)
    castbar.bg:SetAllPoints(true)
    castbar.bg:Show()

    -- Get the user's font settings
    local castbarfontSize = E.private.Thezdin_Data.thezui.castbarfont.size or 12

    -- Time Text
    castbar.Time = castbar:CreateFontString(nil, 'OVERLAY')
    castbar.Time:Point('RIGHT', castbar, 'RIGHT', -4, 0)
    castbar.Time:SetTextColor(1, 1, 1)
    castbar.Time:SetJustifyH('RIGHT')
    castbar.Time:FontTemplate()
    castbar.Time:SetFont(E.media.normFont, castbarfontSize, E.db.general.fontStyle)

    -- Text
    castbar.Text = castbar:CreateFontString(nil, 'OVERLAY')
    castbar.Text:Point('LEFT', castbar, 'LEFT', 4, 0)
    castbar.Text:Point('RIGHT', castbar.Time, 'LEFT', -4, 0)
    castbar.Text:SetTextColor(1, 1, 1)
    castbar.Text:SetJustifyH('LEFT')
    castbar.Text:SetWordWrap(false)
    castbar.Text:FontTemplate()
    castbar.Text:SetFont(E.media.normFont, castbarfontSize, E.db.general.fontStyle)

    -- Spark
    castbar.Sparkframe_ = CreateFrame("Frame", nil, castbar)
    castbar.Sparkframe_:SetSize(16, 37)
    castbar.Sparkframe_:SetFrameLevel(castbar:GetFrameLevel() + 4)
    castbar.Spark_ = castbar.Sparkframe_:CreateTexture(nil, "OVERLAY")
    castbar.Spark_:SetTexture(Private.CastbarGlow)
    local extraHeight = E.private.Thezdin_Data.thezui.Bottombar and 41 or 51
    castbar.Spark_:SetSize(64, castbar:GetHeight() + extraHeight)
    castbar.Spark_:SetPoint("CENTER", castbar, "LEFT")

    castbar.Spark = castbar.Spark_

    --Set to castbar.SafeZone
    castbar.LatencyTexture = castbar:CreateTexture(nil, 'OVERLAY', nil, 2)
    castbar.LatencyTexture:SetTexture(E.media.blankTex)
    castbar.LatencyTexture:SetVertexColor(0.69, 0.31, 0.31, 0.75)
    castbar.SafeZone = castbar.LatencyTexture
    castbar.LatencyTexture:Show()

    -- Icon
    button = CreateFrame("Frame", nil, castbar)
    button:SetSize(65, 65)
    button:SetPoint("CENTER", _G.ThezUIMainFrame, "CENTER", 0, 0)
    button:SetFrameLevel(castbar:GetFrameLevel() + 4)
    icon = button:CreateTexture(nil, "OVERLAY")
    icon:SetAllPoints(true)
    icon:SetMask("Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\CastIcon.tga")
    castbar.Icon = icon

    frame.Castbar = castbar
end

-- Initialize cast bar
function WMF:CastBar()
    oUF:RegisterStyle("ThezUI_Castbar", function(frame)
        self:ConstructPlayerCastbar(frame)
    end)

    oUF:SetActiveStyle("ThezUI_Castbar")
    local playerFrame = oUF:Spawn("player", "ThezUI_CastFrame")

    -- Spark placement.
    ThezUI_CastFrame.Castbar.Spark:Point('RIGHT', ThezUI_CastFrame.Castbar:GetStatusBarTexture(), 32, 20)
    ThezUI_CastFrame.Castbar.Spark:Point('BOTTOM')
    ThezUI_CastFrame.Castbar.Spark:Point('TOP')
end
