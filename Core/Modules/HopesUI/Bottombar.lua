local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)
local WMF = E:GetModule('ThezUI', 'AceHook-3.0', 'AceEvent-3.0', 'AceTimer-3.0');

local CreateFrame = CreateFrame
local CreateTexture = CreateTexture

local function UpdateBottombarColor()
     -- Bottom bar coloring events. 
    if UnitAffectingCombat("player") then
        -- Player is in combat
        Bottombar.bg:SetGradient("VERTICAL", CreateColor(0.4705882352941176, 0.203921568627451, 0.2313725490196078, 1), CreateColor(0.6705882352941176, 0.1803921568627451, 0.2274509803921569, 1))
    elseif IsMounted() then
        -- Player is mounted
        Bottombar.bg:SetGradient("VERTICAL", CreateColor(0.207843137254902, 0.4980392156862745, 0.5529411764705882, 1), CreateColor(0.203921568627451, 0.7647058823529412, 0.8705882352941176, 1))
    else
        -- Default color
        Bottombar.bg:SetGradient("VERTICAL", CreateColor(unpack(E.media.rgbvaluecolor)), CreateColor(1, 1, 0, 1))
    end
end

function WMF:Bottombar()
    -- Bottom bar for the Main border frame. 
    Bottombar = CreateFrame("Frame", nil, ThezUIMainFrame)
    Bottombar:SetSize(ThezUIMainFrame:GetWidth() - 18, 4)
    Bottombar:SetPoint("CENTER", ThezUIMainFrame, "CENTER", 0, -8)
    Bottombar:SetFrameLevel(ThezUIMainFrame:GetFrameLevel() - 3)
    
    -- Bottombar Background
    Bottombar.bg = Bottombar:CreateTexture(nil, "BACKGROUND")
    Bottombar.bg:SetAllPoints(true)
    Bottombar.bg:SetTexture(Private.ThezUI)
    Bottombar.bg:SetGradient("VERTICAL", CreateColor(unpack(E.media.rgbvaluecolor)), CreateColor(1, 1, 0, 1))

    -- Event registration and handling
    local events = {
        "PLAYER_REGEN_DISABLED",
        "PLAYER_REGEN_ENABLED",
        "PLAYER_MOUNT_DISPLAY_CHANGED",
    }

    for _, event in ipairs(events) do
        Bottombar:RegisterEvent(event)
    end

    Bottombar:SetScript("OnEvent", function(self, event, ...)
        UpdateBottombarColor()
    end)

    -- Initial color update
    UpdateBottombarColor()
    ThezUIMainFrame.Bottombar = Bottombar
end
