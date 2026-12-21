-- Spell damage and session baselines are tracked separately for each school.
local ADDON_NAME, L = ...
local metadata = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
local ID = "TITAN_SLLM"
local current, starts = {}, {}
local schools = {
    [2] = { key = "spellHoly", icon = "spell_holy_holybolt", flag = 1 },
    [3] = { key = "spellFire", icon = "spell_fire_flamebolt", flag = 2 },
    [4] = { key = "spellNature", icon = "spell_nature_thorns", flag = 4 },
    [5] = { key = "spellFrost", icon = "spell_frost_frostbolt02", flag = 8 },
    [6] = { key = "spellShadow", icon = "spell_shadow_shadowbolt", flag = 16 },
    [7] = { key = "spellArcane", icon = "spell_nature_starfall", flag = 32 },
}
local charname = "|c" .. RAID_CLASS_COLORS[select(2, UnitClass("player"))].colorStr .. UnitName("player") .. "|r"

local function SelectedSchools()
    local selection = TitanGetVar(ID, "SpellSchools")
    if type(selection) == "number" and selection >= 1 and selection <= 63 and selection % 1 == 0 then
        return selection
    end
    -- A missing selection uses the school saved by the single-school menu.
    local school = schools[TitanGetVar(ID, "SpellSchool")] or schools[2]
    return school.flag
end

local function SchoolIcon(school)
    return "|TInterface\\Icons\\" .. school.icon .. ":14:14|t"
end

local function Refresh()
    local changed = false
    for school = 2, 7 do
        local ok, value = pcall(function()
            local number = GetSpellBonusDamage(school)
            if issecretvalue and issecretvalue(number) then return nil end
            if type(number) ~= "number" or number ~= number or number == math.huge or number == -math.huge then return nil end
            return number
        end)
        if not ok then value = nil end
        if current[school] ~= value then changed = true end
        current[school] = value
        if starts[school] == nil and current[school] ~= nil then starts[school] = current[school] end
    end
    if changed then TitanPanelButton_UpdateButton(ID) end
    return true
end

local function Format(value)
    return value == nil and "—" or tostring(value)
end

local function Balance(school, showBrackets)
    if current[school] == nil or starts[school] == nil then return "—" end
    local difference = current[school] - starts[school]
    local color = difference > 0 and "|cFF69FF69" or difference < 0 and "|cFFFF2e2e" or "|cFFFFFFFF"
    local text = tostring(difference)
    if showBrackets then text = "[" .. text .. "]" end
    return color .. text .. "|r"
end

local function GetButtonText()
    local parts = {}
    local selection = SelectedSchools()
    local showBalance = TitanGetVar(ID, "ShowBarBalance")
    for index = 2, 7 do
        local school = schools[index]
        if L.IsSchoolSelected(selection, school.flag) then
            local text = SchoolIcon(school) .. " |cFFFFFFFF" .. Format(current[index]) .. "|r"
            if showBalance and current[index] ~= nil and starts[index] ~= nil and current[index] ~= starts[index] then
                text = text .. " " .. Balance(index, true)
            end
            parts[#parts + 1] = text
        end
    end
    return L.spellpower .. ": ", table.concat(parts, "  ")
end

local function GetTooltipText()
    local lines = { L.moreinfo .. charname .. "|cFFFFFFFF.|r", " " }
    for index = 2, 7 do
        local school = schools[index]
        lines[#lines + 1] = L[school.key] .. ":\t|cFFFFFFFF" .. Format(current[index]) .. "|r"
    end
    lines[#lines + 1] = " "
    lines[#lines + 1] = L.session
    local selection = SelectedSchools()
    for index = 2, 7 do
        local school = schools[index]
        if L.IsSchoolSelected(selection, school.flag) then
            lines[#lines + 1] = L[school.key] .. ":\t" .. Balance(index)
        end
    end
    return table.concat(lines, "\n")
end

local function PrepareMenu(eddm, self, id)
    eddm.UIDropDownMenu_AddButton(L.CreateMenuTitle(L.spellSchool))
    for index = 2, 7 do
        local school = schools[index]
        L.AddSchoolMenuToggle(eddm, id, "SpellSchools", SelectedSchools, school.flag, SchoolIcon(school) .. " " .. L[school.key])
    end
    eddm.UIDropDownMenu_AddSeparator()
    L.PrepareAttributesMenu(eddm, self, id, true)
end

L.Elib({
    id = ID,
    name = "Titan|cFFf9251a " .. L.spellpower .. "|r Multi",
    tooltip = L.spellpower,
    icon = "Interface\\Icons\\spell_nature_lightning.blp",
    category = "Information",
    version = metadata(ADDON_NAME, "Version"),
    characterClick = true,
    onUpdate = Refresh,
    getButtonText = GetButtonText,
    getTooltipText = GetTooltipText,
    prepareMenu = PrepareMenu,
    savedVariables = {
        ShowIcon = 1,
        DisplayOnRightSide = false,
        ShowBarBalance = false,
        ShowLabelText = false,
        SpellSchool = 2,
        SpellSchools = 0,
    },
    eventsTable = {
        PLAYER_ENTERING_WORLD = function(self)
            self:UnregisterEvent("PLAYER_ENTERING_WORLD")
            self.PLAYER_ENTERING_WORLD = nil
            Refresh()
        end,
    },
})
