![OpenMW Localization Script](assets/banner.png)

# OpenMW Localization Script

*A universal, community-driven localization system for OpenMW.*

**Version:** 0.1.0 ALPHA  
**Tested with:** OpenMW 0.51.0  
**Development status:** Active development  
**Author:** Quillarion

## Overview

OpenMW Localization Script (OLS) is a modular, language-independent localization system designed for OpenMW.

Its primary goal is to enable localization of game content and modifications without directly editing the original ESM, ESP or OMWADDON files.

Translations are stored in external YAML dictionaries and applied at runtime using the OpenMW Lua API. This approach separates localization from original game data, making translations easier to create, maintain, distribute and update.

The long-term goal of the project is to provide a comprehensive localization system covering all game content supported by OpenMW.

The current ALPHA version represents the first step towards this goal. Its capabilities will expand as new functionality becomes available through the OpenMW Lua API.

## Key Features

- **Runtime localization** – translations are applied without modifying original game or mod files.
- **Language-independent architecture** – supports different target languages through a simple configuration setting.
- **External YAML dictionaries** – human-readable translation files that can be edited using any suitable text editor.
- **Plugin-specific dictionaries** – translations are associated with individual ESM, ESP and OMWADDON files.
- **Exact ID matching** – the primary and most reliable translation method.
- **Global English fallback** – allows translations to be reused across different plugins when the original content matches.
- **Load order awareness** – conflicting ID-based translations are resolved according to the active plugin load order.
- **Translation deduplication** – identical fallback translations are merged internally.
- **Conflict detection** – ambiguous fallback translations are automatically disabled.
- **Full text localization** – supports book contents and magic effect descriptions.
- **Extended name lengths** – bypasses traditional editor name length restrictions for supported record types, allowing natural translations without forced abbreviations.
- **Detailed logging** – provides translation statistics, conflict reports and dictionary validation messages.
- **Error handling** – invalid entries and unreadable dictionaries are reported without interrupting the processing of other valid dictionaries.

## Beyond Traditional Name Length Restrictions

Traditional Morrowind editing tools can impose restrictive name length limits, forcing translators and mod creators to shorten names, use abbreviations or omit important details.

By applying localized names directly at runtime, OLS bypasses these traditional editing restrictions for supported record types.

This allows translators and mod creators to:

- Use complete words instead of forced abbreviations.
- Preserve the full meaning of original names.
- Create more natural and grammatically correct translations.
- Maintain consistent terminology across the game and its mods.
- Use longer, more descriptive names without modifying the original plugins.

This is particularly valuable for languages in which translated names are naturally longer than their English counterparts.

OLS can also be used to replace abbreviated original names with clearer, more descriptive alternatives in the same language.

### OpenMW Interface Compatibility

Extended names integrate naturally with the OpenMW user interface.

During testing with OpenMW 0.51.0, interface elements dynamically expanded to accommodate longer text. Where available space was limited, names were gracefully shortened using an ellipsis (...), maintaining a clean and consistent appearance.

The exact display behavior may depend on the interface element, screen resolution and interface scaling.

For additional technical information, see [Record Names and Length Limitations](docs/SUPPORTED_RECORDS.md#8-record-names-and-length-limitations).

**Translate for meaning, not for character limits.**

## How It Works

The localization process consists of several stages:

1. The script reads the configured target language.
2. Matching YAML dictionaries are discovered and loaded.
3. Dictionary entries are validated.
4. An ID-based translation index is created from dictionaries associated with active plugins.
5. A global English fallback index is created from all valid dictionaries for the selected language.
6. Translations are applied using exact record IDs whenever possible.
7. Remaining records are evaluated against the global English fallback index.
8. Translation results, conflicts and unresolved entries are reported in the OpenMW log.

Exact ID matching always takes priority over English fallback.

Fallback matching is restricted to records of the same type. For books and magic effects, both the original English name and the original text must match.

If multiple different translations exist for the same fallback key, automatic fallback translation is disabled for that key.

The system prioritizes translation accuracy over maximum automatic translation coverage.

## Supported Record Types

The following record types are supported in version 0.1.0 ALPHA:

| Record type | Localized content |
|---|---|
| Activator | Name |
| Book | Name and contents |
| Door | Name |
| GMST | String values |
| Ingredient | Name |
| Light | Name |
| MagicEffect | Name and description |
| Miscellaneous | Name |
| Potion | Name |
| Probe | Name |
| Spell | Name |

GMST records are translated exclusively through exact ID matching.

Additional record types will be introduced when the required functionality becomes available through the OpenMW Lua API.

## Requirements

- OpenMW 0.51.0 (tested version).
- At least one compatible YAML translation dictionary.
- Translation dictionaries encoded in UTF-8.

Compatibility with other OpenMW versions has not yet been officially verified.

## Quick Start

1. Install OpenMW Localization Script as an OpenMW mod.
2. Enable `OpenMWLocalizationScript.omwscripts` in the OpenMW Launcher.
3. Place translation dictionaries in the following directory:

   `scripts/OpenMWLocalizationScript/dictionaries/`

4. Open `scripts/OpenMWLocalizationScript/config.lua`.
5. Set the desired target language.
6. Launch the game.

Translations are applied automatically during content initialization.

## Language Configuration

The target language is defined in `config.lua`.

```lua
return {
    -- Target language code.
    -- Examples: PL, FR, DE, ES, IT, RU.
    targetLanguage = 'PL',
}
```

Each dictionary contains translations for a single target language.

Dictionary filenames follow this convention:

```text
PluginName_LANGUAGE.yaml
```

Examples:

```text
Morrowind_PL.yaml
Tribunal_PL.yaml
Bloodmoon_PL.yaml
Morrowind_FR.yaml
Morrowind_DE.yaml
ExampleMod_PL.yaml
```

Only dictionaries matching the configured target language are loaded.

Dictionaries associated with inactive plugins may still provide global English fallback translations, but they cannot provide exact ID translations.

## Dictionary Examples

### Standard record

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

### French translation

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  FR: Brandy de Cyrodiil
```

### Book translation

```yaml
- Type: Book
  ID: bk_fishystick
  EN: Capn's Guide to the Fishy Stick
  PL: Przyk³adowy tytu³ ksi¹¿ki
  ENText: |-
    <DIV ALIGN="CENTER">
    Example original book content.<BR>
  PLText: |-
    <DIV ALIGN="CENTER">
    Przyk³adowa treœæ ksi¹¿ki.<BR>
```

For books and magic effects:
- The translated text field (PLText, FRText, etc.) is mandatory, even if the translated content is empty.
- The original ENText field is optional for exact ID matching but required for English fallback matching.
- When using English fallback, both EN and ENText must match the original record.
- Original formatting, HTML tags and whitespace should be preserved.
The example above uses illustrative book content. In an actual dictionary, ENText must contain the complete original English text to enable fallback matching..

See the dictionary format documentation for detailed requirements and additional examples.

## Project Structure

```text
Data Files/
+¦¦ OpenMWLocalizationScript.omwscripts
L¦¦ scripts/
    L¦¦ OpenMWLocalizationScript/
        +¦¦ main.lua
        +¦¦ config.lua
        +¦¦ dictionary_loader.lua
        +¦¦ record_handler.lua
        +¦¦ fallback_utils.lua
        L¦¦ dictionaries/
```

The modular architecture separates configuration, dictionary loading, fallback matching and record translation.

## Current Limitations

OpenMW Localization Script is currently in the ALPHA development stage.

Its localization capabilities depend on the functionality exposed by the official OpenMW Lua API.

Record types such as weapons, armor, clothing, containers, NPCs, creatures, races, factions and classes are not currently supported by this release.

Complete localization of dialogue, journal entries and other game content is not yet available.

These limitations do not define the final scope of the project. Support will be expanded as the necessary API functionality becomes available.

## Testing

Version 0.1.0 ALPHA has successfully completed:

- 21 functional tests.
- 4 final regression tests.
- 5 final distribution and installation tests.
- In-game verification using Polish and French translation dictionaries.
- Extended record name and user interface compatibility verification.

During the final Polish dictionary regression test, the script processed 1,897 valid dictionary entries and applied translations to 2,050 records:

| Translation method | Records |
|---|---:|
| Exact ID matching | 1,896 |
| English fallback | 154 |
| Total | 2,050 |

No unresolved active entries, invalid entries or translation conflicts were reported during this test.

These results demonstrate the behavior of the tested configuration and do not represent complete game localization coverage.

## Development Roadmap

The project will continue to evolve alongside OpenMW.

Future development goals include:

- Support for additional record types.
- Expanded localization coverage.
- Improved translation creation and maintenance tools.
- Automated dictionary generation.
- Additional diagnostic and validation tools.
- Community-created translation dictionaries.
- Continued compatibility testing with new OpenMW releases.

Version 1.0.0 is intended to represent comprehensive localization coverage of game content supported by OpenMW.

## Documentation

- [Installation Guide](docs/INSTALLATION.md)
- [Configuration Guide](docs/CONFIGURATION.md)
- [Dictionary Format](docs/DICTIONARY_FORMAT.md)
- [Translation Logic](docs/TRANSLATION_LOGIC.md)
- [Supported Records](docs/SUPPORTED_RECORDS.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)
- [Development Roadmap](ROADMAP.md)
- [Changelog](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md)
- [Example dictionaries](examples/README.md)

## Community and Contributions

OpenMW Localization Script is designed to support a community-driven localization ecosystem.

Translators, mod authors, developers and testers are encouraged to contribute to the project's development.

Translation dictionaries can be created and maintained independently of the core localization script, allowing different language communities to develop their own localization packages.

Feedback, compatibility reports, suggestions and contributions are welcome.

## License

OpenMW Localization Script is licensed under the MIT License.

You are free to use, modify, distribute and build upon this project, including for commercial purposes, provided that the original copyright notice and license terms are preserved.

Community contributions, forks and independent development are welcome.

See [LICENSE](LICENSE) for the full license text.

## Disclaimer

OpenMW Localization Script is an independent community project and is not an official component of OpenMW or Bethesda Softworks.

The Elder Scrolls III: Morrowind and its associated game content belong to their respective rights holders.
