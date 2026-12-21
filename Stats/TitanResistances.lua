local ADDON_NAME, L = ...
if type(UnitResistance) ~= "function" then return end
local A, ID = L.LegacyAttributes, "TITAN_RESISTANCES"
-- Resistance indices: 0 Physical, 1 Holy, 2 Fire through 6 Arcane.
local schools = { 2, 3, 4, 5, 6 }
local keys = { [2] = "spellFire", [3] = "spellNature", [4] = "spellFrost", [5] = "spellShadow", [6] = "spellArcane" }
local allSchools = 2 ^ #schools - 1
-- Native character-sheet resistance icons: a 32x256 sheet with 29px rows.
local iconRows = { [2] = 0, [3] = 1, [4] = 3, [5] = 4, [6] = 2 }
local function SchoolIcon(school)
	local top = iconRows[school] * 29
	return "|TInterface\\PaperDollInfoFrame\\UI-Character-ResistanceIcons:14:14:0:0:32:256:0:32:"
		.. top .. ":" .. (top + 29) .. "|t"
end
local values, starts = {}, {}
local function SchoolName(school)
	return _G["RESISTANCE" .. school .. "_NAME"] or L[keys[school]]
end
local function SchoolFlag(school)
	return 2 ^ (school - schools[1])
end
local function SelectedSchools()
	local selection = TitanGetVar(ID, "ResistanceSchools")
	if type(selection) == "number" and selection >= 1 and selection <= allSchools and selection % 1 == 0 then
		return selection
	end
	return allSchools
end
local function PrepareMenu(eddm, self, id)
	eddm.UIDropDownMenu_AddButton(L.CreateMenuTitle(L.spellSchool))
	for _, school in ipairs(schools) do
		L.AddSchoolMenuToggle(eddm, id, "ResistanceSchools", SelectedSchools, SchoolFlag(school),
			SchoolIcon(school) .. " " .. SchoolName(school))
	end
	eddm.UIDropDownMenu_AddSeparator()
	L.PrepareAttributesMenu(eddm, self, id, true)
end
local function Refresh()
	local changed = false
	for _, school in ipairs(schools) do
		local ok, value = pcall(function()
			local _, total, effective = UnitResistance("player", school)
			if L.IsForever then return A.Number(effective) end
			return A.Number(total)
		end)
		if not ok then value = nil end
		if values[school] ~= value then changed = true end
		values[school] = value
		if starts[school] == nil and value ~= nil then starts[school] = value end
	end
	if changed then TitanPanelButton_UpdateButton(ID) end
	return true
end
A.Register(ADDON_NAME, ID, L.resistances, "Interface\\Icons\\spell_nature_resistmagic", Refresh,
	function()
		local parts = {}
		local selection = SelectedSchools()
		local showBalance = TitanGetVar(ID, "ShowBarBalance")
		for _, school in ipairs(schools) do
			if L.IsSchoolSelected(selection, SchoolFlag(school)) then
				local value, start = values[school], starts[school]
				local text = SchoolIcon(school) .. " |cFFFFFFFF" .. A.Format(value) .. "|r"
				if showBalance and value ~= nil and start ~= nil and value ~= start then
					text = text .. " " .. A.Balance(value, start, true)
				end
				parts[#parts + 1] = text
			end
		end
		return L.resistances .. ": ", table.concat(parts, "  ")
	end,
	function()
		local lines = {}
		for _, school in ipairs(schools) do lines[#lines + 1] = A.Row(SchoolName(school), A.Format(values[school])) end
		lines[#lines + 1] = " "
		lines[#lines + 1] = L.session
		for _, school in ipairs(schools) do
			lines[#lines + 1] = SchoolName(school) .. ":\t" .. A.Balance(values[school], starts[school])
		end
		return A.Hint() .. table.concat(lines, "\n")
	end, { showIconOption = true, hideLabelOption = true },
	{ ShowBarBalance = false, ResistanceSchools = allSchools }, PrepareMenu)
