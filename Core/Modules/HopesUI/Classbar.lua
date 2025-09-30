local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)
local WMF = E:GetModule('ThezUI', 'AceHook-3.0', 'AceEvent-3.0', 'AceTimer-3.0')
local UF = E:GetModule('UnitFrames')

local Classbar
local UnitClass = UnitClass
local UnitPowerMax = UnitPowerMax
local UnitPower = UnitPower
local GetShapeshiftFormID = GetShapeshiftFormID
local GetSpecialization = GetSpecialization
local CreateFrame = CreateFrame
local CreateFontString = CreateFontString
local CreateTexture = CreateTexture
local RegisterEvent = RegisterEvent

-- Power type lookup table
local classPowerTypes = {
	ROGUE = Enum.PowerType.ComboPoints,
	DRUID = function()
		local index = GetShapeshiftFormID()
		if index == 1 then return Enum.PowerType.ComboPoints end
	end,
	MONK = function()
		local spec = GetSpecialization()
		if spec == 3 then
			return Enum.PowerType.Chi
		end
		return nil
	end,
	WARRIOR = Enum.PowerType.Rage,
	PALADIN = Enum.PowerType.HolyPower,
	WARLOCK = Enum.PowerType.SoulShards,
	DEATHKNIGHT = Enum.PowerType.Runes,
	MAGE = Enum.PowerType.ArcaneCharges,
	EVOKER = Enum.PowerType.Essence,
	SHAMAN = Enum.PowerType.Maelstrom,
	PRIEST = Enum.PowerType.Insanity
}

local function GetClassPowerType()
	local _, playerClass = UnitClass("player")
	local powerInfo = classPowerTypes[playerClass]

	if not powerInfo then return nil end

	if type(powerInfo) == "function" then
		return powerInfo() or nil -- if function returns nothing, fallback to nil
	else
		return powerInfo
	end
end


local function UpdateClassBarColor(statusBar, classResource, powerType)
	local _, playerClass = UnitClass("player")
	local isRunes = powerType == Enum.PowerType.Runes
	local colors = UF.db.colors.classResources

	-- define once at top
	local fallback = { r = 0.7, g = 0.7, b = 0.7 }

	-- inside your UpdateClassBar
	local isRunes = powerType == Enum.PowerType.Runes

	-- choose your table
	local classColor
	if isRunes then
		local spec = GetSpecialization()

		local color = {
			[1] = { 1, 0.25, 0.25, 1 }, -- Blood
			[2] = { 0.25, 1, 1, 1 }, -- Frost
			[3] = { 0.25, 1, 0.25, 1 }, -- Unholy
			[4] = { 0.5, 0.5, 0.5, 1 } -- Default
		}

		classColor = color[spec] or color[4] or fallback
	else
		classColor =
			(powerType == Enum.PowerType.ComboPoints and colors.comboPoints) or
			(powerType == Enum.PowerType.Essence and colors.EVOKER) or
			(powerType == Enum.PowerType.Chi and colors.MONK) or
			(powerType == Enum.PowerType.Maelstrom and colors.SHAMAN) or
			colors[E.myclass] or
			fallback
	end

	if not Classbar or not Classbar.statusBars then
		return -- skip update if class bar hasn't been built yet
	end

	-- now loop the bars
	for i, statusBar in ipairs(Classbar.statusBars) do
		local r, g, b

		if isRunes then
			r, g, b = unpack(classColor or { 0.5, 0.5, 0.5 })
		else
			local color = classColor[i]
			if not color or not color.r or not color.g or not color.b then
				color = classColor
			end

			r = color and color.r or fallback.r
			g = color and color.g or fallback.g
			b = color and color.b or fallback.b
		end


		statusBar:SetStatusBarColor(r, g, b)
	end
end

local function UpdateClassBar()
	local powerType = GetClassPowerType()
	if not powerType then
		if _G.PHClassBar and _G.PHClassBar:IsShown() then
			_G.PHClassBar:Hide()
		end
		return -- bail out early to avoid bad API call
	end


	local _, playerClass = UnitClass("player")
	local maxClassResource = UnitPowerMax("player", powerType)
	local classResource = UnitPower("player", powerType)

	if Classbar.statusBars then
		-- Hide any existing status bars
		for _, statusBar in ipairs(Classbar.statusBars) do
			statusBar:Hide()
		end
	end

	Classbar.classBar:Hide()
	Classbar.percentText:Hide()

	local useStatusBar = false
	local useClassBar = false

	-- Determine whether to use class bar or status bars
	if (playerClass == "PALADIN" and powerType == Enum.PowerType.HolyPower) or
		(playerClass == "ROGUE" and powerType == Enum.PowerType.ComboPoints) or
		(playerClass == "MONK" and powerType == Enum.PowerType.Chi) or
		(playerClass == "WARLOCK" and powerType == Enum.PowerType.SoulShards) or
		(playerClass == "DEATHKNIGHT" and powerType == Enum.PowerType.Runes) or
		(playerClass == "DRUID" and powerType == Enum.PowerType.ComboPoints) or
		(playerClass == "EVOKER" and powerType == Enum.PowerType.Essence) or
		(playerClass == "MAGE" and powerType == Enum.PowerType.ArcaneCharges) then
		useStatusBar = true
	elseif (playerClass == "SHAMAN" and powerType == Enum.PowerType.Maelstrom) or
		(playerClass == "PRIEST" and powerType == Enum.PowerType.Insanity and spec == 3) or
		(playerClass == "DRUID" and (powerType == Enum.PowerType.Rage or powerType == Enum.PowerType.LunarPower)) then
		useClassBar = true
	end

	if useClassBar then
		Classbar.classBar:SetMinMaxValues(0, maxClassResource)
		Classbar.classBar:SetValue(classResource)
		Classbar.classBar:Show()

		local powerPercent = math.floor((classResource / maxClassResource) * 100)

		if classResource == maxClassResource or classResource == 0 then
			Classbar.percentText:Hide()
			Classbar.glowLine:Hide()
		else
			Classbar.percentText:Show()
			Classbar.percentText:SetText(classResource)
			Classbar.glowLine:Show()
			local glowPosition = (1 - (classResource / maxClassResource)) * Classbar:GetWidth()
			Classbar.glowLine:SetPoint("CENTER", Classbar.classBar, "LEFT", glowPosition - 1.5, 0)
		end

		UpdateClassBarColor(Classbar.classBar, classResource, powerType)
	elseif useStatusBar then
		-- Ensure Classbar.statusBars table exists
		if not Classbar.statusBars then
			Classbar.statusBars = {}
		end

		-- Handle Runes separately
		if powerType == Enum.PowerType.Runes then
			classResource = 0
			for i = 1, maxClassResource do
				local start, duration, runeReady = GetRuneCooldown(i)
				if runeReady then
					classResource = classResource + 1
				end
			end
		end

		-- Create or update status bars for each resource
		for i = 1, maxClassResource do
			local statusBar = Classbar.statusBars[i]

			if not statusBar then
				-- Create new status bar if it doesn't exist
				statusBar = CreateFrame("StatusBar", nil, Classbar)
				statusBar:SetStatusBarTexture(Private.ThezUI)
				statusBar:SetReverseFill(true)
				statusBar:SetOrientation("HORIZONTAL")
				statusBar:SetMinMaxValues(0, 1)

				if powerType == Enum.PowerType.Runes then
					statusBar:SetScript("OnUpdate", function(self, elapsed)
						local start, duration, runeReady = GetRuneCooldown(self.index)
						if not runeReady and start and duration then
							local remaining = duration - (GetTime() - start)
							if remaining > 0 then
								self:SetValue((duration - remaining) / duration)
								self:SetStatusBarColor(0.5, 0.5, 0.5) -- Gray color
							else
								self:SetValue(1)
								UpdateClassBarColor(self, self.index, powerType)
							end
						else
							self:SetValue(1)
							UpdateClassBarColor(self, self.index, powerType)
						end
					end)
				end

				table.insert(Classbar.statusBars, statusBar)
			end

			statusBar.index = i

			-- Update width and position of status bars
			local width = (Classbar:GetWidth() - (maxClassResource - 0)) / maxClassResource + 1
			statusBar:SetSize(width, Classbar:GetHeight())
			statusBar:SetPoint("RIGHT", Classbar, "RIGHT", -((i - 1) * (width + 0)), 0)

			-- Set the resource value (either 0 or 1 depending on availability)
			local resourceValue = (classResource >= i) and 1 or 0
			statusBar:SetMinMaxValues(0, 1)
			statusBar:SetValue(resourceValue)

			-- Update status bar color
			UpdateClassBarColor(statusBar, i, powerType)

			statusBar:Show()
		end
	end
end


function WMF:ClassBar()
	Classbar = CreateFrame("Frame", "PHClassBar", _G.ThezUIMainFrame)
	local barHeight = E.private.Thezdin_Data.thezui.Bottombar and 16 or 20
	Classbar:SetSize(203, barHeight)
	Classbar:SetPoint("LEFT", _G.ThezUIMainFrame, "LEFT", 8, E.private.Thezdin_Data.thezui.Bottombar and 3 or 0)
	Classbar:SetFrameLevel(_G.ThezUIMainFrame:GetFrameLevel() - 3)

	Classbar.classBar = CreateFrame("StatusBar", nil, Classbar)
	Classbar.classBar:SetMinMaxValues(0, 1)
	Classbar.classBar:SetValue(0)
	Classbar.classBar:SetAllPoints(true)
	Classbar.classBar:SetStatusBarTexture(Private.ThezUI)
	Classbar.classBar:SetReverseFill(true)

	Classbar.percentTextFrame = CreateFrame("Frame", nil, Classbar)
	Classbar.percentTextFrame:SetSize(16, 37)
	Classbar.percentTextFrame:SetFrameLevel(Classbar:GetFrameLevel() + 4)

	local classBarfontSize = E.private.Thezdin_Data.thezui.classBarFont.size or 18
	Classbar.percentText = Classbar.percentTextFrame:CreateFontString(nil, "OVERLAY")
	Classbar.percentText:SetFont(E.media.normFont, classBarfontSize, E.db.general.fontStyle)
	Classbar.percentText:SetPoint("CENTER", Classbar.classBar, "TOP", 0, 0)

	Classbar.glowLine = Classbar.classBar:CreateTexture(nil, "OVERLAY")
	Classbar.glowLine:SetAtlas("!CalloutGlow-NineSlice-EdgeLeft")
	Classbar.glowLine:SetSize(10, barHeight)
	Classbar.glowLine:SetPoint("CENTER", Classbar.classBar, "LEFT", 5, 5)
	Classbar.glowLine:SetBlendMode("ADD")
	Classbar.glowLine:SetTexCoord(1, 0, 0, 1)
	Classbar.glowLine:Hide()

	local events = {
		"UNIT_POWER_UPDATE",
		"PLAYER_ENTERING_WORLD",
		"RUNE_POWER_UPDATE",
		"UPDATE_SHAPESHIFT_FORM",
		"PLAYER_TALENT_UPDATE",
		"SPELLS_CHANGED",
	}

	for _, event in ipairs(events) do
		Classbar:RegisterEvent(event)
	end

	Classbar:SetScript("OnEvent", function(self, event, ...)
		UpdateClassBar()
	end)

	UpdateClassBar()
end
