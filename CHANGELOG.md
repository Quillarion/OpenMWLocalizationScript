# Changelog

All notable changes to OpenMW Localization Script will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

Project version numbers are independent of OpenMW engine version numbers.

## [Unreleased]

Future changes will be documented in this section.

For planned functionality and long-term development objectives, see the [Development Roadmap](ROADMAP.md).

## [0.1.0 ALPHA] – Initial Release

**Release date:** 2026-12-06

**Tested OpenMW version:** 0.51.0

The initial release of OpenMW Localization Script establishes a modular, language-independent runtime localization system for OpenMW.

This release provides the foundation for future expansion towards comprehensive game localization without directly modifying original game or mod files.

### Added

#### Core Localization System

- Runtime localization using the official OpenMW Lua API.
- Modular Lua script architecture.
- Automatic translation application during content initialization.
- External YAML translation dictionaries.
- Plugin-specific dictionary association.
- Support for dictionaries associated with ESM, ESP and OMWADDON content files.
- Automatic dictionary discovery through the OpenMW virtual file system.
- Dedicated configuration file.
- Configurable target language.
- Support for multiple language-specific dictionaries within a shared dictionary directory.
- Independent maintenance and distribution of translation dictionaries.

#### Extended Record Name Support

- Runtime name replacement beyond traditional editor name length restrictions for supported record types.
- Support for longer, more descriptive localized names.
- Support for replacing abbreviated original names with complete words.
- No script-imposed universal name length limit.
- In-game verification of dynamic interface expansion.
- In-game verification of automatic ellipsis-based text truncation where display space is limited.

#### Supported Record Types

Initial localization support for 11 record types:

| Record type | Localized fields |
|---|---|
| Activator | Name |
| Book | Name and contents |
| Door | Name |
| GMST | String value |
| Ingredient | Name |
| Light | Name |
| MagicEffect | Name and description |
| Miscellaneous | Name |
| Potion | Name |
| Probe | Name |
| Spell | Name |

#### Exact ID Matching

- Primary translation matching based on record type and record ID.
- Dedicated active ID translation index.
- Exact ID translations restricted to dictionaries associated with active plugins.
- ID-based translation overrides following active plugin load order.
- Exact ID translation priority over English fallback.
- Exact ID matching independent of original English name and text equality.

#### Global English Fallback

- Secondary translation matching based on original English values.
- Cross-plugin translation reuse.
- Fallback support using dictionaries associated with both active and inactive plugins.
- Dedicated global English translation index.
- Strict record type isolation.
- Case-sensitive English name matching.
- Support for applying a single fallback translation to multiple matching records.
- Exclusion of records already translated through exact ID matching.
- Identification of fallback candidates before translation application.
- Resolution of unmatched active dictionary entries through successful fallback translations.

#### Book and Magic Effect Localization

- Localization of book names and complete book contents.
- Localization of magic effect names and descriptions.
- Support for multiline translated text.
- Support for existing HTML-like book formatting.
- Support for explicitly empty original and translated text.
- Mandatory translated text fields.
- Optional original English text fields for exact ID matching.
- Strict original name and original text matching for English fallback.
- Exclusion of entries without original English text from text-based fallback.
- CRLF-to-LF normalization when generating original text fallback keys.
- Preservation of significant whitespace and trailing line breaks in original text matching.

#### GMST Localization

- Localization of string game setting values.
- Exclusive use of exact ID matching.
- Exclusion from the global English fallback index.
- Exclusion from English fallback deduplication and conflict detection.
- Independent translation of game settings containing identical original English values.

#### Translation Deduplication

- Internal grouping of equivalent English fallback entries.
- Deduplication of identical translation variants.
- Preservation of source record identifiers and associated plugin information.
- Separate fallback groups for books and magic effects with different original texts.
- Deduplication based on both translated names and translated text for books and magic effects.
- Deduplication statistics.

#### Translation Conflict Detection

- Detection of multiple translation variants sharing the same fallback key.
- Detection of conflicting translated names.
- Detection of conflicting translated book contents and magic effect descriptions.
- Automatic disabling of conflicting fallback groups.
- Conflict detection across active and inactive dictionaries.
- Preservation of exact ID translations when fallback conflicts exist.
- Independent handling of ID overrides and English fallback conflicts.
- Distinction between conflicting groups and conflicts that actually block translations.
- Detailed reporting of conflicting variants and affected record identifiers.

#### Dictionary Validation and Error Handling

- Validation of required dictionary fields.
- Validation of field data types.
- Validation of required identifiers and names.
- Validation of mandatory translated text fields.
- Support for explicitly empty text fields.
- Rejection and reporting of invalid dictionary entries.
- Dictionary entry numbering in validation messages.
- YAML parsing error reporting.
- Continued processing of other dictionaries when a dictionary fails to load.
- Separate reporting of unsupported record types.
- Trimming of leading and trailing whitespace in standard dictionary name and value fields.
- Preservation of original and translated text field whitespace, except for original text fallback key normalization.

#### Logging and Diagnostics

- Script initialization reporting.
- Target language reporting.
- Dictionary loading diagnostics.
- Active and inactive dictionary statistics.
- Failed dictionary statistics.
- Valid and invalid entry statistics.
- Unique active ID entry statistics.
- ID override reporting.
- English fallback source and matched record reporting.
- Fallback index statistics.
- Deduplication statistics.
- Translation conflict diagnostics.
- Blocking conflict and blocked record statistics.
- Per-record-type translation statistics.
- Exact ID translation statistics.
- English fallback translation statistics.
- Exact ID miss reporting.
- Resolved and unresolved active entry reporting.
- Unsupported entry reporting.
- Internal statistics consistency validation.

#### Documentation

- Project overview and quick start instructions.
- Installation guide.
- Configuration guide.
- Dictionary format specification.
- Translation logic documentation.
- Supported record reference.
- Troubleshooting guide.
- Development roadmap.
- Project changelog.

### Testing and Verification

The initial release has undergone functional and regression testing using OpenMW 0.51.0.

Completed testing includes:

- 21 functional tests.
- 4 final regression tests.
- 5 final distribution and installation tests.
- Polish and French localization verification.
- Extended record name verification.
- Dynamic interface expansion verification.
- Ellipsis-based text truncation verification.
- Exact ID and English fallback matching.
- Active and inactive dictionary isolation.
- Plugin load order overrides.
- Target language selection.
- Translation deduplication.
- Translation conflict detection.
- Book name and content localization.
- Magic effect name and description localization.
- Strict original text matching.
- Empty book localization.
- Missing original text handling.
- CRLF and LF line-ending compatibility.
- Trailing line break matching.
- Invalid dictionary entry handling.
- YAML parsing error recovery.
- Internal statistics validation.

#### Final Polish Regression Test

| Metric | Result |
|---|---:|
| Loaded dictionaries | 2 |
| Valid dictionary entries | 1,897 |
| Invalid dictionary entries | 0 |
| Unique active ID entries | 1,897 |
| Overridden ID entries | 0 |
| GMST entries excluded from fallback | 1,033 |
| Unique fallback groups | 749 |
| Unique translation variants | 749 |
| Merged duplicates | 115 |
| Deduplication reduction | 13.31% |
| Available fallback groups | 749 |
| Conflicting fallback groups | 0 |
| Exact ID translations | 1,896 |
| English fallback translations | 154 |
| Used fallback groups | 27 |
| Exact ID misses | 1 |
| Active entries resolved by fallback | 1 |
| Unresolved active entries | 0 |
| Blocking conflicts | 0 |
| Blocked records | 0 |
| Unsupported entries | 0 |
| **Total translated records** | **2,050** |
| Statistics validation | Passed |

These results represent a specific tested dictionary and plugin configuration.

They do not represent complete game localization or guarantee identical results with other dictionaries and modifications.

MagicEffect localization was verified separately using French test dictionaries.

#### Final Distribution and Installation Tests

All five tests passed using the Nexus distribution package on OpenMW 0.51.0:

- Clean installation with the Polish example dictionary.
- Switching to French while retaining both language dictionaries.
- Launching without translation dictionaries.
- Installing the Polish test dictionaries (2,050 translated records, matching the regression results above).
- Uninstalling the script and loading an existing test save after confirming the missing content file warning. Original names were restored.

These results apply to the tested configuration and save, not all possible mod combinations.

### Known Limitations

- This release provides partial localization coverage and is classified as ALPHA.
- Localization support depends on functionality available through the official OpenMW Lua API.
- Armor, Weapon, Clothing, Container, Apparatus, Lockpick and Repair records are not currently supported.
- Character and world records remain outside the current localization coverage.
- Dialogue and journal localization are not currently supported.
- Scripted and embedded text localization is not currently supported.
- Only one target language can be selected at a time.
- Changing the target language or dictionary contents requires restarting OpenMW.
- English fallback uses strict matching rather than approximate or semantic matching.
- GMST records do not support English fallback.
- Conflicting fallback translations require manual review when fallback coverage is desired.
- Exact ID matching does not automatically detect outdated translations following plugin updates.
- Book formatting is not automatically repaired or validated.
- Font installation and character rendering configuration are outside the script's scope.
- Compatibility with all possible mod configurations and other runtime scripts has not been verified.
- OpenMW versions other than 0.51.0 have not been verified.

For a detailed overview of current limitations, see [Supported Records](docs/SUPPORTED_RECORDS.md).

### Compatibility

- **Tested engine:** OpenMW 0.51.0.
- **Supported content file extensions:** `.esm`, `.esp`, `.omwaddon`.
- **Dictionary format:** YAML.
- **Dictionary encoding:** UTF-8.
- **Verified target languages:** Polish and French.
- **Engine requirements:** Official OpenMW Lua API.
- **Custom engine builds:** Not required.
- **External localization applications:** Not required.

### Development Notes

OpenMW Localization Script originated as an experimental Lua project named PolishItemNames.

The original objective was to enable runtime localization of item names without relying on traditional content file editing tools.

During development, the project evolved into a modular, language-independent localization system supporting multiple record types, complete text fields, external dictionaries and advanced translation matching.

The project was renamed to OpenMW Localization Script to reflect its broader scope and long-term objectives.

Version 0.1.0 ALPHA represents the first release under the new project name.

Earlier experimental development iterations are not treated as separate public releases.

---

[Back to README](README.md) | [Development Roadmap](ROADMAP.md) | [Supported Records](docs/SUPPORTED_RECORDS.md)
