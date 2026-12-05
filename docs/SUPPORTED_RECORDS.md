# Supported Records

[Back to README](../README.md)

**Script version:** 0.1.0 ALPHA  
**Tested OpenMW version:** 0.51.0

## 1. Overview

OpenMW Localization Script aims to provide comprehensive localization coverage of game content supported by OpenMW.

The current implementation relies on the functionality exposed by the official OpenMW Lua API.

Consequently, not all record types and localizable fields can currently be modified by the script.

This document describes the current localization coverage, tested functionality and known limitations of version 0.1.0 ALPHA.

Support will be expanded as additional functionality becomes available through the OpenMW Lua API.

## 2. Support Status Definitions

The following status categories are used throughout this document:

| Status | Description |
|---|---|
| Supported | Implemented and successfully tested in OpenMW. |
| Tested – unavailable | Runtime localization was investigated or tested but could not be implemented successfully using the tested API. |
| Not supported | Not implemented in the current release. |
| Indirect localization | Does not require a separate translation entry for its relevant displayed content. |

A record type being accessible through the Lua API does not necessarily mean that its localizable fields can be modified.

Read access and write access must be considered separately.

## 3. Supported Record Types

Version 0.1.0 ALPHA supports the following 11 record types:

| Record type | Localized fields | Exact ID | EN fallback |
|---|---|---|---|
| Activator | Name | Yes | Yes |
| Book | Name, contents | Yes | Yes* |
| Door | Name | Yes | Yes |
| GMST | String value | Yes | No |
| Ingredient | Name | Yes | Yes |
| Light | Name | Yes | Yes |
| MagicEffect | Name, description | Yes | Yes* |
| Miscellaneous | Name | Yes | Yes |
| Potion | Name | Yes | Yes |
| Probe | Name | Yes | Yes |
| Spell | Name | Yes | Yes |

*English fallback for books and magic effects requires matching original names and original text.

The dictionary `Type` field must use the exact spelling and capitalization shown in this table.

## 4. Supported Record Details

### 4.1. Activator

**Status:** Supported

Localized fields:

- Name.

Activator records represent interactive objects that may perform specific actions when activated.

The script supports localization of their record names.

Dictionary example:

```yaml
- Type: Activator
  ID: example_activator_01
  EN: Ancient Shrine
  PL: Staro¿ytna kapliczka
```

Associated scripts, activation messages and other scripted behavior are not localized through the Activator record handler.

### 4.2. Book

**Status:** Supported

Localized fields:

- Name.
- Book contents.

Dictionary example:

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

The translated text field is mandatory.

English fallback requires both the original name and the original contents to match.

Supported functionality includes:

- Book title localization.
- Book content localization.
- Scroll and document localization when represented by Book records.
- Empty book contents.
- Multiline text.
- Existing HTML-like book formatting.
- Intentional formatting changes supplied through translated text.

The script does not automatically repair or validate book formatting.

### 4.3. Door

**Status:** Supported

Localized fields:

- Name.

Dictionary example:

```yaml
- Type: Door
  ID: example_door_01
  EN: Wooden Door
  PL: Drewniane drzwi
```

Door record localization does not include destination cell names.

When a door displays a destination name originating from a separate cell record, translating the Door record alone may not localize the entire displayed label.

### 4.4. GMST

**Status:** Supported

Localized fields:

- String game setting values.

Dictionary example:

```yaml
- Type: GMST
  ID: sValue
  EN: Value
  PL: Wartoœæ
```

GMST localization can be used for various interface strings, labels, messages and other text stored in game settings.

GMST records are translated exclusively through exact ID matching.

They are excluded from global English fallback, fallback deduplication and fallback conflict detection.

Only string game settings intended for localization should be included in translation dictionaries.

Numeric settings and unrelated technical values are outside the intended localization scope.

### 4.5. Ingredient

**Status:** Supported

Localized fields:

- Name.

Dictionary example:

```yaml
- Type: Ingredient
  ID: ingred_bread_01
  EN: Bread
  PL: Chleb
```

Ingredient properties, associated magic effects and gameplay values are not modified by the Ingredient record handler.

Magic effect names may be localized separately through their corresponding translation sources.

### 4.6. Light

**Status:** Supported

Localized fields:

- Name.

Dictionary example:

```yaml
- Type: Light
  ID: example_light_01
  EN: Lantern
  PL: Latarnia
```

Light properties such as color, radius, duration and other gameplay attributes are not modified.

### 4.7. MagicEffect

**Status:** Supported

Localized fields:

- Name.
- Description.

Dictionary example:

```yaml
- Type: MagicEffect
  ID: waterbreathing
  EN: Water Breathing
  PL: Oddychanie pod wod¹
  ENText: |-
    Example original magic effect description.
  PLText: |-
    Przyk³adowy opis efektu magicznego.
```

The translated description field is mandatory.

English fallback requires both the original effect name and the original description to match.

Magic effect names and descriptions have been successfully localized through both exact ID matching and English fallback.

#### Relationship Between MagicEffect and GMST

Some displayed magic effect names may originate from associated GMST string values.

For example, the Water Breathing effect may have related localization entries in both record types:

```yaml
- Type: MagicEffect
  ID: waterbreathing
  EN: Water Breathing
  PL: Oddychanie pod wod¹
  PLText: |-
    Przyk³adowy opis efektu magicznego.

- Type: GMST
  ID: sEffectWaterBreathing
  EN: Water Breathing
  PL: Oddychanie pod wod¹
```

Dictionary authors should maintain consistent terminology between related MagicEffect and GMST entries.

Depending on the interface context, translating both sources may be necessary to achieve consistent localization.

Magic effect gameplay properties are not modified.

### 4.8. Miscellaneous

**Status:** Supported

Localized fields:

- Name.

Dictionary example:

```yaml
- Type: Miscellaneous
  ID: example_misc_01
  EN: Silver Goblet
  PL: Srebrny puchar
```

The dictionary type name is `Miscellaneous`.

Do not use alternative names such as `Misc` or `MiscItem`.

### 4.9. Potion

**Status:** Supported

Localized fields:

- Name.

Dictionary example:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

Potion localization supports exact ID matching and global English fallback.

Potion effects, weight, value and other gameplay properties are not modified by the Potion record handler.

### 4.10. Probe

**Status:** Supported

Localized fields:

- Name.

Dictionary example:

```yaml
- Type: Probe
  ID: example_probe_01
  EN: Apprentice's Probe
  PL: Sonda ucznia
```

Probe quality, durability and other gameplay properties are not modified.

### 4.11. Spell

**Status:** Supported

Localized fields:

- Name.

Dictionary example:

```yaml
- Type: Spell
  ID: example_spell_01
  EN: Minor Healing
  PL: Pomniejsze leczenie
```

Spell effects and gameplay properties are not modified by the Spell record handler.

Names and descriptions of associated magic effects can be localized separately.

## 5. Tested but Currently Unavailable Record Types

The following record types were investigated or tested during development.

Successful runtime name localization could not be achieved using the tested OpenMW 0.51.0 API.

| Record type | Intended localization | Status |
|---|---|---|
| Apparatus | Name | Tested – unavailable |
| Armor | Name | Tested – unavailable |
| Clothing | Name | Tested – unavailable |
| Container | Name | Tested – unavailable |
| Lockpick | Name | Tested – unavailable |
| Repair | Name | Tested – unavailable |
| Weapon | Name | Tested – unavailable |

These record types are not supported by version 0.1.0 ALPHA.

Their availability will be reviewed when new OpenMW versions introduce changes to the relevant Lua API functionality.

### 5.1. Record Accessibility and Modification

A record may be accessible through the OpenMW Lua API while its properties remain read-only or otherwise unavailable for runtime modification.

The existence of a documented name field does not, by itself, establish that the field can be localized using the current implementation.

Support requires a reliable mechanism for modifying the relevant record fields.

### 5.2. Future Compatibility Testing

When additional API functionality becomes available, each previously unavailable record type should be tested again.

Successful implementation should include verification of:

- Record accessibility.
- Record field modification.
- Exact ID matching.
- English fallback matching.
- Conflict handling.
- In-game display.
- Compatibility with existing translation mechanisms.

A record type will be classified as supported only after its localization functionality has been implemented and verified.

## 6. Other Unsupported Records and Game Content

The following categories remain outside the localization coverage of version 0.1.0 ALPHA.

### 6.1. Character and World Records

| Record or content category | Intended localization |
|---|---|
| Birthsign | Name and description |
| Cell | Cell name |
| Class | Name and description |
| Creature | Name |
| Faction | Name and rank names |
| NPC | Name |
| Race | Name and description |
| Region | Name |
| Skill | Name and description |

The listed fields represent intended localization targets rather than confirmed writable Lua API properties.

Some associated strings may already be localizable indirectly through supported GMST or other record types.

### 6.2. Dialogue and Journal Content

| Content category | Intended localization |
|---|---|
| Dialogue topics | Topic names |
| Dialogue responses | Response text |
| Greetings | Greeting text |
| Journal topics | Quest names |
| Journal entries | Quest and journal text |

Dialogue and journal localization may require additional mechanisms beyond standard record name replacement.

Future implementation must consider relationships between topics, responses, journal identifiers and other game systems.

### 6.3. Scripted and Embedded Text

Additional localization targets include:

- Script-generated messages.
- Message box text and button labels.
- Text embedded in game scripts.
- Text embedded in mod scripts.
- Other localizable content not represented by currently supported record fields.

These categories may require specialized localization mechanisms.

Their inclusion in this document does not imply that the current Lua API exposes the necessary functionality.

## 7. Indirect Localization

Not every record type requires a dedicated translation handler.

Some records reference other records that already contain the relevant localizable text.

### 7.1. Enchantment

**Status:** Indirect localization.

Enchantment records do not define a separate localizable display name in the Morrowind record format.

They contain identifiers, magic effects and gameplay-related properties.

The names of associated magic effects can be localized through their corresponding MagicEffect and GMST entries.

The name of an enchanted item belongs to the item record itself.

Consequently, translating an enchantment's associated magic effects does not automatically translate the name of the enchanted item.

A separate Enchantment name translation handler is not currently required.

### 7.2. Referenced Content

Other game systems may display text originating from separate records.

Examples include:

- Ingredient effect names originating from magic effects.
- Potion effect names originating from magic effects.
- Spell effect names originating from magic effects.
- Enchantment effect names originating from magic effects.
- Interface labels originating from GMST records.
- Door destination names originating from cell records.

Localization coverage must therefore be evaluated according to the original source of displayed text rather than only the object or interface in which the text appears.

## 8. Record Names and Length Limitations

OpenMW Localization Script applies translations through the Lua API rather than editing record names through the original Morrowind Construction Set.

For supported record types, this approach allows translated names to exceed the name length restrictions imposed by certain traditional editing tools.

### 8.1. Extended Record Names

Extended record names allow dictionary authors to:

- Avoid forced abbreviations.
- Preserve the complete meaning of original names.
- Use natural grammatical structures.
- Maintain consistent localization terminology.
- Create longer and more descriptive record names.

This is particularly useful for languages in which translated names may be significantly longer than their English equivalents.

The same functionality can also be used to expand abbreviated names without changing the original language.

### 8.2. OpenMW User Interface Behavior

Extended record names have been tested using OpenMW 0.51.0.

During testing, the OpenMW user interface demonstrated two approaches to displaying longer names:

- Dynamic expansion of interface elements to accommodate longer text.
- Automatic text truncation using an ellipsis (...) when available display space is limited.

These behaviors allow extended record names to integrate naturally with the game interface while maintaining a clean and consistent appearance.

Text truncation performed by the interface does not shorten the underlying localized record name.

### 8.3. Technical Considerations

OpenMW Localization Script does not automatically shorten translated names or enforce a universal name length limit.

However, this does not imply that record names have unlimited length or that every interface element can display arbitrarily long text in full.

The actual display behavior may depend on:

- The interface element displaying the localized name.
- Screen resolution.
- Interface scaling.
- Font configuration.
- Third-party interface modifications.

Dictionary authors should verify extended names in relevant in-game contexts, including inventory screens, tooltips, trading interfaces and other locations where localized names are displayed.

### 8.4. Record Type Availability

Extended name support applies only to record types and fields that can currently be localized by OpenMW Localization Script.

It does not enable localization of unsupported record types.

For example, extended names cannot currently be applied to Armor or Weapon records through OLS 0.1.0 ALPHA.

Support for additional record types depends on the capabilities of the official OpenMW Lua API.

## 9. Localization Scope

OpenMW Localization Script is designed to modify localizable text rather than gameplay mechanics.

For currently supported record types, the script targets only the fields listed in Section 3.

It does not intentionally modify:

- Record identifiers.
- Item weight or value.
- Weapon damage.
- Armor rating.
- Magic effect parameters.
- Spell costs.
- Enchantment properties.
- Object models.
- Texture paths.
- Script behavior.
- Other unrelated gameplay properties.

Original game and mod files remain unchanged.

GMST dictionaries must be prepared carefully because game settings may also contain technical values unrelated to localization.

## 10. Unsupported Dictionary Entries

Dictionary entries referring to unsupported record types cannot currently be applied by the translation system.

For example:

```yaml
- Type: Weapon
  ID: example_weapon_01
  EN: Iron Sword
  PL: ¯elazny miecz
```

This entry demonstrates a possible future dictionary structure.

It does not provide a working Weapon translation in version 0.1.0 ALPHA.

Unsupported entries are reported separately from malformed or invalid dictionary entries.

A structurally valid dictionary entry does not necessarily refer to a supported record type.

The presence of an unsupported entry does not enable support for that record type.

Dictionary authors should consult the support table before preparing production dictionaries.

## 11. Verification and Testing

Support for the currently implemented record types has been established through development testing and in-game verification using OpenMW 0.51.0.

Additional tests were performed for:

- Exact ID matching.
- English fallback matching.
- Plugin load order overrides.
- Inactive dictionary isolation.
- Language selection.
- Translation deduplication.
- Translation conflict detection.
- Book content matching.
- Magic effect description matching.
- Empty original and translated text.
- Missing original text.
- Invalid dictionary entries.
- YAML parsing errors.

The completed functional and regression tests confirm the behavior of the tested implementation.

They do not guarantee compatibility with every possible record, modification or combination of installed content.

## 12. Example Localization Coverage

The final Polish dictionary regression test produced the following results:

| Record type | Translated records |
|---|---:|
| Activator | 1 |
| Book | 1 |
| Door | 250 |
| GMST | 1,033 |
| Ingredient | 98 |
| Light | 16 |
| MagicEffect | 0 |
| Miscellaneous | 7 |
| Potion | 258 |
| Probe | 1 |
| Spell | 385 |
| **Total** | **2,050** |

Translation methods:

| Method | Translated records |
|---|---:|
| Exact ID | 1,896 |
| English fallback | 154 |
| **Total** | **2,050** |

No MagicEffect entries were included in the Polish dictionaries used for this particular regression test.

MagicEffect localization was verified separately using French test dictionaries, including successful localization of both names and descriptions.

These figures represent the contents of the tested dictionaries and active plugin configuration.

They do not represent the total number of records available in Morrowind or the maximum localization capacity of the script.

## 13. Language and Character Support

The localization system uses a language-independent dictionary architecture.

Supported record types are not restricted to a specific target language.

Polish and French localization have been verified during development.

Other languages can use the same dictionary structure, provided that their translated characters can be rendered correctly by the OpenMW installation.

Dictionary encoding must be UTF-8.

Support for a particular record type does not guarantee correct rendering of every writing system or character set.

## 14. Future Record Support

The long-term objective of OpenMW Localization Script is comprehensive localization coverage.

Future development will focus on:

- Retesting previously unavailable record types.
- Implementing additional writable record fields.
- Expanding character and world localization.
- Supporting dialogue and journal content.
- Investigating scripted text localization.
- Maintaining compatibility with new OpenMW releases.

New record types will be introduced when the necessary functionality becomes available and their implementation can be verified.

No specific future OpenMW version is currently guaranteed to provide the required functionality.

For more information, see the [Development Roadmap](../ROADMAP.md).

## 15. Example Disclaimer

Dictionary examples throughout this document are intended to demonstrate the supported format.

Record identifiers beginning with `example_` are illustrative and do not necessarily correspond to existing game records.

Illustrative book contents and magic effect descriptions must be replaced with actual original and translated text when preparing production dictionaries.

---

[Back to README](../README.md) | [Dictionary Format](DICTIONARY_FORMAT.md) | [Translation Logic](TRANSLATION_LOGIC.md) | [Troubleshooting](TROUBLESHOOTING.md)
