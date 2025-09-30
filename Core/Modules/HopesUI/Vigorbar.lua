local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)
local WMF = E:GetModule('ThezUI', 'AceHook-3.0', 'AceEvent-3.0', 'AceTimer-3.0');
local BORDER = E:GetModule('BORDER')

-- Constants
local VIGOR_COLORS = {
    FULL = { 0.4470588235294118, 0.7803921568627451, 0.4156862745098039, 1 },
    PARTIAL = { 1, 0.7882352941176471, 0.0274509803921569, 1 },
    EMPTY = { 1, 0.7882352941176471, 0.0274509803921569, 1 }
}

local SPEED_COLORS = {
    THRILL = { 0, 0.792156862745098, 1 },
    NORMAL = { 1, 1, 1 }
}

local THRILL_SPELL_ID = 377234

function WMF:VigorBar()
    local vigorBar = self:CreateVigorBarFrame()
    local speedTextFrame = self:CreateSpeedTextFrame(vigorBar)

    -- Initialize segments
    vigorBar.segments = {}

    -- Set up event handling
    self:SetupVigorBarEvents(vigorBar, speedTextFrame)

    return vigorBar
end

function WMF:CreateVigorBarFrame()
    local vigorBar = CreateFrame("Frame", nil, _G.ThezUIMainFrame)
    local isBottomBar = E.private.Thezdin_Data.thezui.Bottombar

    if not isBottomBar then
        vigorBar:SetSize(203, 20)
        vigorBar:SetPoint("LEFT", _G.ThezUIMainFrame, "LEFT", 8, 0)
    else
        vigorBar:SetSize(203, 16)
        vigorBar:SetPoint("LEFT", _G.ThezUIMainFrame, "LEFT", 8, 3)
    end

    vigorBar:SetFrameLevel(_G.ThezUIMainFrame:GetFrameLevel() - 3)
    return vigorBar
end

function WMF:CreateSpeedTextFrame(vigorBar)
    local speedTextFrame = CreateFrame("Frame", nil, vigorBar)
    speedTextFrame:SetSize(16, 37)
    speedTextFrame:SetFrameLevel(vigorBar:GetFrameLevel() + 4)

    local fontSize = E.private.Thezdin_Data.thezui.vigorBarFont.size or 18
    local speedText = speedTextFrame:CreateFontString(nil, "OVERLAY")
    speedText:SetFont(E.media.normFont, fontSize, E.db.general.fontStyle)
    speedText:SetPoint("CENTER", vigorBar, "TOP", 0, 0)

    speedTextFrame.text = speedText
    vigorBar.speedTextFrame = speedTextFrame

    return speedTextFrame
end

function WMF:GetWidgetInfo()
    local widgetSetID = C_UIWidgetManager.GetPowerBarWidgetSetID()
    if not widgetSetID then return nil end

    local widgets = C_UIWidgetManager.GetAllWidgetsBySetID(widgetSetID)
    if not widgets then return nil end

    for _, widget in pairs(widgets) do
        local widgetInfo = C_UIWidgetManager.GetFillUpFramesWidgetVisualizationInfo(widget.widgetID)
        if widgetInfo and widgetInfo.shownState == 1 then
            return widgetInfo
        end
    end

    return nil
end

function WMF:CreateVigorSegments(vigorBar, numSegments)
    -- Clear existing segments
    self:ClearVigorSegments(vigorBar)

    local segmentWidth = vigorBar:GetWidth() / numSegments
    local segments = {}

    for i = 1, numSegments do
        local segment = self:CreateSingleSegment(vigorBar, segmentWidth, i, segments)
        table.insert(segments, segment)
    end

    vigorBar.segments = segments
end

function WMF:CreateSingleSegment(vigorBar, segmentWidth, index, segments)
    local segment = CreateFrame("StatusBar", nil, vigorBar)
    segment:SetSize(segmentWidth, vigorBar:GetHeight())
    segment:SetStatusBarTexture(Private.ThezUI)
    segment:GetStatusBarTexture():SetHorizTile(false)
    segment:SetMinMaxValues(0, 1)
    segment:SetValue(1)
    segment:SetReverseFill(true)
    segment:Show()

    -- Position segment
    if index == 1 then
        segment:SetPoint("RIGHT", vigorBar, "RIGHT", 0, 0)
    else
        segment:SetPoint("RIGHT", segments[index - 1], "LEFT", 0, 0)
    end

    return segment
end

function WMF:ClearVigorSegments(vigorBar)
    if not vigorBar.segments then return end

    for _, segment in ipairs(vigorBar.segments) do
        segment:Hide()
        segment:SetParent(nil)
    end

    vigorBar.segments = {}
end

function WMF:UpdateVigorSegments(vigorBar, widgetInfo)
    local numFullFrames = widgetInfo.numFullFrames
    local fillValue = widgetInfo.fillValue
    local segments = vigorBar.segments

    if not segments then return end

    for i, segment in ipairs(segments) do
        if i <= numFullFrames then
            -- Full segments
            segment:SetValue(1)
            segment:SetStatusBarColor(unpack(VIGOR_COLORS.FULL))
        elseif i == numFullFrames + 1 then
            -- Partially filled segment
            segment:SetValue(fillValue / 100)
            local color = fillValue < 100 and VIGOR_COLORS.PARTIAL or VIGOR_COLORS.FULL
            segment:SetStatusBarColor(unpack(color))
        else
            -- Empty segments
            segment:SetValue(0)
            segment:SetStatusBarColor(unpack(VIGOR_COLORS.EMPTY))
        end
    end
end

function WMF:UpdateSpeedText(speedTextFrame)
    if not speedTextFrame then return end

    local isGliding, _, forwardSpeed = C_PlayerInfo.GetGlidingInfo()
    local baseSpeed = isGliding and forwardSpeed or GetUnitSpeed("player")
    local moveSpeed = math.floor(baseSpeed / BASE_MOVEMENT_SPEED * 100 + 0.5)

    speedTextFrame.text:SetText(tostring(moveSpeed))

    -- Set color based on thrill aura
    local thrillActive = C_UnitAuras.GetPlayerAuraBySpellID(THRILL_SPELL_ID)
    local color = thrillActive and SPEED_COLORS.THRILL or SPEED_COLORS.NORMAL
    speedTextFrame.text:SetTextColor(unpack(color))

    -- Show/hide based on movement
    if moveSpeed == 0 then
        speedTextFrame:Hide()
    else
        speedTextFrame:Show()
    end
end

function WMF:HandleWidgetUpdate(vigorBar)
    local defaultVigorBar = _G["UIWidgetPowerBarContainerFrame"]
    if defaultVigorBar then
        defaultVigorBar:Hide()
    end

    local widgetInfo = self:GetWidgetInfo()

    if widgetInfo then
        self:ShowVigorBar(vigorBar, widgetInfo)
    else
        self:HideVigorBar(vigorBar)
    end
end

function WMF:ShowVigorBar(vigorBar, widgetInfo)
    if _G.PHClassBar then
        _G.PHClassBar:Hide()
    end

    vigorBar:Show()

    -- Create or recreate segments if needed
    local needsRecreation = not vigorBar.segments or
        #vigorBar.segments ~= widgetInfo.numTotalFrames

    if needsRecreation then
        self:CreateVigorSegments(vigorBar, widgetInfo.numTotalFrames)
    end

    self:UpdateVigorSegments(vigorBar, widgetInfo)
    self:UpdateSpeedText(vigorBar.speedTextFrame)
end

function WMF:HideVigorBar(vigorBar)
    if _G.PHClassBar then
        _G.PHClassBar:Show()
    end
    vigorBar:Hide()
end

function WMF:SetupVigorBarEvents(vigorBar, speedTextFrame)
    vigorBar:UnregisterAllEvents()
    vigorBar:RegisterEvent("UPDATE_UI_WIDGET")

    vigorBar:SetScript("OnEvent", function(self, event, ...)
        if event == "UPDATE_UI_WIDGET" then
            WMF:HandleWidgetUpdate(self)
        end
    end)
end
