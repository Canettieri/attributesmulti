# Changelog

All notable changes to this project will be documented in this file.

## [9.7.0] - 2026-12-21

### Added

- Spell Power can show several magic schools side by side. Choose the schools from the menu to display each icon and value on the bar. The tooltip lists all six schools, and session balances are tracked separately. The menu and tooltip are available in all six supported languages.
- Added **Show Icon** to the Spell Power menu to hide the main plugin icon while keeping the icons beside the school values.
- Added a separate session balance for each magic resistance. All five balances appear in the tooltip, and **Display Session Balance in Bar** shows changes beside their resistance values.
- Added **Schools on Bar** to Magic Resistances so players can choose which resistance icons and values appear on the bar. The tooltip continues to show all five resistances and their session balances.

### Fixed

- Spell Power can now display school-specific bonuses instead of always reading Holy damage. Unavailable or restricted readings display a dash without retaining stale values.
- Colored the full session balance in the Spell Power and Magic Resistances bars, including the brackets.

### Removed

- Removed Magic Resistances from Mists of Pandaria Classic, where the character sheet no longer tracks magic resistance. Spell Power still shows bonuses by school.

## [9.6.0] - 2026-12-08

### Added

- Added a warrior icon to the WoW AddOns list on all supported clients.
- Added **Show XP to Next Level** to the XP bar menu in all six supported languages. It displays the current level, XP remaining, and progress as a percentage, for example [35] 5,000 [90%].

### Fixed

- The two compact XP formats now deselect each other and update their checkmarks while the menu stays open.
- The Forever specialization bar and tooltip now show zero instead of a question mark when the client omits the point count for a talent tree.

### Changed

- The **Hide Rest XP** setting now applies independently to all three XP bar formats.
- Defense and Weapon Skills now display the base value against its cap, with modifiers shown separately, for example 175/175 (+20).
- Updated the Retail interface to 120107 for WoW 12.1.7.

## [9.5.0] - 2026-11-23

### Fixed

- Fixed **Display on Right Side** in the Honor, PvP, Quests, Experience, and Specializations menus using the Titan Panel side-switch API.

## [9.4.0] - 2026-11-18

### Added

- Added a separate Healing Power plugin on Classic Era, TBC Classic, and Forever (Camelot), with session balances, six translations, and protected-value handling.

## [9.3.0] - 2026-11-11

### Fixed

- Preserve fractional mana-regeneration rates and session changes, show the casting rate in tooltips, and replace unavailable readings instead of keeping stale values. Restricted readings during combat show a red Combat label.
- Use Titan's side-switch API in attribute and default plugin menus instead of the removed panel-initialization function.
- Resolve the addon namespace locally when building default plugin menus.

### Added

- Added Magic Resistances with all five schools side by side on the bar and named values in the tooltip.
- Added Defense with the current value, level-based maximum, and session balance.
- Added Weapon Skills with automatic main-hand skill selection, manual selection of learned skills, and session balance.
- Added Health Regeneration using the game's normal and combat regeneration rates.

| New plugin | Retail / Midnight | Mists of Pandaria Classic | TBC Classic | Classic Era | WoW: Forever (Camelot) |
| --- | --- | --- | --- | --- | --- |
| Magic Resistances | No | Yes | Yes | Yes | Yes |
| Defense | No | No | Yes | Yes | Yes |
| Weapon Skills | No | No | Yes | Yes | Yes |
| Health Regeneration | No | No | No | No | Yes |

Each plugin requires its corresponding game API to be available on the client. Defense, Weapon Skills, and Health Regeneration include translations in all six supported languages.

## [9.2.0] - 2026-11-08

### Fixed

- Open the character window through a secure Blizzard button click on clients with secret values, avoiding character-window status bar errors in Forever (Camelot).
- Keep secure click buttons independent of Titan's layout to avoid blocked scale updates during combat.
- Synchronize click button visibility, position, size, and scale after Titan initializes or moves plugins, while preserving character-window access during combat where allowed by the game.

## [9.1.0] - 2026-11-02

### Added

- Added the Item Level plugin to Mists of Pandaria Classic.

## [9.0.0] - 2026-11-01

### Added

- Added a dedicated Forever (Camelot, interface 16001) manifest with 19 plugins, including Spirit, Hit Chance, modern quests, and level-60 experience tracking.
- Added a separate Forever Specializations module for primary/secondary talent profiles, per-tree point distribution, unlocked-profile switching, and equipment bindings saved independently of Retail.
- Added translations for the Forever talent-profile controls in all six supported languages.
- Added `README.md` with installation, usage, and project information.
- Added **Move Right** and **Move Left** actions to plugin menus for changing their position on the Titan bar.

### Changed

- Updated the Retail interface version to 120105 for WoW 12.1.5.
- Kept Forever XP and primary-stat icons independent of Retail expansion constants.
- Reorganized plugin menus into **Bar Text** and **Bar Position** sections, with visual spacing between the sections.
- Reorganized the Specializations menu: specialization choices are followed by an **Options** section for loadouts, equipment, and loot settings, using visual spacing instead of separators.

### Fixed

- Initialized Spirit and Hit Chance session balances from their own values instead of Strength, and skipped unavailable or secret readings.
- Prevented division by zero when the client reports no XP requirement at level cap.
- Kept primary-stat and XP icon variables local to their modules.

## [8.0.0] - 2026-09-21

### Added

- Added a Specializations module that displays the current specialization, talent loadout, loot specialization, and equipment set.
- Added a PvP Information module for Honor and PvP-related details.
- Added right-click menu options to manage talent loadouts, loot specialization, and equipment sets.

### Changed

- Standardized plugin menus with a consistent layout: content, separator, Hide, and Close.
- Improved the visual styling and update behavior of the Specializations module.
- Updated the Retail quest counter to use the current quest limit reported by the game, with color thresholds at 60%, 80%, and 100%.
- Kept the compact quest counter format as `active|max`.
- Updated the Classic quest counter to use dynamic limits and the same color thresholds where supported.

### Fixed

- Corrected session balance baselines for Avoidance, Leech, and Speed.
- Corrected the Armor session balance baseline by using the current armor value on login.
- Corrected the Mana Regeneration session balance baseline by using the current mana regeneration value on login.
- Corrected completed quest detection for failed quests in Classic.
- Fixed the loot specialization submenu state when the menu is reopened.
- Updated talent window access to use the compatible Retail API.
- Added expansion-aware Mana Regeneration icons so the shared module uses icons available in both Retail and Classic.

### Removed

- Removed the duplicate Mana Regeneration load in Classic Era.
- Removed `Classic/TitanManaRegen-ClassicEra.lua` and use the shared Mana Regeneration module instead.
- Removed the duplicate Classic Critical Strike and Stamina modules.
- Updated Classic Era and Mists to use the shared Critical Strike and Stamina modules.
- Kept Quest, Hit Chance, Spirit, and Mastery modules separate where their game API requirements differ.

[9.0.0]: https://github.com/Canettieri/attributesmulti/releases/tag/v9.0.0
[8.0.0]: https://github.com/Canettieri/attributesmulti/releases/tag/v8.0.0
