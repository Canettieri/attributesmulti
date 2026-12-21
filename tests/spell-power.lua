local config, locale
local values
local secret = newproxy(true)
issecretvalue = function(value) return rawequal(value, secret) end
GetLocale = function() return locale end
C_AddOns = { GetAddOnMetadata = function() return "test" end }
RAID_CLASS_COLORS = { PRIEST = { colorStr = "ffffffff" } }
UnitClass = function() return "Priest", "PRIEST" end
UnitName = function() return "Tester" end
TitanGetVar = function(_, key) return config.savedVariables[key] end
TitanSetVar = function(_, key, value) config.savedVariables[key] = value end
TitanPanelButton_UpdateButton = function() end
GetSpellBonusDamage = function(school)
    if values[school] == "error" then error("Unavailable") end
    return values[school]
end

-- Run the dropdown's click handler with mock frames and checkmark textures.
local dropdown = {}
LibStub = setmetatable({ NewLibrary = function() return dropdown end }, {
    __call = function() return { GetLocale = function() return {} end } end,
})
TOOLTIP_DEFAULT_BACKGROUND_COLOR = { r = 0, g = 0, b = 0 }
TOOLTIP_DEFAULT_COLOR = TOOLTIP_DEFAULT_BACKGROUND_COLOR
local function Noop() end
local function MockFrame(_, name, parent)
    local frame = setmetatable({}, { __index = function() return Noop end })
    frame.GetName = function() return name end
    frame.GetParent = function() return parent end
    frame.GetFrameLevel = function() return 0 end
    frame.GetFont = function() return nil, 12 end
    frame.SetShown = function(self, shown) self.shown = shown end
    frame.Show = function(self) self:SetShown(true) end
    frame.Hide = function(self) self:SetShown(false) end
    frame.CreateTexture = MockFrame
    frame.CreateFontString = MockFrame
    if name then _G[name] = frame end
    return frame
end
CreateFrame = MockFrame
SOUNDKIT = { U_CHAT_SCROLL_BUTTON = 0 }
PlaySound = Noop
assert(loadfile("Core/ElioteDropDownMenu-1.0.lua"))()

local function Load(path, L) assert(loadfile(path))("TitanAttributesMulti", L) end
local function Run()
    values = { [2] = 100, [3] = 110, [4] = 120, [5] = 130, [6] = 140, [7] = 150 }
    local L = {}
    Load("Core/AttributesCore.lua", L)
    L.Elib = function(c) config = c end
    L.PrepareAttributesMenu = Noop
    Load("Core/languages/enUS-default.lua", L)
    if locale ~= "enUS" then Load("Core/languages/" .. locale .. ".lua", L) end
    Load("Stats/TitanSpellPower.lua", L)
    config.eventsTable.PLAYER_ENTERING_WORLD({ UnregisterEvent = Noop })
    local function Text() return select(2, config.getButtonText()) end
    local function Contains(text, part) return text:find(part, 1, true) ~= nil end
    assert(Contains(Text(), "holybolt:14:14|t |cFFFFFFFF100|r"))
    config.savedVariables.SpellSchool = 6
    assert(Contains(Text(), "shadowbolt:14:14|t |cFFFFFFFF140|r"))
    config.savedVariables.ShowBarBalance = true
    values[6], values[3] = 175, 104
    config.onUpdate()

    local rows
    local function Menu()
        rows = {}
        config.prepareMenu({
            UIDropDownMenu_AddButton = function(row)
                local name = "SpellPowerTest" .. (#rows + 1)
                row.GetName = function() return name end
                row.LockHighlight = Noop
                row.UnlockHighlight = Noop
                MockFrame(nil, name .. "Check"):SetShown(row.checked)
                MockFrame(nil, name .. "UnCheck"):SetShown(not row.checked)
                rows[#rows + 1] = row
            end,
            UIDropDownMenu_AddSeparator = Noop,
        }, nil, config.id)
    end
    local function Check(index, checked)
        local row = rows[index]
        assert(row.keepShownOnClick and row.isNotRadio)
        assert(row.checked == checked and _G[row:GetName() .. "Check"].shown == checked)
        assert(_G[row:GetName() .. "UnCheck"].shown == not checked)
    end
    Menu()
    assert(rows[1].text == L.spellSchool)
    dropdown.UIDropDownMenuButton_OnClick(rows[3]) -- Add Fire.
    Check(3, true)
    Check(6, true)
    local fire = "flamebolt:14:14|t |cFFFFFFFF104|r |cFFFF2e2e[-6]|r"
    local shadow = "shadowbolt:14:14|t |cFFFFFFFF175|r |cFF69FF69[35]|r"
    assert(Contains(Text(), fire) and Contains(Text(), shadow))
    assert(not Contains(Text(), "holybolt"))

    local tooltip = config.getTooltipText()
    for _, key in ipairs({ "spellHoly", "spellFire", "spellNature", "spellFrost", "spellShadow", "spellArcane" }) do
        assert(Contains(tooltip, L[key] .. ":\t|cFFFFFFFF"))
    end
    assert(Contains(tooltip, L.spellFire .. ":\t|cFFFF2e2e-6|r"))
    assert(Contains(tooltip, L.spellShadow .. ":\t|cFF69FF6935|r"))

    Menu()
    for index = 2, 7 do Check(index, index == 3 or index == 6) end
    dropdown.UIDropDownMenuButton_OnClick(rows[3]) -- Remove Fire.
    Check(3, false)
    dropdown.UIDropDownMenuButton_OnClick(rows[6]) -- Keep the last school.
    Check(6, true)
    assert(Contains(Text(), shadow) and not Contains(Text(), fire))

    values[6] = secret
    config.onUpdate()
    assert(Contains(Text(), "—") and not Contains(Text(), "["))
    values[6] = "error"
    config.onUpdate()
    assert(Contains(Text(), "—"))
    values[6] = 120
    config.onUpdate()
    assert(Contains(Text(), "-20"))

    config.savedVariables.SpellSchool = 99
    assert(Contains(Text(), "shadowbolt")) -- The saved multiselect takes precedence.
    config.savedVariables.SpellSchools = 99
    assert(Contains(Text(), "holybolt"))
end

for _, language in ipairs({ "enUS", "ptBR", "deDE", "esES", "koKR", "ruRU" }) do
    locale = language
    Run()
end
print("Spell Power: six locales, multiple icons, live menu marks, migration, session balances and restricted readings passed")
