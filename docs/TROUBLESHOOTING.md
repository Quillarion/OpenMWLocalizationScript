# Troubleshooting Guide

[Back to README](../README.md)

**Script version:** 0.1.0 ALPHA  
**Tested OpenMW version:** 0.51.0

## 1. Overview

This guide describes common problems that may occur when installing, configuring or using OpenMW Localization Script.

Most localization problems can be diagnosed by examining the OpenMW log, verifying dictionary contents and checking the active content configuration.

Before reporting a problem, consult the relevant sections of this guide.

## 2. Quick Troubleshooting Reference

| Problem | Possible cause | Section |
|---|---|---|
| Script does not start | Incorrect installation or disabled script | 4 |
| No dictionaries are loaded | Incorrect language, filename or directory | 5 |
| Dictionary fails to load | YAML syntax or encoding error | 6 |
| Individual entries are skipped | Missing or invalid fields | 7 |
| Record is not translated | Incorrect ID or unavailable fallback | 8 |
| Inactive dictionary does not translate a record by ID | Intended behavior | 9 |
| English fallback does not work | Original name mismatch | 10 |
| Book or magic effect fallback does not work | Original text mismatch | 11 |
| Translation conflict is reported | Multiple different translations | 12 |
| Unexpected ID translation is applied | Plugin load order override | 13 |
| Book contents are missing or incorrectly displayed | Book formatting issue | 14 |
| Empty book is not translated | Incorrect empty text definition | 15 |
| Magic effect name remains untranslated | Related GMST translation may be missing | 16 |
| GMST fallback does not work | Intended behavior | 17 |
| Weapon or armor is not translated | Unsupported record type | 18 |
| Special characters are displayed incorrectly | Encoding or font issue | 19 |
| Dictionary changes do not appear | Game restart required | 20 |
| Translation statistics appear inconsistent | Different statistical units | 21 |
| Incorrect translation appears on another record | Global fallback or incorrect ID | 22 |

## 3. Using the OpenMW Log

OpenMW Localization Script reports its initialization process, dictionary loading results, translation activity and detected problems through the OpenMW log.

The log file is named:

```text
openmw.log
```

Its location depends on the operating system and OpenMW configuration.

Search the log for messages containing:

```text
[OpenMW Localization Script]
```

The script reports information including:

- Script initialization.
- Selected target language.
- Dictionary loading.
- Dictionary parsing errors.
- Invalid dictionary entries.
- ID-based translation overrides.
- English fallback translations.
- Translation conflicts.
- Unresolved active entries.
- Unsupported record types.
- Final translation statistics.

When investigating a problem, examine the complete localization script output rather than only the final summary.

## 4. Script Does Not Start

### Symptoms

- No localization script messages appear in the OpenMW log.
- No translations are applied.
- The script does not appear in the OpenMW Launcher.

### Possible Causes

- The script data directory has not been registered.
- `OpenMWLocalizationScript.omwscripts` is not enabled.
- The directory structure is incorrect.
- Required Lua files are missing.
- The installed OpenMW version does not provide the required API functionality.
- A Lua syntax error prevents initialization.

### Solution

Verify that the installation contains the following structure:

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

The `.omwscripts` file must contain the correct script loading directive:

```text
LOAD: scripts/OpenMWLocalizationScript/main.lua
```

Make sure that the registered data directory directly contains the `.omwscripts` file and the `scripts` directory.

Verify that the following content file is enabled:

```text
OpenMWLocalizationScript.omwscripts
```

Check the OpenMW log for Lua loading errors.

If necessary, reinstall the original script files while preserving your dictionaries and configuration.

See [Installation Guide](INSTALLATION.md).

## 5. No Dictionaries Are Loaded

### Symptoms

- The script initializes successfully.
- No translation dictionaries are loaded.
- No translations are applied.

### Possible Causes

- Incorrect target language configuration.
- Incorrect dictionary filename.
- Incorrect file extension.
- Incorrect dictionary directory.
- Dictionary files are not accessible through the registered OpenMW data directories.

### Solution

Check the configured target language in `config.lua`:

```lua
return {
    targetLanguage = 'PL',
}
```

Verify that the dictionary filenames use the corresponding language suffix:

```text
Morrowind_PL.yaml
Tribunal_PL.yaml
Bloodmoon_PL.yaml
```

The following filenames do not follow the required naming convention:

```text
Morrowind.yaml
Morrowind_PL.txt
Morrowind_PL.yml
Morrowind_Polish.yaml
Morrowind_PL.yaml.txt
```

Make sure that your operating system is not hiding an additional file extension.

Dictionaries must be located in:

```text
scripts/OpenMWLocalizationScript/dictionaries/
```

Do not place dictionaries in separate language-specific subdirectories.

The associated plugin does not need to be active for its dictionary to be loaded.

If a correctly named dictionary is not being discovered, plugin inactivity alone is not the cause.

See [Configuration Guide](CONFIGURATION.md) and [Dictionary Format](DICTIONARY_FORMAT.md).

## 6. Dictionary Fails to Load

### Symptoms

A dictionary is discovered but cannot be loaded.

The log may contain a message similar to:

```text
YAML error: scripts/openmwlocalizationscript/dictionaries/testinvalid_fr.yaml (yaml-cpp: error at line 4, column 31: illegal EOF in scalar)
```

### Possible Causes

- Unclosed quotation marks.
- Incorrect indentation.
- Invalid YAML syntax.
- Incorrect multiline text formatting.
- Incorrect file encoding.

### 6.1. Unclosed Quotation Marks

Incorrect:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: "Cyrodiilska Brandy
```

Correct:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: "Cyrodiilska Brandy"
```

### 6.2. Incorrect Use of Colons

Incorrect:

```yaml
EN: Dread Curse: Endurance
```

Correct:

```yaml
EN: "Dread Curse: Endurance"
```

A colon followed by a space has a special meaning in YAML and may cause a parsing error when used in an unquoted string.

### 6.3. Incorrect Indentation

Incorrect:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
    EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

Correct:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

Use consistent indentation and do not use tabs for YAML indentation.

### 6.4. Incorrect File Encoding

All dictionaries must be encoded in UTF-8.

Files saved using ANSI, Windows-1250 or Windows-1252 may fail to load or contain incorrectly interpreted characters.

Incorrect encoding may also prevent English fallback matching even when the displayed text appears identical.

Open the dictionary in a suitable text editor and convert its encoding to UTF-8.

Make sure that the original encoding is interpreted correctly before converting the file.

Simply reopening a legacy-encoded file as UTF-8 may corrupt its contents.

### 6.5. Dictionary Loading Behavior

When a dictionary cannot be parsed, the script skips that dictionary and continues processing other dictionaries.

The failed dictionary is included in the failed dictionary statistics.

Translations from successfully loaded dictionaries remain available.

## 7. Individual Dictionary Entries Are Rejected

### Symptoms

The dictionary loads successfully, but individual entries are reported as invalid.

Example:

```text
Invalid entry #10: nil / invalid_test_01 (...); reason: Missing required field: Type
```

Another example:

```text
Invalid entry #14: Potion / invalid_test_05 (...); reason: Invalid field type: FR (expected string)
```

### Possible Causes

- Missing required field.
- Incorrect field name.
- Incorrect capitalization.
- Incorrect field data type.
- Empty required value.
- Missing translated text field.

### 7.1. Missing Required Fields

Every dictionary entry requires:

- `Type`
- `ID`
- `EN`
- Target language field.

Books and magic effects additionally require the translated text field.

Incorrect:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
```

Correct:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

### 7.2. Incorrect Field Capitalization

Incorrect:

```yaml
- type: Potion
  id: potion_cyro_brandy_01
  en: Cyrodiilic Brandy
  pl: Cyrodiilska Brandy
```

Correct:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

Dictionary field names are case-sensitive.

### 7.3. Incorrect Field Data Type

Incorrect:

```yaml
PL: 12345
```

Correct, when a numeric string is intentionally required:

```yaml
PL: "12345"
```

YAML may interpret unquoted numeric, boolean-like or null-like values as non-string data types.

Use quotation marks when necessary.

### 7.4. Missing Translated Text

Incorrect:

```yaml
- Type: Book
  ID: sc_paper plain
  EN: paper
  PL: Papier
```

Correct:

```yaml
- Type: Book
  ID: sc_paper plain
  EN: paper
  PL: Papier
  PLText: ""
```

The translated text field is mandatory for books and magic effects, even when the translated content is empty.

### 7.5. Understanding Entry Numbers

A message such as:

```text
Invalid entry #14
```

refers to the fourteenth entry in the dictionary sequence.

It does not refer to line 14 of the YAML file.

YAML parser errors, in contrast, may report physical line and column numbers.

Invalid entries are skipped without discarding other valid entries from the same dictionary.

## 8. A Record Is Not Translated

### Symptoms

- A dictionary contains a translation for a record.
- The record still displays its original name or text.
- An unresolved entry may appear in the log.

### Possible Causes

- Incorrect record ID.
- Incorrect record type.
- Incorrect dictionary association.
- Inactive associated plugin.
- English fallback mismatch.
- English fallback conflict.
- Unsupported record type.

### Solution

Verify the following:

1. The dictionary has been loaded successfully.
2. The dictionary entry has passed validation.
3. The record type is supported.
4. The record ID corresponds to the intended record.
5. The dictionary is associated with an active plugin if exact ID matching is expected.
6. The original English name is correct if fallback matching is required.
7. The original text is correct for Book and MagicEffect fallback.
8. No fallback conflict prevents the translation.

Do not translate or manually alter record identifiers.

For example, the following identifiers are not interchangeable:

```text
sc_paper plain
sc_paper_plain
```

Use the original identifier extracted from the source content.

An unresolved entry does not necessarily indicate a script error. It may refer to a record that does not exist in the current game configuration.

## 9. Inactive Dictionary Does Not Translate a Record by ID

### Symptoms

A dictionary contains the correct record ID, but its translation is not applied through exact ID matching.

The dictionary is reported as inactive.

### Explanation

This is intended behavior.

Only dictionaries associated with active plugins contribute to the active ID index.

Inactive dictionaries may contribute to global English fallback, provided that their entries satisfy the fallback requirements.

### Example

An inactive dictionary contains:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

The entry cannot translate `potion_cyro_brandy_01` through exact ID matching while its associated plugin is inactive.

It may still translate a matching Potion record through English fallback.

### Solution

If an exact ID translation is required, verify that the dictionary filename corresponds to the intended active plugin.

Do not activate an unrelated plugin solely to force its dictionary into the active ID index.

See [Translation Logic](TRANSLATION_LOGIC.md).

## 10. English Fallback Does Not Work

### Symptoms

- Exact ID translations work.
- Other records with apparently identical names remain untranslated.
- The expected English fallback message does not appear.

### Possible Causes

- Different capitalization.
- Different punctuation.
- Different internal spacing.
- Different record type.
- Incorrect original English name.
- Conflicting translations.
- The record has already received an exact ID translation.

### 10.1. Capitalization Differences

The following values are different:

```text
Water Breathing
Water breathing
water breathing
```

English fallback matching is case-sensitive.

### 10.2. Internal Whitespace Differences

The following values are different:

```text
Healing Potion
Healing  Potion
```

The second value contains two spaces.

Internal whitespace is significant.

### 10.3. Different Record Types

A dictionary entry with:

```yaml
Type: Spell
EN: Light
```

cannot provide fallback translations for records of type `Light`.

English fallback is restricted to the same record type.

### 10.4. Exact ID Priority

A record that has already received an exact ID translation will not receive another translation through English fallback.

This is intended behavior.

### 10.5. Successful Fallback Example

A successful English fallback translation may produce a message such as:

```text
EN fallback: Potion / "Cyrodiilic Brandy"; dictionary IDs: potion_test_inactive_01; matched IDs: potion_cyro_brandy_01
```

`dictionary IDs` identifies the source dictionary entries.

`matched IDs` identifies the game records that received the fallback translation.

These identifiers do not need to be identical.

## 11. Book or Magic Effect Fallback Does Not Work

### Symptoms

- The original English name appears correct.
- The record remains untranslated.
- An unresolved entry reports missing or non-matching original text.

Example:

```text
Unresolved: Book / test_book_fr; EN: "A Dance in Fire, Chapter 1"; reason: no matching record with identical EN and ENText
```

### Explanation

English fallback for books and magic effects requires matching original names and original text.

Matching the name alone is insufficient.

### 11.1. Missing ENText

Example:

```text
Unresolved: MagicEffect / test_waterbreathing_fr; EN: "Water Breathing"; reason: missing ENText; fallback disabled
```

The entry may be valid for exact ID matching, but it cannot participate in English fallback.

### Solution

Add the complete original English text to the entry.

For example:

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

The description above is illustrative. Use the actual complete original description when preparing a real dictionary.

### 11.2. Original Text Contains Differences

Even a single changed character can prevent fallback matching.

For example:

```text
A Dance In Fire
A Dance In Fore
```

Check the complete original text for:

- Spelling differences.
- Capitalization differences.
- Straight and typographic quotation marks.
- Apostrophes.
- Additional or missing spaces.
- Tabs.
- Empty lines.
- HTML tags.
- Formatting attributes.
- Trailing line breaks.

Whenever possible, extract original text directly from the source record.

### 11.3. Incorrect YAML Block Scalar

A common cause of failed book fallback matching is the removal of a required trailing line break.

Consider:

```yaml
ENText: |-
  First line.
  Final line.
```

The resulting string does not contain a trailing line break.

If the original record ends with a line break, use:

```yaml
ENText: |
  First line.
  Final line.
```

When the final content line is terminated by a line break in the YAML file, this preserves one trailing line break.

The available literal block scalar variants are:

| Syntax | Behavior |
|---|---|
| `|-` | Removes trailing line breaks. |
| `|` | Preserves one final line break when present. |
| `|+` | Preserves all trailing line breaks. |

Choose the variant that reproduces the original text.

Do not change every `ENText` field to the same block scalar without checking the original contents.

### 11.4. CRLF and LF Line Endings

Windows-style CRLF line endings are normalized to LF when generating original text fallback keys.

Equivalent text using these two line-ending conventions can therefore match.

However, a missing trailing line break remains significant.

The script does not automatically remove trailing line breaks or normalize other whitespace.

### 11.5. Incorrect Character Encoding

Text copied from a legacy-encoded source may contain incorrectly converted characters.

This is particularly relevant to original book contents containing typographic quotation marks.

Make sure that:

- The source text is decoded correctly.
- The dictionary is saved in UTF-8.
- The resulting original text matches the record contents.

### 11.6. Exact ID Matching as an Alternative

If the correct record ID is known and the associated dictionary is active, exact ID matching does not require `ENText` to match.

However, dictionary authors are encouraged to maintain accurate original text whenever possible.

Do not weaken the original text matching requirements merely to increase fallback coverage.

## 12. English Fallback Conflict Is Reported

### Symptoms

The log contains a message such as:

```text
EN conflict: Potion / "Cyrodiilic Brandy"; fallback disabled
```

The report may also list translation variants, source identifiers and blocked record IDs.

### Explanation

Multiple dictionary entries contain identical original matching values but different translations.

For example:

```yaml
- Type: Potion
  ID: example_potion_01
  EN: Healing Potion
  PL: Mikstura leczenia

- Type: Potion
  ID: example_potion_02
  EN: Healing Potion
  PL: Eliksir uzdrawiaj¹cy
```

The script cannot reliably determine which translation should be applied to other records named `Healing Potion`.

English fallback is therefore disabled for this group.

### 12.1. Resolving a Name Conflict

If both entries are intended to use the same terminology, make their translations identical.

```yaml
- Type: Potion
  ID: example_potion_01
  EN: Healing Potion
  PL: Mikstura leczenia

- Type: Potion
  ID: example_potion_02
  EN: Healing Potion
  PL: Mikstura leczenia
```

The equivalent translations can then be deduplicated.

If the different translations are intentional, retain them and rely on exact ID matching for the relevant records.

A conflict does not necessarily indicate incorrect dictionary contents.

### 12.2. Conflicts Caused by Translated Text

Books and magic effects can create conflicts even when their translated names are identical.

Example:

```text
EN conflict: Book / "paper"; fallback disabled
  Variant 1: "Papier"; sources: test_empty_book_fr (morrowind.esm)
  Variant 2: "Papier"; sources: test_empty_book_fr_2 (morrowind.esm)
  Conflict reason: different translated text
  Blocked IDs: sc_paper plain, sc_paper_plain_01_canodia
```

Compare the translated text fields, not only the translated names.

Differences in translated contents, formatting or whitespace may create distinct translation variants.

### 12.3. Conflicts from Inactive Dictionaries

Inactive dictionaries also contribute to the global English fallback index.

A conflict may therefore originate from a dictionary associated with an inactive plugin.

Disabling the associated plugin does not remove its dictionary from global fallback.

If an unwanted dictionary is causing conflicts, correct its entries or move the dictionary outside the localization dictionary directory.

Restart OpenMW after making changes.

### 12.4. Exact ID Translations Remain Available

English fallback conflicts do not disable exact ID translations.

Records with valid exact ID translations can still be localized normally.

### 12.5. Conflicting Groups Without Blocked Records

A conflict may be detected in the global index without preventing any actual translation.

For example:

```text
Conflicting groups: 1
Blocking conflicts: 0
Blocked records: 0
```

This means that a conflicting fallback group exists, but no record currently requires fallback translation from that group.

No immediate correction is required unless the conflict is unintended.

## 13. Unexpected Translation Due to Plugin Load Order

### Symptoms

A record receives a different translation from the one defined in the expected dictionary.

The log contains an override message.

Example:

```text
Override: Potion / potion_cyro_brandy_01 (morrowind.esm -> bloodmoon.esm)
```

### Explanation

Multiple active dictionaries contain the same record type and ID.

The translation associated with the later-loaded active plugin takes priority.

### Solution

Review:

- The active plugin load order.
- Dictionaries containing the affected record ID.
- Whether the override is intentional.
- Whether the later dictionary contains an outdated translation.

Correct the relevant dictionary if necessary.

Do not change the game plugin load order solely to resolve a translation issue without considering its effect on mod compatibility.

ID overrides and English fallback conflicts are independent.

An override may determine the effective ID translation while a global fallback conflict remains unresolved.

## 14. Book Contents Are Missing or Displayed Incorrectly

### Symptoms

- The book title is translated, but its contents are missing.
- The final line of the book is not displayed.
- Text alignment or font formatting is incorrect.
- Paragraphs or line breaks are missing.
- HTML-like tags appear incorrectly.

### Possible Causes

- Incorrect translated book formatting.
- Missing `<BR>` tags.
- Incorrect formatting attributes.
- Incorrect multiline YAML syntax.
- Empty translated text.
- Missing or incorrect resource references.

### 14.1. Missing Final Line Break Tag

During development testing, a final visible text line without `<BR>` was not displayed correctly.

Problematic example:

```yaml
PLText: |-
  <DIV ALIGN="CENTER">
  Przyk³adowa treœæ ksi¹¿ki.
```

Corrected example:

```yaml
PLText: |-
  <DIV ALIGN="CENTER">
  Przyk³adowa treœæ ksi¹¿ki.<BR>
```

Ensure that visible text lines are properly terminated where required by the book renderer.

### 14.2. HTML-Like Formatting

Morrowind book formatting does not necessarily follow standard modern HTML requirements.

For example, closing `</DIV>` tags are not required for the book formatting structure verified during development.

Do not automatically convert original book contents into standard HTML.

Preserve the original formatting structure unless an intentional change is required.

### 14.3. YAML Line Breaks and Book Formatting Tags

A YAML line break and a `<BR>` tag are different elements.

A YAML line break is a character in the resulting text string.

A `<BR>` tag is interpreted by the book renderer.

Adding a YAML line break does not automatically replace a missing `<BR>` tag.

Similarly, adding `<BR>` does not reproduce a missing trailing newline required for exact original text fallback matching.

### 14.4. Empty Translated Contents

The following field intentionally defines empty book contents:

```yaml
PLText: ""
```

If the book is expected to contain text, verify that the translated text field is not empty.

The script does not automatically restore original contents when an explicitly empty translated text is supplied.

### 14.5. Formatting Responsibility

OpenMW Localization Script applies the translated text provided by the dictionary.

It does not automatically:

- Repair malformed book formatting.
- Insert missing formatting tags.
- Convert HTML structures.
- Restore missing paragraphs.
- Validate embedded resources.

Dictionary authors must verify translated book contents directly in the game.

## 15. Empty Books Are Not Translated Correctly

### Symptoms

- An empty sheet of paper remains untranslated.
- An empty book unexpectedly receives text.
- An entry intended for an empty book does not participate in fallback.

### Explanation

Missing text and explicitly empty text have different meanings.

Correct example:

```yaml
- Type: Book
  ID: sc_paper plain
  EN: paper
  PL: Papier
  ENText: ""
  PLText: ""
```

The original text is explicitly empty, and the translated text is also explicitly empty.

### Incorrect or Incomplete Examples

Missing original text:

```yaml
- Type: Book
  ID: sc_paper plain
  EN: paper
  PL: Papier
  PLText: ""
```

This entry is valid for exact ID matching but cannot participate in English fallback.

Missing translated text:

```yaml
- Type: Book
  ID: sc_paper plain
  EN: paper
  PL: Papier
  ENText: ""
```

This entry is invalid because the mandatory translated text field is missing.

An unspecified YAML value is also not a reliable representation of an empty string:

```yaml
ENText:
PLText:
```

Use explicit empty strings instead:

```yaml
ENText: ""
PLText: ""
```

### Fallback Restrictions

An empty `ENText` can match only an empty original record text.

It cannot match a non-empty book simply because the book name is identical.

## 16. Magic Effect Name Remains Untranslated

### Symptoms

- The magic effect description is translated.
- The effect name remains untranslated in some interface contexts.
- Different names appear for the same effect in different parts of the game.

### Possible Cause

Some displayed magic effect names may originate from related GMST string values.

### Solution

Check whether the relevant MagicEffect and GMST entries are both present.

Example:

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

Maintain consistent terminology between related entries.

The description in this example is illustrative.

Depending on the interface context, translating both sources may be necessary.

See [Supported Records](SUPPORTED_RECORDS.md).

## 17. GMST English Fallback Does Not Work

### Symptoms

A GMST entry contains the correct original English value, but no fallback translation is applied.

### Explanation

This is intended behavior.

GMST records are translated exclusively through exact ID matching.

They do not participate in:

- Global English fallback.
- Fallback deduplication.
- Fallback conflict detection.

Different GMST records may contain identical string values while serving unrelated purposes.

Automatic fallback matching could modify unrelated interface strings or technical settings.

### Solution

Identify the correct GMST record ID and create a corresponding entry in a dictionary associated with an active plugin.

Example:

```yaml
- Type: GMST
  ID: sValue
  EN: Value
  PL: Wartoœæ
```

Do not attempt to localize multiple unrelated GMST records using a single shared English value.

## 18. Unsupported Record Type

### Symptoms

A dictionary entry is structurally valid but its translation is not applied.

The script reports unsupported entries.

### Explanation

OpenMW Localization Script 0.1.0 ALPHA does not support every game record type.

Currently unsupported types include:

- Apparatus.
- Armor.
- Clothing.
- Container.
- Lockpick.
- Repair.
- Weapon.

Other character, world, dialogue and journal content also remains outside the current localization coverage.

For example:

```yaml
- Type: Weapon
  ID: example_weapon_01
  EN: Iron Sword
  PL: ¯elazny miecz
```

This entry cannot provide a working Weapon translation in the current release.

### Solution

Consult the [Supported Records](SUPPORTED_RECORDS.md) documentation.

Adding a new `Type` value to a dictionary does not automatically enable support for that record type.

Support requires the relevant Lua API functionality and an implemented record handler.

## 19. Special Characters Are Displayed Incorrectly

### Symptoms

- Accented characters are missing.
- Characters appear as incorrect symbols.
- Translated text contains replacement characters.
- Certain writing systems are not displayed correctly.

### Possible Causes

- Incorrect dictionary encoding.
- Incorrect source text conversion.
- Missing font glyphs.
- Incompatible font configuration.
- Book-specific font selection.

### Solution

First, verify that the dictionary is correctly encoded in UTF-8.

If the dictionary text is correct but the characters are still displayed incorrectly in the game, investigate the OpenMW font configuration.

Book contents may also specify their own font through formatting attributes.

Example:

```html
<FONT FACE="Magic Cards">
```

The selected font must support the characters used in the translated text.

OpenMW Localization Script does not automatically install fonts, replace font resources or change engine-level language settings.

Polish and French localization have been verified during development. Other writing systems may require additional font configuration.

## 20. Dictionary or Configuration Changes Do Not Appear

### Symptoms

- A dictionary has been edited, but the previous translation remains visible.
- The target language has been changed, but the game still displays the previous language.

### Explanation

Translations are applied during OpenMW content initialization.

The current version does not dynamically reload dictionaries or configuration settings while the game is running.

### Solution

1. Close OpenMW completely.
2. Save the updated dictionary or configuration file.
3. Verify that the edited file belongs to the active script installation.
4. Launch OpenMW again.
5. Check the localization script output in the log.

If the problem persists, check whether another registered data directory contains a file with the same virtual path.

Make sure that you are editing the file actually used by OpenMW.

## 21. Understanding Translation Statistics

Translation statistics describe different stages of dictionary processing and translation application.

They should not be interpreted as interchangeable values.

### 21.1. More Translated Records Than Dictionary Entries

Example from development testing:

```text
Valid entries: 1897
Total changed records: 2050
```

This is normal.

One dictionary entry or fallback group may provide translations for multiple game records.

### 21.2. Exact ID Misses With No Unresolved Entries

Example:

```text
Exact ID misses: 1
Resolved by fallback: 1
Unresolved active entries: 0
```

This means that one active dictionary entry could not be matched by ID but was successfully resolved through English fallback.

The missing ID should still be investigated and corrected if necessary.

### 21.3. More Fallback Translations Than Used Groups

Example:

```text
EN fallback translations: 154
Used fallback groups: 27
```

This is normal.

A single fallback group can translate multiple matching records.

### 21.4. Entries Excluded From English Fallback

Example:

```text
Entries excluded from EN fallback: 1033
  GMST: 1033
  Missing ENText: 0
```

These exclusions are intentional.

They do not mean that the entries are invalid or cannot be translated through exact ID matching.

### 21.5. Merged Duplicates

Merged duplicates represent equivalent fallback translations combined internally during dictionary loading.

They do not represent deleted dictionary entries or lost exact ID translations.

### 21.6. Invalid Entries and Failed Dictionaries

Invalid entries are individual dictionary entries that failed validation.

Failed dictionaries are entire dictionary files that could not be loaded.

Entries inside an unreadable dictionary cannot be individually validated.

Consequently, failed dictionary counts and invalid entry counts describe different problems.

### 21.7. Total Changed Records

This statistic counts records receiving translation assignments.

It does not necessarily mean that every assigned value differs from the original value.

For example, a dictionary may intentionally preserve an original English name.

### 21.8. Statistics Validation

A successful consistency check is reported as:

```text
Statistics validation: OK
```

This confirms that the implemented internal statistical checks passed.

It does not guarantee:

- Complete localization coverage.
- Correct translations.
- Correct dictionary identifiers.
- Correct book formatting.
- Absence of unresolved entries.
- Absence of translation conflicts.

Review the full statistics and verify the affected content directly in the game.

If statistics validation reports a failure, preserve the complete log and report the issue.

See [Translation Logic](TRANSLATION_LOGIC.md) for detailed statistic definitions.

## 22. Incorrect Translation Appears on Another Record

### Symptoms

A record receives a translation intended for a different object or another plugin.

### Possible Causes

- Incorrect record ID in an active dictionary.
- Global English fallback matching an unrelated record with the same name.
- A dictionary containing an inaccurate original English value.
- A plugin update that changed the original content while retaining the same ID.

### 22.1. Identify the Matching Method

Search the log for English fallback messages containing the affected record ID.

If the record appears in a fallback report, identify the contributing dictionary entries.

If the record received an exact ID translation, review active dictionaries containing its record type and ID.

Also check for ID override messages.

### 22.2. Incorrect Exact ID Translation

Correct the dictionary entry so that its ID corresponds to the intended record.

If a plugin update changed the original content, update the translation accordingly.

Exact ID matching does not automatically reject a translation when the original English name or text has changed.

### 22.3. Incorrect English Fallback Translation

Identical original names do not always guarantee identical meanings.

For standard record types, English fallback uses the record type and original English name.

If different records share these values but require different translations, create appropriate exact ID translations for those records.

Different valid translation variants will disable fallback for the corresponding conflicting group.

Do not deliberately falsify original English values or create artificial conflicts merely to suppress fallback.

The current release does not provide a dedicated per-entry fallback exclusion setting.

If the issue cannot be resolved through accurate dictionary entries, report it as a localization limitation.

## 23. Compatibility With Other Mods

OpenMW Localization Script is designed to work with game content and modifications without directly editing their original content files.

However, compatibility with every possible mod combination has not been verified.

Potential compatibility issues include:

- Other scripts modifying the same record fields.
- Updated plugins retaining old record IDs.
- Mods introducing records with identical names but different meanings.
- Multiple dictionaries providing conflicting translations.
- Duplicate dictionary or script files in registered data directories.
- Changes to the OpenMW Lua API.

If a compatibility issue is suspected, test using a separate OpenMW configuration with a reduced set of content files and dictionaries.

Preserve your normal game configuration and save files.

Do not remove required plugins from an existing playthrough solely for troubleshooting purposes.

## 24. Reporting a Problem

If the issue cannot be resolved using this guide, prepare a detailed problem report.

Include:

- OpenMW Localization Script version.
- OpenMW version.
- Operating system.
- Configured target language.
- Affected record type.
- Affected record ID, if known.
- Associated plugin filename and version.
- Relevant dictionary filename.
- Relevant dictionary entries.
- Expected behavior.
- Actual behavior.
- Steps required to reproduce the problem.
- Complete localization script output from `openmw.log`.

Screenshots may also be useful when reporting display or formatting problems.

### Problem Report Template

```text
Script version:
OpenMW version:
Operating system:
Target language:

Affected plugin:
Plugin version:
Record type:
Record ID:
Dictionary filename:

Expected behavior:

Actual behavior:

Steps to reproduce:

Relevant dictionary entries:

Localization script log:

Additional information:
```

When sharing logs, remove personal information and sensitive local file paths if necessary.

Do not remove diagnostic information required to identify the problem.

A reproducible example using a small dictionary is particularly useful.

## 25. Final Troubleshooting Checklist

Before reporting an issue, verify that:

- The script is installed correctly.
- The `.omwscripts` content file is enabled.
- The OpenMW version is compatible.
- The target language is configured correctly.
- Dictionary filenames follow the required convention.
- Dictionaries are saved in UTF-8.
- YAML syntax is valid.
- Required fields are present.
- Record types are supported.
- Record IDs are correct.
- Original English names are accurate.
- Original text matches when fallback is required.
- Translated text fields are present for books and magic effects.
- Empty text values are explicitly defined.
- Translation conflicts and overrides have been reviewed.
- OpenMW has been restarted after changes.
- The affected content has been verified directly in the game.

Most dictionary-related problems can be identified through careful examination of the localization script log.

---

[Back to README](../README.md) | [Installation Guide](INSTALLATION.md) | [Dictionary Format](DICTIONARY_FORMAT.md) | [Translation Logic](TRANSLATION_LOGIC.md) | [Supported Records](SUPPORTED_RECORDS.md)
