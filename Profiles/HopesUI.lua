local Name, Private = ...
local E, L, V, P, G = unpack(ElvUI)

function Thezdin_Data:Setup_ThezUI()
	E.db["movers"]["ThezUIAnchorMover"] = "BOTTOM,ElvUIParent,BOTTOM,0,408"

	E.private["Thezdin_Data"]["thezui"]["Bottombar"] = true
	E.private["Thezdin_Data"]["thezui"]["Castbar"] = true
	E.private["Thezdin_Data"]["thezui"]["Classbar"] = true
	E.private["Thezdin_Data"]["thezui"]["Frame"] = true
	E.private["Thezdin_Data"]["thezui"]["HeroTalent"] = true
	E.private["Thezdin_Data"]["thezui"]["PowerBar"] = true
	E.private["Thezdin_Data"]["thezui"]["combatTimer"] = true
	E.private["Thezdin_Data"]["thezui"]["vigorBar"] = true

	Private:Print(L["Main Frame has been set."])
end
