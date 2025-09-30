local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)
local WMF = E:GetModule('ThezUI', 'AceHook-3.0', 'AceEvent-3.0', 'AceTimer-3.0');

function WMF:CombatTimer()
    local combatTimer = CreateFrame("Frame")
    combatTimer.inCombat = false
    combatTimer.startTime = 0

    combatTimer:RegisterEvent("PLAYER_REGEN_DISABLED") -- Event for entering combat
    combatTimer:RegisterEvent("PLAYER_REGEN_ENABLED")  -- Event for leaving combat

    combatTimer:SetScript("OnEvent", function(self, event)
        if event == "PLAYER_REGEN_DISABLED" then
            self:StartCombat()
        elseif event == "PLAYER_REGEN_ENABLED" then
            self:EndCombat()
        end
    end)

    function combatTimer:StartCombat()
        if not self.inCombat then
            self.startTime = GetTime()
            self.inCombat = true
            self:ShowTimer()
            self.text:SetText("00:00")             -- Reset the timer text
            self.textFrame.timeSinceLastUpdate = 1 -- Force immediate update
        end
    end

    function combatTimer:EndCombat()
        if self.inCombat then
            local combatDuration = GetTime() - self.startTime
            self.inCombat = false
            self:HideTimer()
        end
    end

    function combatTimer:GetCombatDuration()
        if self.inCombat then
            return GetTime() - self.startTime
        end
        return 0
    end

    function combatTimer:ShowTimer()
        if not self.textFrame then
            self.textFrame = CreateFrame("Frame", nil, _G.ThezUIMainFrame.Circle)
            self.textFrame:SetSize(50, 50)
            self.textFrame:SetPoint("CENTER", _G.ThezUIMainFrame.Circle, "BOTTOM", 0, 11)
            self.textFrame:SetFrameLevel(_G.ThezUIMainFrame.Circle:GetFrameLevel() + 1)

            local combatTimerfontSize = E.private.Thezdin_Data.thezui.combatTimerFont.size or 18

            self.text = self.textFrame:CreateFontString(nil, "OVERLAY")
            self.text:SetFont(E.media.normFont, combatTimerfontSize, E.db.general.fontStyle)
            self.text:SetTextColor(1, 0.7882352941176471, 0.0274509803921569, 1)
            self.text:SetPoint("CENTER", self.textFrame, "CENTER")
        end

        self.textFrame.updateInterval = 1 -- Update every second
        self.textFrame.timeSinceLastUpdate = 0

        self.textFrame:SetScript("OnUpdate", function(frame, elapsed)
            frame.timeSinceLastUpdate = frame.timeSinceLastUpdate + elapsed
            if frame.timeSinceLastUpdate >= frame.updateInterval then
                local duration = self:GetCombatDuration()
                local minutes = math.floor(duration / 60)
                local seconds = math.floor(duration % 60)
                self.text:SetText(string.format("%02d:%02d", minutes, seconds))
                frame.timeSinceLastUpdate = 0
            end
        end)
        self.textFrame:Show()
    end

    function combatTimer:HideTimer()
        if self.textFrame then
            self.textFrame:SetScript("OnUpdate", nil)
            self.textFrame:Hide()
        end
    end
end
