local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)
local WMF = E:GetModule('ThezUI', 'AceEvent-3.0', 'AceTimer-3.0', 'AceHook-3.0')

local oUF = E.oUF
local UF = E:GetModule('UnitFrames')

local CreateFrame = CreateFrame
local CreateTexture = CreateTexture
local CreateFontString = CreateFontString

-- Function to construct and setup the player power bar
function WMF:ConstructPlayerPowerbar(frame)
	local power = CreateFrame("StatusBar", nil, _G.ThezUIMainFrame)
	UF.statusbars[power] = true

	power.PostUpdate = WMF.PostUpdatePower
	power.PostUpdateColor = WMF.PostUpdatePowerColor
	power.colorPower = true

	-- Power bar size and position
	local powerbarHeight = E.private.Thezdin_Data.thezui.Bottombar and 16 or 20
	local powerbarOffsetY = E.private.Thezdin_Data.thezui.Bottombar and 3 or 0

	power:SetStatusBarTexture(Private.ThezUI)
	power:SetSize(203, powerbarHeight)
	power:SetPoint("RIGHT", _G.ThezUIMainFrame, "RIGHT", -8, powerbarOffsetY)
	power:SetFrameLevel(_G.ThezUIMainFrame:GetFrameLevel() - 3)

	-- Text
	power.TextFrame = CreateFrame("Frame", nil, power)
	power.TextFrame:SetSize(16, 37)
	power.TextFrame:SetFrameLevel(power:GetFrameLevel() + 4)

	local powerfontSize = E.private.Thezdin_Data.thezui.powerBarFont.size or 18
	power.Text = power.TextFrame:CreateFontString(nil, 'OVERLAY')
	power.Text:SetPoint("CENTER", power, "TOP", 0, 0)
	power.Text:SetTextColor(1, 1, 1)
	power.Text:SetJustifyH('LEFT')
	power.Text:SetWordWrap(false)
	power.Text:FontTemplate()
	power.Text:SetFont(E.media.normFont, powerfontSize, E.db.general.fontStyle)

	-- Spark
	power.Sparkframe_ = CreateFrame("Frame", nil, power)
	power.Sparkframe_:SetSize(16, 37)
	power.Sparkframe_:SetFrameLevel(power:GetFrameLevel() + 1)
	power.Spark_ = power.Sparkframe_:CreateTexture(nil, "OVERLAY")
	power.Spark_:SetTexture("Interface\\AddOns\\ElvUI_Thezdin\\Media\\Textures\\Glowline.tga")
	power.Spark_:SetSize(10, power:GetHeight())
	power.Spark_:SetBlendMode("ADD")
	power.Spark_:Point('RIGHT', power:GetStatusBarTexture(), 4, 0)

	power.Spark = power.Spark_

	-- Attach power bar to frame
	frame.Power = power
end

-- Function to initialize the standalone power bar
function WMF:PowerBar()
	oUF:RegisterStyle("ThezUI_Powerbar", function(frame)
		self:ConstructPlayerPowerbar(frame)
	end)

	oUF:SetActiveStyle("ThezUI_Powerbar")
	local playerFrame = oUF:Spawn("player", "ThezUI_PowerFrame")
end

do
	local classPowers = { [0] = 'MANA', 'RAGE', 'FOCUS', 'ENERGY' }

	if E.Mists then -- also handled in ConfigEnviroment
		classPowers[4] = 'RUNIC_POWER'
	elseif E.Retail then
		classPowers[4] = 'RUNIC_POWER'
		classPowers[5] = 'PAIN'
		classPowers[6] = 'FURY'
		classPowers[7] = 'LUNAR_POWER'
		classPowers[8] = 'INSANITY'
		classPowers[9] = 'MAELSTROM'
	end

	local function GetRandomPowerColor()
		local color = ElvUF.colors.power[classPowers[random(0, #classPowers)]]
		return color.r, color.g, color.b
	end

	function WMF:PostUpdatePowerColor()
		local parent = self.origParent or self:GetParent()
		if parent.isForced and not self.colorClass then
			local r, g, b = GetRandomPowerColor()
			self:SetStatusBarColor(r, g, b)
		end
	end
end

do
	local ignorePets = { raidpet = true, pet = true }
	local powerTypesFull = { MANA = true, FOCUS = true, ENERGY = true }
	function WMF:PostUpdatePower(unit, cur, min, max)
		local parent = self.origParent or self:GetParent()
		if parent.isForced then
			cur = random(1, 100)
			max = 100
			min = 0

			self.cur = cur
			self.max = max
			self.min = min

			self:SetMinMaxValues(min, max)
			self:SetValue(cur)
		end

		-- Get powerType
		local _, powerType = UnitPowerType(unit)

		-- Determine what to show
		local displayText
		if powerType == 1 or powerType == 17 then
			displayText = string.format("%d", cur)
		elseif max and max > 0 then
			displayText = string.format("%d", (cur / max) * 100)
		else
			displayText = "0"
		end


		-- Update the Text element
		if self.Text then
			self.Text:SetText(displayText)
		end

		-- Logic for Spark visibility
		if cur == 0 or cur == max then
			self.Spark_:Hide()
			self.Text:Hide()
		else
			self.Spark_:Show()
			self.Text:Show()
		end
	end
end
