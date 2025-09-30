local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)

-- Defaults: E.global.Thezdin_Data
G.Thezdin_Data = {
	dev = false,
	install_version = nil,
}

-- Defaults: E.private.Thezdin_Data
V.Thezdin_Data = {
	thezui = {
		Frame = false,

		Classbar = false,
		classBarFont = {
			size = 12,
		},

		Castbar = false,
		castbarfont = {
			size = 12,
		},

		PowerBar = false,
		powerBarFont = {
			size = 18,
		},

		Bottombar = false,

		vigorBar = false,
		vigorBarFont = {
			size = 18,
		},

		combatTimer = false,
		combatTimerFont = {
			size = 17,
		},

		scaleSlider = 1,
		HeroTalent = false,
	},
}

-- Defaults: E.db.Thezdin_Data
P.Thezdin_Data = {
}
