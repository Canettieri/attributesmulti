--[[
Description: This plugin is part of the "Titan Panel [Attributes] Multi" addon. It shows your XP.
Site: https://www.curseforge.com/wow/addons/titan-panel-attributes-multi
Author: Canettieri
Special Thanks to Eliote.
--]]

local ADDON_NAME, L = ...;
local ACE = LibStub("AceLocale-3.0"):GetLocale("Titan", true)
local GetAddOnMetadata = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
local version = GetAddOnMetadata(ADDON_NAME, "Version")
local ID = "TITAN_XPRCTM"
local AXP
local MXP
local PERC
local LVL
local EXXP
local CHARCOLOR = "|c" .. RAID_CLASS_COLORS[select(2, UnitClass("player"))].colorStr
local charname = "|c" .. RAID_CLASS_COLORS[select(2, UnitClass("player"))].colorStr .. UnitName("player").."|r"
local EXPLVL -- Nível máximo por expansão
local ICON

if UnitFactionGroup("Player") == "Alliance" then
	if L.IsForever or LE_EXPANSION_LEVEL_CURRENT <= LE_EXPANSION_CLASSIC then
		ICON = "236448"  -- Classic Era Alliance
	elseif LE_EXPANSION_LEVEL_CURRENT == LE_EXPANSION_BURNING_CRUSADE then
		ICON = "132486"  -- TBC Alliance
	elseif LE_EXPANSION_LEVEL_CURRENT <= LE_EXPANSION_MISTS_OF_PANDARIA then
		ICON = "463450"  -- Pandaria Alliance
	else
		ICON = "1498974" -- Retail Alliance
	end
else
	if L.IsForever or LE_EXPANSION_LEVEL_CURRENT <= LE_EXPANSION_CLASSIC then
		ICON = "236452"  -- Classic Era Horde
	elseif LE_EXPANSION_LEVEL_CURRENT == LE_EXPANSION_BURNING_CRUSADE then
		ICON = "132485"  -- TBC Horde
	elseif LE_EXPANSION_LEVEL_CURRENT <= LE_EXPANSION_MISTS_OF_PANDARIA then
		ICON = "463451"  -- Pandaria Horde
	else
		ICON = "1498975" -- Retail Horde
	end
end

if L.IsForever or LE_EXPANSION_LEVEL_CURRENT <= LE_EXPANSION_CLASSIC then
	EXPLVL = 60  -- Vanilla Classic
elseif LE_EXPANSION_LEVEL_CURRENT == LE_EXPANSION_BURNING_CRUSADE then
	EXPLVL = 70  -- The Burning Crusade
elseif LE_EXPANSION_LEVEL_CURRENT <= LE_EXPANSION_MISTS_OF_PANDARIA then
	EXPLVL = 90  -- Mists de Pandária
else
	EXPLVL = 90  -- Retail
end
-----------------------------------------------
local function UpdateAll(self)

	--local restState = GetRestState();
	local pXP, pMaxXP = UnitXP("player"), UnitXPMax("player"); -- Quantidade atual e quantidade máxima do nível atual
	local rPos = pMaxXP > 0 and (pXP / pMaxXP) * 100 or 0; -- No XP bar at level cap
	local level = UnitLevel("player") -- Nível do personagem
	local exhaustionXP = GetXPExhaustion() -- Rest XP

	AXP = pXP
	MXP = pMaxXP
	PERC = rPos
	LVL = level
	EXXP = exhaustionXP or 0

	TitanPanelButton_UpdateButton(self.registry.id)
end
-----------------------------------------------
local eventsTable = {
	PLAYER_XP_UPDATE = UpdateAll,
	PLAYER_ENTERING_WORLD = UpdateAll, -- Jogador entra no Mundo
	PLAYER_UPDATE_RESTING = UpdateAll,
	PLAYER_LEVEL_UP = UpdateAll,
	UPDATE_EXHAUSTION = UpdateAll, -- Atualiza rest XP em tempo real
}
-----------------------------------------------
local function GetButtonText(self, id)
	if LVL < EXPLVL and MXP > 0 then
		local toUp = MXP - AXP
		local text
		if TitanGetVar(id, "RemainingXPText") then
			text = string.format("|cFFFFFFFF[|r%s%d|cFFFFFFFF]|r |cFFFF2e2e%s|r |cFFFFFFFF[|cFF69FF69%d%%|cFFFFFFFF]|r",
				CHARCOLOR, LVL, formatNumber(toUp, '.'), math.floor(PERC))
		elseif TitanGetVar(id, "SimpleText") then
			text = "|cFF69FF69 " .. (formatNumber(AXP, '.')) .. "|r|||cFFFFFFFF" .. (formatNumber(MXP, '.')) .. " |cFFFFFFFF[|cFF69FF69" .. (string.format("%.1f", PERC)) .. "%|r|cFFFFFFFF] "
		else
			text = "|cFFFFFFFF[|r" .. CHARCOLOR .. LVL .. "|cFFFFFFFF]|r|cFF69FF69 " .. (formatNumber(AXP, '.')) .. "|r|||cFFFFFFFF" .. (formatNumber(MXP, '.')) .. " |cFFFF2e2e(" .. (formatNumber(toUp, '.')) .. ")|r |cFFFFFFFF[|cFF69FF69" .. (string.format("%.1f", PERC)) .. "%|r|cFFFFFFFF]"
		end

		if EXXP > 0 and not TitanGetVar(id, "HideRest") then
			local restperc = (EXXP / ((MXP / 100) * 1.5))
			text = text .. "   |TInterface\\Icons\\spell_nature_sleep:0|t |cFFFFFFFF[|r|cffe6cc80" .. (string.format("%.1f", restperc)) .. "%|r|cFFFFFFFF] " .. (formatNumber(EXXP, '.'))
		end

		return L["xp"] .. ": ", text
	else
		return L["xp"] .. ": ", "|cFFFFFFFF[|r" .. CHARCOLOR .. LVL .. "|cFFFFFFFF]|cFF69FF69 " .. L["maxlvl"]
	end
end
-----------------------------------------------
local function GetTooltipText(self, id)
	if LVL < EXPLVL and MXP > 0 then
		local toUp = MXP - AXP
		local restperc = (EXXP / ((MXP / 100) * 1.5))

		local AXPttp = L["actualXP"] .. "\t|cFFFFFFFF" .. (formatNumber(AXP, '.')) .. "|r\n"
		local MXPttp = L["needXP"] .. "\t|cFFFFFFFF" .. (formatNumber(MXP, '.')) .. "|r\n"
		local toUpttp = L["XPtoUp"] .. "\t|cFFFFFFFF" .. (formatNumber(toUp, '.')) .. "|r\n"
		local PERCttp = L["percentage"] .. "\t|cFFFFFFFF" .. (string.format("%.1f", PERC)) .. "%|r"
		local EXXPttp = L["restxp"] .. "\t|cFFFFFFFF" .. (formatNumber(EXXP, '.')) .. "|r\n"
		local PERCRttp = L["restprogr"] .. "\t|cFFFFFFFF" .. (string.format("%.1f", restperc)) .. "%"

		local restInttp = "\n \n" .. L["restttp"] .. "\n" .. EXXPttp .. PERCRttp
		if EXXP == 0 then
			restInttp = ""
		end

		local ttpText = L["moreinfo"] .. charname .. "|cFFFFFFFF.|r\n \n" .. AXPttp .. MXPttp .. toUpttp .. PERCttp .. restInttp

		return ttpText

	else
		return L["maxttp"]
	end
end
-----------------------------------------------
local function ToggleTextFormat(button, id, other)
	local selected = button.value
	local enabled = not TitanGetVar(id, selected)
	if enabled then
		TitanSetVar(id, other, false)
	end
	TitanSetVar(id, selected, enabled)

	for _, item in ipairs({ button:GetParent():GetChildren() }) do
		if item:IsShown() and (item.value == selected or item.value == other) then
			local checked = TitanGetVar(id, item.value) and true or false
			local name = item:GetName()
			item.checked = checked
			_G[name .. "Check"]:SetShown(checked)
			_G[name .. "UnCheck"]:SetShown(not checked)
			if checked then
				item:LockHighlight()
			else
				item:UnlockHighlight()
			end
		end
	end

	TitanPanelButton_UpdateButton(id)
end

function PrepareMenu(eddm, self, id)
	if TitanGetVar(id, "RemainingXPText") and TitanGetVar(id, "SimpleText") then
		TitanSetVar(id, "SimpleText", false)
	end
	eddm.UIDropDownMenu_AddButton(L.CreateMenuTitle(TitanPlugins[id].menuText))
	eddm.UIDropDownMenu_AddButton(L.CreateMenuTitle(L["buttonText"]))

	local info = {};
	info.text = L["simpleText"];
	info.value = "SimpleText";
	info.func = function(button) ToggleTextFormat(button, id, "RemainingXPText") end;
	info.keepShownOnClick = true;
	info.checked = TitanGetVar(id, "SimpleText");
	eddm.UIDropDownMenu_AddButton(info);

	info = {};
	info.text = L["showRemainingXP"];
	info.value = "RemainingXPText";
	info.func = function(button) ToggleTextFormat(button, id, "SimpleText") end;
	info.keepShownOnClick = true;
	info.checked = TitanGetVar(id, "RemainingXPText");
	eddm.UIDropDownMenu_AddButton(info);

	info = {};
	info.text = L["hiderest"];
	info.func = function() TitanToggleVar(id, "HideRest"); TitanPanelButton_UpdateButton(id); end
	info.checked = TitanGetVar(id, "HideRest");
	info.keepShownOnClick = true
	eddm.UIDropDownMenu_AddButton(info);

	local info = {};
	info.text = ACE["TITAN_CLOCK_MENU_DISPLAY_ON_RIGHT_SIDE"];
	info.func = function() TitanUtils_SwapButtonSide(id) end
	info.checked = TitanGetVar(id, "DisplayOnRightSide");
	info.keepShownOnClick = true
	eddm.UIDropDownMenu_AddButton(info);

	L.AddBarPositionMenu(eddm, id)

	eddm.UIDropDownMenu_AddButton({
		notCheckable = true,
		text = ACE["TITAN_PANEL_MENU_HIDE"],
		func = function() TitanPanelRightClickMenu_Hide(id) end
	})

	info = {};
	info.text = CLOSE;
	info.notCheckable = true
	info.keepShownOnClick = false
	eddm.UIDropDownMenu_AddButton(info);
end
-----------------------------------------------
L.Elib({
	id = ID,
	name = "Titan|cFFf9251a " .. L["xp"] .. " Multi",
	tooltip = L["xp"],
	icon = ICON,
	category = "Information",
	version = version,
	characterClick = true,
	getButtonText = GetButtonText,
	getTooltipText = GetTooltipText,
	eventsTable = eventsTable,
	prepareMenu = PrepareMenu,
	savedVariables = {
		ShowIcon = 1,
		DisplayOnRightSide = false,
		SimpleText = false,
		RemainingXPText = false,
		HideRest = false,
		ShowLabelText = false,
	},
})
