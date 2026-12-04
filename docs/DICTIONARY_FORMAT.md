# Dictionary Format

[Back to README](../README.md)

## 1. Overview

OpenMW Localization Script uses external YAML dictionaries to store translations.

Each dictionary is associated with a specific content file and contains translations for a single target language.

Dictionaries are independent of the core localization script and can be created, edited, maintained and distributed separately.

This document describes the dictionary format supported by version 0.1.0 ALPHA.

## 2. File Location and Naming Convention

All translation dictionaries must be placed in the following directory:

```text
scripts/OpenMWLocalizationScript/dictionaries/
```

Dictionary filenames must follow this convention:

```text
PluginName_LANGUAGE.yaml
```

Where:

- `PluginName` is the original content filename without its extension.
- `LANGUAGE` is the two-letter target language code.
- `.yaml` is the required file extension.

Examples:

| Original content file | Target language | Dictionary filename |
|---|---|---|
| Morrowind.esm | Polish | Morrowind_PL.yaml |
| Tribunal.esm | Polish | Tribunal_PL.yaml |
| Bloodmoon.esm | French | Bloodmoon_FR.yaml |
| ExampleMod.esp | German | ExampleMod_DE.yaml |
| ExampleMod.omwaddon | Spanish | ExampleMod_ES.yaml |

Dictionaries for different languages must be stored in separate files, but they can coexist in the same directory.

```text
dictionaries/
+¦¦ Morrowind_PL.yaml
+¦¦ Morrowind_FR.yaml
+¦¦ Morrowind_DE.yaml
+¦¦ Tribunal_PL.yaml
+¦¦ Bloodmoon_PL.yaml
L¦¦ ExampleMod_FR.yaml
```

Language-specific subdirectories are not required and should not be used.

Content files with the same base filename but different extensions should be avoided, as dictionary association is based on the filename without its extension.

## 3. File Encoding

All dictionaries must be saved using UTF-8 encoding.

Legacy encodings such as ANSI, Windows-1250 and Windows-1252 are not supported as dictionary encodings.

Incorrect encoding may cause:

- Dictionary loading errors.
- Invalid or corrupted characters.
- Failed English fallback matching.
- Incorrect text displayed in the game.

Changing the file extension does not change its encoding. Make sure that your text editor actually saves the file as UTF-8.

## 4. Basic YAML Structure

A dictionary consists of a YAML sequence of translation entries.

Each entry begins with a hyphen followed by the record type.

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy

- Type: Ingredient
  ID: ingred_bread_01
  EN: Bread
  PL: Chleb

- Type: GMST
  ID: sValue
  EN: Value
  PL: Wartoœæ
```

Multiple record types can be included in the same dictionary.

The order of fields within an entry is not significant. However, the following order is recommended for readability:

1. `Type`
2. `ID`
3. `EN`
4. Target language field
5. `ENText`, when applicable
6. Target language text field, when applicable

Use consistent indentation. Two spaces are recommended for entry fields.

Do not use tabs for YAML indentation.

Blank lines between entries are optional but recommended.

## 5. Dictionary Fields

### 5.1. Standard Fields

| Field | Data type | Required | Description |
|---|---|---|---|
| `Type` | String | Yes | Supported record type. |
| `ID` | String | Yes | Original record identifier. |
| `EN` | String | Yes | Original English name or value. |
| `<LANG>` | String | Yes | Translated name or value. |

`<LANG>` represents the configured target language code.

For example, a Polish dictionary uses `PL`, while a French dictionary uses `FR`.

### 5.2. Additional Text Fields

Books and magic effects support additional text fields.

| Field | Data type | Required | Description |
|---|---|---|---|
| `ENText` | String | No* | Complete original English text. |
| `<LANG>Text` | String | Yes | Complete translated text. |

*`ENText` is optional for exact ID matching but mandatory for English fallback matching.

The translated text field must be present even when the translated content is empty.

### 5.3. Field Names

Field names are case-sensitive.

Correct:

```yaml
Type: Potion
ID: potion_cyro_brandy_01
EN: Cyrodiilic Brandy
PL: Cyrodiilska Brandy
```

Incorrect:

```yaml
type: Potion
id: potion_cyro_brandy_01
en: Cyrodiilic Brandy
pl: Cyrodiilska Brandy
```

Use the exact field names described in this document.

## 6. Record Types

The following `Type` values are supported in version 0.1.0 ALPHA:

| Type | EN represents | Target language field represents | Additional text |
|---|---|---|---|
| Activator | Name | Translated name | No |
| Book | Name | Translated name | Book contents |
| Door | Name | Translated name | No |
| GMST | String value | Translated string value | No |
| Ingredient | Name | Translated name | No |
| Light | Name | Translated name | No |
| MagicEffect | Name | Translated name | Effect description |
| Miscellaneous | Name | Translated name | No |
| Potion | Name | Translated name | No |
| Probe | Name | Translated name | No |
| Spell | Name | Translated name | No |

Record type names must use the exact spelling and capitalization shown above.

For example, use `Miscellaneous`, not `Misc`, and `MagicEffect`, not `Magic Effect`.

For more information about supported and unsupported record types, see [Supported Records](SUPPORTED_RECORDS.md).

## 7. Record Identifiers

The `ID` field identifies the original game record.

```yaml
ID: potion_cyro_brandy_01
```

Record identifiers may contain spaces, underscores, numbers and other characters.

Examples:

```yaml
ID: sc_paper plain
```

```yaml
ID: dread curse: endurance
```

When an identifier contains characters that have special meaning in YAML, it must be quoted:

```yaml
ID: "dread curse: endurance"
```

Record identifiers should be copied directly from the original content file or a reliable record extraction tool.

Do not translate record identifiers.

Do not replace spaces with underscores or otherwise modify the original identifier.

Exact ID matching is the primary translation method. English fallback may provide a translation when an exact ID match cannot be found, but it should not be used as a substitute for maintaining accurate record identifiers.

## 8. Original English Values

The `EN` field contains the original English name or string value.

```yaml
EN: Cyrodiilic Brandy
```

This field is mandatory for every dictionary entry, including GMST entries.

For English fallback matching, the original English value must match the corresponding record value exactly, including capitalization, punctuation and internal spacing.

For example, the following values are different:

```text
Water Breathing
Water breathing
water breathing
```

The script does not perform fuzzy matching, approximate matching or case-insensitive English name matching.

Leading and trailing whitespace in dictionary name and value fields is trimmed during dictionary loading. Internal whitespace remains significant.

Whenever possible, original English values should be extracted directly from the source content rather than entered manually.

## 9. Target Language Fields

The translated value is stored in a field corresponding to the target language code.

### Polish

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

### French

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  FR: Brandy de Cyrodiil
```

### German

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  DE: Cyrodiilischer Brandy
```

Each example represents a separate language-specific dictionary.

The language field must correspond to both the dictionary filename suffix and the configured target language.

For example:

```text
Morrowind_FR.yaml
```

must provide `FR` and, where applicable, `FRText` fields.

The original `EN` and `ENText` field names remain unchanged regardless of the target language.

Translated names and standard translated values must not be empty.

## 10. Quotation Marks and Special Characters

YAML string values do not always require quotation marks.

The following entries are equivalent:

```yaml
EN: Cyrodiilic Brandy
```

```yaml
EN: "Cyrodiilic Brandy"
```

```yaml
EN: 'Cyrodiilic Brandy'
```

Quotation marks are recommended when a value contains YAML-sensitive characters or could be interpreted as a non-string value.

### 10.1. Colons

A colon followed by a space can be interpreted as a YAML mapping separator.

Incorrect:

```yaml
EN: Dread Curse: Endurance
```

Correct:

```yaml
EN: "Dread Curse: Endurance"
```

### 10.2. Hash Characters

A hash character preceded by whitespace can introduce a YAML comment.

Incorrect:

```yaml
EN: Chapter #1
```

Correct:

```yaml
EN: "Chapter #1"
```

### 10.3. Quotation Marks Inside Strings

Single-quoted strings can contain double quotation marks:

```yaml
EN: 'The book is called "The Pilgrim".'
```

Double-quoted strings can contain apostrophes:

```yaml
EN: "The pilgrim's journey"
```

Inside a double-quoted string, double quotation marks must be escaped:

```yaml
EN: "The book is called \"The Pilgrim\"."
```

Inside a single-quoted string, apostrophes must be doubled:

```yaml
EN: 'The pilgrim''s journey'
```

### 10.4. Numeric and Boolean-Like Values

Some YAML values may be interpreted as numbers, booleans or null values rather than strings.

Examples include:

```text
123
0
true
false
null
Yes
No
On
Off
```

To ensure that these values are interpreted as strings, enclose them in quotation marks.

```yaml
- Type: GMST
  ID: sYes
  EN: "Yes"
  PL: "Tak"
```

```yaml
- Type: GMST
  ID: sNo
  EN: "No"
  PL: "Nie"
```

All dictionary fields described in this document must contain strings.

## 11. Book Translations

Book records support localization of both the book name and its contents.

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

The book contents in this example are illustrative and do not represent the actual original contents of this record.

For English fallback matching, `ENText` must contain the complete original English book contents.

The translated text field is mandatory.

### 11.1. Translation Without ENText

The following entry is valid:

```yaml
- Type: Book
  ID: bk_fishystick
  EN: Capn's Guide to the Fishy Stick
  PL: Przyk³adowy tytu³ ksi¹¿ki
  PLText: |-
    <DIV ALIGN="CENTER">
    Przyk³adowa treœæ ksi¹¿ki.<BR>
```

This entry can be used for exact ID matching but cannot participate in English fallback matching.

### 11.2. Empty Books and Documents

Some book records contain no text.

Empty contents must be represented by an empty string.

```yaml
- Type: Book
  ID: sc_paper plain
  EN: paper
  PL: Papier
  ENText: ""
  PLText: ""
```

An empty `ENText` value is not equivalent to a missing `ENText` field.

| ENText definition | Exact ID matching | English fallback |
|---|---|---|
| Complete original text | Available | Available when the text matches |
| Incorrect original text | Available | No match against the original text |
| `ENText: ""` | Available | Available only for matching empty original text |
| Field omitted | Available | Disabled for this entry |

The translated text field must always be present, including for empty books.

The following is not a valid book translation:

```yaml
- Type: Book
  ID: sc_paper plain
  EN: paper
  PL: Papier
```

It is missing the mandatory `PLText` field.

## 12. Magic Effect Translations

Magic effect records support localization of both the effect name and its description.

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

The descriptions in this example are illustrative.

The same text field requirements used for books also apply to magic effects:

- The translated text field is mandatory.
- `ENText` is optional for exact ID matching.
- `ENText` is required for English fallback matching.
- Empty text values are supported.
- Both the original English name and the original description must match for English fallback.

A magic effect name and its description are treated as a single translation entry.

If two fallback entries contain identical original names and descriptions but different translated names or descriptions, they are considered conflicting translations.

## 13. Multiline Text

YAML provides block scalar syntax for storing multiline strings.

This is particularly useful for book contents and magic effect descriptions.

```yaml
PLText: |-
  Pierwszy akapit tekstu.

  Drugi akapit tekstu.
  Kolejna linia tekstu.
```

The indentation of the text block determines which lines belong to the field.

For consistency, indent text block contents by two additional spaces relative to the field name.

### 13.1. Literal Block Scalars

Three literal block scalar variants are particularly relevant to translation dictionaries:

| Syntax | Name | Trailing line break handling |
|---|---|---|
| `|-` | Strip | Removes the final line break and trailing empty lines. |
| `|` | Clip | Preserves one final line break, when present. |
| `|+` | Keep | Preserves the final line break and trailing empty lines. |

### 13.2. Strip Example

```yaml
ENText: |-
  First line.
  Second line.
```

Resulting string:

```text
First line.\nSecond line.
```

There is no line break after the final line.

### 13.3. Clip Example

```yaml
ENText: |
  First line.
  Second line.
```

Resulting string, assuming the final content line ends with a line break:

```text
First line.\nSecond line.\n
```

### 13.4. Keep Example

```yaml
ENText: |+
  First line.
  Second line.

```

Resulting string, assuming the displayed empty line is present in the YAML file:

```text
First line.\nSecond line.\n\n
```

In these examples, `\n` represents a line break rather than literal backslash and letter characters.

### 13.5. Choosing the Correct Block Scalar

The correct block scalar depends on the original text.

For English fallback matching, the resulting `ENText` string must preserve the original text structure, including its trailing line breaks.

For example, if the original book contents end with a line break, using `|-` may remove that line break and prevent fallback matching.

Use:

- `|-` when the original text has no trailing line break.
- `|` when the original text has one trailing line break.
- `|+` when multiple trailing line breaks must be preserved.

Do not automatically use the same block scalar for every record.

### 13.6. Folded Block Scalars

YAML also supports folded block scalars using `>`, `>-` and `>+`.

These may convert certain line breaks into spaces.

Their use is not recommended for book contents or original English text intended for exact fallback matching.

Literal block scalars are preferred because they preserve internal line breaks.

## 14. Text Matching and Whitespace

For books and magic effects, English fallback requires matching original names and original text.

The following differences may prevent fallback matching:

- Different capitalization.
- Different punctuation.
- Additional or missing spaces.
- Different indentation within the resulting text.
- Additional or missing empty lines.
- Additional or missing trailing line breaks.
- Different HTML tags or formatting attributes.

The script normalizes Windows-style CRLF line endings to LF when generating English text fallback keys.

This allows equivalent text using different standard line-ending conventions to match.

No other automatic whitespace normalization is performed on original text fields.

For example:

| Difference | Treated as equivalent |
|---|---|
| CRLF versus LF | Yes |
| One trailing line break versus none | No |
| One space versus two spaces | No |
| Uppercase versus lowercase letters | No |
| Different HTML tags | No |

The translated text fields are not trimmed.

The script intentionally uses strict matching to reduce the risk of applying a translation to an incorrect record.

## 15. Book Formatting and HTML Tags

Morrowind books may contain HTML-like formatting tags.

Examples include:

```html
<DIV ALIGN="CENTER">
<FONT COLOR="000000" SIZE="3" FACE="Magic Cards">
<BR>
```

These tags are part of the book contents and must be included in the original `ENText` field when present in the source record.

For translated contents, preserving the original formatting structure is recommended.

Example:

```yaml
ENText: |-
  <DIV ALIGN="CENTER">
  Example Book Title<BR>
  <BR>
  <DIV ALIGN="LEFT">
  This is the first paragraph.<BR>
  This is the second paragraph.<BR>

PLText: |-
  <DIV ALIGN="CENTER">
  Przyk³adowy tytu³ ksi¹¿ki<BR>
  <BR>
  <DIV ALIGN="LEFT">
  To jest pierwszy akapit.<BR>
  To jest drugi akapit.<BR>
```

### Important Formatting Notes

- Do not translate HTML tag names or formatting attributes.
- Preserve original formatting unless an intentional formatting change is required.
- Preserve image references and other embedded resource paths.
- Do not automatically add or remove formatting tags.
- Ensure that visible text lines are properly terminated with `<BR>` where required by the game's book renderer.

During testing, a final visible text line without `<BR>` was not displayed correctly.

Closing `</DIV>` tags are not required for the tested book formatting structure. Do not automatically insert them into original book contents.

OpenMW Localization Script does not automatically repair, convert or validate book formatting.

It applies the translated text supplied by the dictionary.

## 16. GMST Translations

GMST entries are used to translate string game settings.

Example:

```yaml
- Type: GMST
  ID: sValue
  EN: Value
  PL: Wartoœæ

- Type: GMST
  ID: sYes
  EN: "Yes"
  PL: "Tak"

- Type: GMST
  ID: sNo
  EN: "No"
  PL: "Nie"
```

GMST translations are applied exclusively through exact ID matching.

They do not participate in:

- Global English fallback matching.
- English fallback deduplication.
- English fallback conflict detection.

This restriction is intentional.

Different game settings may contain identical English values while serving completely different purposes. Automatically reusing translations based only on their English values could modify unrelated settings.

The `EN` field remains mandatory for documentation and dictionary consistency, even though it is not used for GMST fallback matching.

Only string game settings intended for localization should be included in translation dictionaries.

## 17. Comments

YAML supports comments beginning with the `#` character.

Comments can be used to organize dictionaries or provide additional information for translators.

```yaml
# Potion translations

- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy

# Ingredient translations

- Type: Ingredient
  ID: ingred_bread_01
  EN: Bread
  PL: Chleb
```

Inline comments are also supported:

```yaml
- Type: Ingredient
  ID: ingred_bread_01
  EN: Bread
  PL: Chleb # Standard food item
```

Comments outside text blocks are ignored by the YAML parser.

A hash character inside a literal text block is treated as part of the text:

```yaml
PLText: |-
  Chapter #1
  This line is part of the book contents.
```

Do not place translator comments inside `ENText` or translated text blocks unless they are intended to become part of the actual text.

## 18. Duplicate Entries and Translation Conflicts

### 18.1. Duplicate Record IDs

Avoid defining the same record type and ID multiple times within a single dictionary.

Duplicate ID entries may overwrite previous translations.

When dictionaries associated with different active plugins contain translations for the same record type and ID, the active plugin load order determines which ID-based translation takes priority.

### 18.2. Identical English Values

Different records may share the same original English name.

```yaml
- Type: Potion
  ID: example_potion_01
  EN: Example Potion
  PL: Przyk³adowa mikstura

- Type: Potion
  ID: example_potion_02
  EN: Example Potion
  PL: Przyk³adowa mikstura
```

These illustrative entries contain identical fallback translations.

The script can merge them into a single fallback translation variant internally while retaining their source information.

### 18.3. Conflicting English Translations

```yaml
- Type: Potion
  ID: example_potion_01
  EN: Example Potion
  PL: Przyk³adowa mikstura

- Type: Potion
  ID: example_potion_02
  EN: Example Potion
  PL: Przyk³adowy eliksir
```

These entries contain different translations for the same original English name and record type.

English fallback is disabled for this conflicting group.

Exact ID translations remain available.

For books and magic effects, the original text is also part of the fallback key. Identical names with different original texts are treated as separate fallback groups.

For a detailed explanation, see [Translation Logic](TRANSLATION_LOGIC.md).

## 19. Dictionary Validation

The script validates dictionary entries during loading.

An entry may be rejected for reasons including:

- Missing `Type`.
- Missing `ID`.
- Missing `EN`.
- Missing target language field.
- Missing translated text field for books or magic effects.
- Incorrect field data type.
- Empty required name or identifier.
- Invalid entry structure.

Example of an invalid entry:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
```

The target language field is missing.

Example of an incorrect field type:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: 12345
```

The translated value may be interpreted as a number instead of a string.

Invalid entries are skipped and reported in the OpenMW log.

Example:

```text
Invalid entry #14: Potion / invalid_test_05 (...); reason: Invalid field type: FR (expected string)
```

The reported entry number refers to the position of the entry within the dictionary sequence, not the physical line number in the YAML file.

Unsupported record types are reported separately from malformed dictionary entries.

## 20. YAML Syntax Errors

A YAML syntax error may prevent an entire dictionary from being loaded.

Common causes include:

- Incorrect indentation.
- Unclosed quotation marks.
- Incorrect use of colons.
- Malformed YAML structures.
- Incorrectly formatted multiline text blocks.

Example:

```yaml
- Type: Potion
  ID: invalid_yaml_test
  EN: Test potion
  PL: "Unclosed quotation mark
```

When a dictionary cannot be parsed, the script reports the error and continues processing other dictionaries.

Example:

```text
YAML error: scripts/openmwlocalizationscript/dictionaries/testinvalid_fr.yaml (yaml-cpp: error at line 4, column 31: illegal EOF in scalar)
```

Unlike invalid entry numbers, YAML parser error locations refer to physical lines and columns in the file.

It is recommended to validate dictionaries with a YAML-compatible editor or validator before distribution.

## 21. Complete Dictionary Example

The following example demonstrates multiple supported record types within a single Polish dictionary.

Filename:

```text
Morrowind_PL.yaml
```

Contents:

```yaml
# OpenMW Localization Script
# Target language: Polish

# Potions

- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy

# Ingredients

- Type: Ingredient
  ID: ingred_bread_01
  EN: Bread
  PL: Chleb

# Spells

- Type: Spell
  ID: water walking
  EN: Water Walking
  PL: Chodzenie po wodzie

# Books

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

# Magic effects

- Type: MagicEffect
  ID: waterbreathing
  EN: Water Breathing
  PL: Oddychanie pod wod¹
  ENText: |-
    Example original magic effect description.
  PLText: |-
    Przyk³adowy opis efektu magicznego.

# Game settings

- Type: GMST
  ID: sValue
  EN: Value
  PL: Wartoœæ

- Type: GMST
  ID: sYes
  EN: "Yes"
  PL: "Tak"

- Type: GMST
  ID: sNo
  EN: "No"
  PL: "Nie"
```

This example demonstrates dictionary structure rather than a complete or production-ready translation.

The book contents and magic effect descriptions are illustrative. Replace them with complete original and translated texts before distributing an actual translation dictionary.

## 22. Recommended Practices

When creating or maintaining translation dictionaries:

- Save all files using UTF-8 encoding.
- Use the required dictionary filename convention.
- Keep one target language per dictionary.
- Preserve original record identifiers.
- Copy original English names and values directly from source records.
- Include complete original text for books and magic effects whenever possible.
- Preserve significant whitespace and trailing line breaks.
- Preserve original book formatting and resource references.
- Use quotation marks for YAML-sensitive string values.
- Use literal block scalars for multiline text.
- Explicitly define empty text values using `""`.
- Avoid duplicate record identifiers.
- Maintain consistent translations across related records.
- Review dictionary validation and conflict reports.
- Test translations directly in OpenMW before distribution.

Accurate source data and consistent translations are more important than maximizing automatic fallback coverage.

---

[Back to README](../README.md) | [Configuration Guide](CONFIGURATION.md) | [Translation Logic](TRANSLATION_LOGIC.md)
