local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)
local WMF = E:GetModule('ThezUI', 'AceHook-3.0', 'AceEvent-3.0', 'AceTimer-3.0');

local CreateFrame = CreateFrame
local CreateTexture = CreateTexture
local UnitClass = UnitClass
local C_ClassTalents = C_ClassTalents
local C_Traits = C_Traits


function WMF:Circle()
    -- Circle for the Main border frame.
    local Circle = CreateFrame("Frame", "ThezUIMainFrame", ThezUIMainFrame)
    Circle:SetSize(65, 65)
    Circle:SetPoint("CENTER", ThezUIMainFrame, 0, 0)
    Circle:SetFrameStrata("MEDIUM")
    Circle:SetFrameLevel(20)

    local texture = Circle:CreateTexture("ThezUICircleMainTexture", "BACKGROUND")
    texture:SetTexture(Private.Circle)
    texture:SetAllPoints(true)

    local button = CreateFrame("Button", "ThezUI: Cirle", Circle, "SecureUnitButtonTemplate")
    button:SetAllPoints()
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:SetAttribute("unit", "player")
    button:SetAttribute("type1", "target")
    button:SetAttribute("type2", "togglemenu")
    button:EnableMouse(true)

    ThezUIMainFrame.Circle = Circle
end

function WMF:CircleClass()
    -- Class Circle Icon for the Circle frame.
    local CircleClass = CreateFrame("Frame", "ThezUIClass", UIParent)
    CircleClass:SetSize(65, 65)
    CircleClass:SetPoint("CENTER", ThezUIMainFrame, 0, 0)
    CircleClass:SetFrameStrata("LOW")
    CircleClass:SetFrameLevel(31)
    CircleClass:SetScale(ThezUIMainFrame:GetScale())

    local _, classID = UnitClass("player")
    local classIconTexture = CircleClass:CreateTexture(nil, "BACKGROUND")
    classIconTexture:SetAllPoints(true)
    classIconTexture:SetTexture(Private.ClassIcon[classID])

    CircleClass.classIconTexture = classIconTexture
    ThezUIMainFrame.CircleClass = CircleClass
end

-- Using this event to change to Hero Talent if enabled.
function WMF:CircleClassHero()
    if not E.Retail then return end
    if not E.private.Thezdin_Data.thezui.HeroTalent then return end

    local configID = C_ClassTalents.GetActiveConfigID()
    local heroSpecID = C_ClassTalents.GetActiveHeroTalentSpec()

    if configID and heroSpecID then
        local subTreeInfo = C_Traits.GetSubTreeInfo(configID, heroSpecID)
        if subTreeInfo then
            local iconElementID = subTreeInfo.iconElementID
            if iconElementID then
                ThezUIMainFrame.CircleClass.classIconTexture:SetAtlas(iconElementID)
                ThezUIMainFrame.CircleClass:SetSize(50, 50)
            end
        end
    else
        local _, classID = UnitClass("player")
        ThezUIMainFrame.CircleClass.classIconTexture:SetTexture(Private.ClassIcon[classID])
    end
end
