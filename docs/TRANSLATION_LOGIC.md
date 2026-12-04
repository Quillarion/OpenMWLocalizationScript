# Translation Logic

[Back to README](../README.md)

## 1. Overview

OpenMW Localization Script uses a two-stage translation matching system:

1. Exact record ID matching.
2. Global English fallback matching.

Exact ID matching is the primary translation method. English fallback is a secondary mechanism designed to reuse existing translations across different content files without requiring a separate dictionary entry for every record.

The system follows a fundamental design principle:

**Translation accuracy takes priority over automatic translation coverage.**

When a reliable translation cannot be determined, the script leaves the original record unchanged rather than applying a potentially incorrect translation.

This document describes the translation logic implemented in version 0.1.0 ALPHA.

## 2. Translation Process

The localization process consists of the following stages:

```text
Read configuration
        |
Discover language-specific dictionaries
        |
Load and validate dictionary entries
        |
Build translation indexes
        |
Deduplicate fallback translations
        |
Identify fallback conflicts
        |
Apply exact ID translations
        |
Identify eligible fallback matches
        |
Apply English fallback translations
        |
Report results and statistics
```

Translations are applied during OpenMW content initialization.

The original content files are not modified.

## 3. Dictionary Discovery and Selection

The script discovers dictionaries located in:

```text
scripts/OpenMWLocalizationScript/dictionaries/
```

Only dictionaries matching the configured target language are considered.

For example, with:

```lua
targetLanguage = 'PL',
```

the following dictionaries are eligible:

```text
Morrowind_PL.yaml
Tribunal_PL.yaml
Bloodmoon_PL.yaml
ExampleMod_PL.yaml
```

Dictionaries for other languages are ignored.

Each eligible dictionary is classified according to whether its associated content file is active.

### 3.1. Active Dictionaries

An active dictionary is associated with a content file enabled in the current OpenMW configuration.

Active dictionaries can contribute to:

- Exact ID translations.
- Global English fallback translations.

### 3.2. Inactive Dictionaries

An inactive dictionary is associated with a content file that is not enabled or is not present in the current configuration.

Inactive dictionaries can contribute to:

- Global English fallback translations.

They cannot contribute to exact ID translations.

### 3.3. Dictionary Participation Summary

| Dictionary status | Exact ID matching | English fallback |
|---|---|---|
| Active, selected language | Yes | Yes |
| Inactive, selected language | No | Yes |
| Different target language | No | No |
| Failed to load | No | No |

Individual entries must also satisfy the relevant validation and fallback requirements.

GMST records are excluded from English fallback regardless of dictionary status.

## 4. Dictionary Validation

Before an entry can participate in translation matching, it must pass dictionary validation.

Validation checks include:

- Required fields.
- Field data types.
- Required identifiers and names.
- Mandatory translated text fields for books and magic effects.

Invalid entries are skipped.

A dictionary containing individual invalid entries may still provide translations through its remaining valid entries.

If an entire dictionary cannot be parsed, it is skipped without preventing other dictionaries from being processed.

Dictionary validation and fallback eligibility are separate concepts.

For example, a valid book entry without `ENText` can provide an exact ID translation but cannot participate in English fallback.

See [Dictionary Format](DICTIONARY_FORMAT.md) for detailed validation requirements.

## 5. Translation Indexes

The script maintains two separate translation indexes.

### 5.1. Active ID Index

Internal name:

```text
activeById
```

This index contains valid entries from active dictionaries.

Entries are organized by record type and record ID.

Conceptual structure:

```text
activeById
+¦¦ Potion
-   +¦¦ potion_cyro_brandy_01
-   L¦¦ another_potion_id
+¦¦ Ingredient
-   L¦¦ ingred_bread_01
L¦¦ GMST
    L¦¦ sValue
```

The index is used for exact ID matching.

When multiple active dictionaries define a translation for the same record type and ID, the active plugin load order determines which translation is retained.

### 5.2. Global English Index

Internal name:

```text
globalByEN
```

This index contains eligible entries from all successfully loaded dictionaries for the selected language, including inactive dictionaries.

Entries are organized into fallback groups based on their original English content.

Conceptual structure:

```text
globalByEN
+¦¦ Potion
-   L¦¦ Cyrodiilic Brandy
+¦¦ Ingredient
-   L¦¦ Bread
L¦¦ Book
    L¦¦ Original name + original text
```

The global index supports:

- Translation reuse.
- Deduplication.
- Conflict detection.
- Source tracking.

GMST entries are never included in this index.

### 5.3. Index Independence

The two indexes are intentionally independent.

An entry overwritten in the active ID index may still contribute to the global English index.

This means that an ID-based override does not automatically remove an English fallback conflict.

The active ID index represents the effective ID-based translation definitions.

The global English index represents the available translation knowledge across all eligible dictionaries.

## 6. Exact ID Matching

Exact ID matching is the primary translation mechanism.

A translation is selected using:

```text
Record Type + Record ID
```

For example:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

If the corresponding dictionary is active and the specified record exists, the translation is applied to that record.

Exact ID matching does not require the original English name or text to match the current record contents.

The `EN` field remains mandatory for dictionary validation, but it is not used as an additional matching condition for exact ID translations.

For books and magic effects, `ENText` may be:

- Present and identical to the original text.
- Present but different from the original text.
- Empty.
- Completely omitted.

None of these conditions prevents an otherwise valid exact ID translation.

### 6.1. Exact ID Matching Priority

Once a record has received an exact ID translation, it is excluded from subsequent English fallback translation.

English fallback cannot overwrite an exact ID translation.

### 6.2. Responsibility for Accurate Record IDs

Exact ID matching assumes that the dictionary author has correctly identified the intended record.

If a plugin update changes the original name or contents while retaining the same record ID, the existing ID-based translation may still be applied.

Dictionary authors should therefore review their translations when the associated content files are updated.

## 7. Plugin Load Order and ID Overrides

When multiple active dictionaries contain the same record type and ID, the translation associated with the later-loaded plugin takes priority.

Consider the following active plugin load order:

```text
1. Morrowind.esm
2. Tribunal.esm
3. Bloodmoon.esm
4. ExampleMod.esp
```

The corresponding dictionaries are processed according to this order when building the active ID index.

### Example

`Morrowind_PL.yaml`:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Cyrodiilska Brandy
```

`ExampleMod_PL.yaml`:

```yaml
- Type: Potion
  ID: potion_cyro_brandy_01
  EN: Cyrodiilic Brandy
  PL: Wyborna cyrodiilska brandy
```

If `ExampleMod.esp` is active and loaded after `Morrowind.esm`, the resulting ID-based translation is:

```text
Wyborna cyrodiilska brandy
```

The override is reported in the log:

```text
Override: Potion / potion_cyro_brandy_01 (morrowind.esm -> examplemod.esp)
```

### 7.1. Inactive Dictionary Isolation

If `ExampleMod.esp` is inactive, its dictionary cannot override the active ID translation.

Its eligible entries may still participate in global English fallback.

### 7.2. Relationship Between Overrides and Fallback Conflicts

Both translations from the previous example remain relevant to the global English index.

Because they contain different Polish translations for the same original English name and record type, they create a fallback conflict.

The result is:

- Exact ID translation: available.
- English fallback for this conflicting group: disabled.

The ID override does not resolve the global fallback conflict.

## 8. Global English Fallback

English fallback is designed to translate records that have not received an exact ID translation.

It allows existing translations to be reused across multiple content files when the original English content matches.

For standard supported record types, the fallback key consists of:

```text
Record Type + Original English Name
```

For books and magic effects, the fallback key additionally includes the original text.

### 8.1. Standard Record Example

A dictionary contains:

```yaml
- Type: Ingredient
  ID: ingred_bread_01
  EN: Bread
  PL: Chleb
```

Another plugin introduces additional ingredient records:

| Record ID | Original name |
|---|---|
| ingred_bread_01 | Bread |
| example_bread_02 | Bread |
| example_bread_03 | Bread |

The first record can receive its translation through exact ID matching.

The remaining records can receive the same translation through English fallback, provided that no conflicting fallback translation exists.

Result:

| Record ID | Translated name | Matching method |
|---|---|---|
| ingred_bread_01 | Chleb | Exact ID |
| example_bread_02 | Chleb | English fallback |
| example_bread_03 | Chleb | English fallback |

The additional record identifiers in this example are illustrative.

### 8.2. Cross-Plugin Translation Reuse

English fallback is not restricted to the plugin associated with the dictionary.

A translation defined in one dictionary can be applied to matching records introduced by other plugins.

The source dictionary may belong to either an active or inactive plugin.

### 8.3. Record Type Isolation

English fallback never matches records across different record types.

For example:

| Record type | Original name | Translation |
|---|---|---|
| Spell | Light | Œwiat³o |
| Light | Light | Lampa |

These entries belong to separate fallback groups.

They do not conflict with each other.

### 8.4. Exact English Name Matching

English fallback does not use approximate or fuzzy matching.

The following original names are treated as different values:

```text
Water Breathing
Water breathing
water breathing
Water-Breathing
```

Capitalization, punctuation and internal spacing remain significant.

Dictionary name and value fields are trimmed during loading, but the fallback mechanism does not perform general text normalization, spelling correction or semantic matching.

## 9. English Fallback for Books and Magic Effects

Matching only the original name is insufficient for books and magic effects.

Different records may share the same name while containing different book contents or effect descriptions.

For these record types, the fallback key consists of:

```text
Record Type + Original English Name + Original English Text
```

The original name and the original text must both match.

### 9.1. Matching Requirements

| Original name | Original text | Fallback result |
|---|---|---|
| Identical | Identical | Eligible |
| Identical | Different | No match |
| Different | Identical | No match |
| Different | Different | No match |
| Identical | Missing ENText | Entry excluded |

An eligible match is applied only if its fallback group is not conflicting and the record has not already received an exact ID translation.

### 9.2. Books with Identical Names

Consider two book records:

| Record ID | Original name | Original contents |
|---|---|---|
| example_book_01 | Letter | Meet me at the docks. |
| example_book_02 | Letter | Return to the city. |

A dictionary contains:

```yaml
- Type: Book
  ID: example_book_01
  EN: Letter
  PL: List
  ENText: |-
    Meet me at the docks.
  PLText: |-
    Spotkajmy siê w dokach.<BR>
```

The translation cannot be applied through English fallback to `example_book_02`.

Although both records have the same original name, their contents are different.

This prevents unrelated documents from receiving incorrect translated contents.

### 9.3. Magic Effects with Identical Names

The same principle applies to magic effects.

If two effects share the same original name but have different descriptions, they belong to separate fallback groups.

A translation intended for one description cannot automatically replace another description solely because the effect names match.

### 9.4. Missing ENText

An entry without `ENText` is excluded from the global English index when its record type is `Book` or `MagicEffect`.

The entry remains eligible for exact ID matching if its dictionary is active.

Missing original text is not treated as a wildcard.

### 9.5. Empty ENText

An explicitly empty string is valid:

```yaml
ENText: ""
```

An empty original text can match only a record whose original text is also empty, provided that the record type and original name match.

For example:

```yaml
- Type: Book
  ID: sc_paper plain
  EN: paper
  PL: Papier
  ENText: ""
  PLText: ""
```

This entry may provide fallback translations for other empty book records named `paper`.

It cannot provide fallback translations for records named `paper` that contain text.

### 9.6. Original Text Normalization

The script normalizes CRLF line endings to LF when generating fallback keys for original text fields.

This is the only intentional line-ending normalization performed by the text fallback mechanism.

The following differences remain significant:

- Leading and trailing whitespace.
- Internal spaces and tabs.
- Empty lines.
- Trailing line breaks.
- Capitalization.
- Punctuation.
- HTML tags and formatting attributes.

For example:

```text
Original record: First line.\r\nSecond line.
Dictionary text: First line.\nSecond line.
Result: Equivalent
```

However:

```text
Original record: First line.\n
Dictionary text: First line.
Result: Different
```

The script does not trim original or translated text fields.

For additional information about YAML multiline strings, see [Dictionary Format](DICTIONARY_FORMAT.md).

## 10. GMST Translation Restrictions

GMST records are translated exclusively through exact ID matching.

They are excluded from:

- The global English fallback index.
- English fallback matching.
- English fallback deduplication.
- English fallback conflict detection.

### 10.1. Reason for This Restriction

Different game settings may contain identical string values while serving unrelated purposes.

For example, a visible interface label may share its English value with an internal technical setting.

Automatically translating both settings based on their English values could introduce unintended changes.

Even ordinary values such as the following may occur in multiple unrelated settings:

```text
None
Light
Run
Delete
1
3
6
```

The script therefore requires explicit record identifiers for GMST translations.

### 10.2. Independent GMST Translations

Two GMST records with identical original English values may receive different translations without creating an English fallback conflict.

For example:

```yaml
- Type: GMST
  ID: sDelete
  EN: Delete
  PL: Usuñ

- Type: GMST
  ID: sKeyName_D3
  EN: Delete
  PL: Delete
```

Each translation is applied independently using its record ID.

## 11. Fallback Groups and Translation Variants

The global English index organizes eligible entries into fallback groups.

A fallback group represents a unique combination of original matching values.

For standard records:

```text
Type + EN
```

For books and magic effects:

```text
Type + EN + normalized ENText
```

Each group contains one or more translation variants.

For standard records, a variant is defined by the translated name.

For books and magic effects, a variant is defined by both the translated name and the translated text.

### 11.1. Group Structure

Conceptual example:

```text
Group
  Type: Potion
  EN: Cyrodiilic Brandy

  Variant 1
    Translation: Cyrodiilska Brandy
    Sources:
      - Morrowind.esm / potion_cyro_brandy_01
      - ExampleMod.esp / example_brandy_01
```

Source information is retained for diagnostic purposes.

A group containing one unique translation variant is available for English fallback.

A group containing multiple different translation variants is conflicting.

## 12. Translation Deduplication

Multiple dictionary entries may contain identical original values and identical translations.

Instead of storing each entry as a separate fallback variant, the script merges equivalent translations internally.

### 12.1. Standard Record Deduplication

Consider the following entries:

```yaml
- Type: Ingredient
  ID: ingred_bread_01
  EN: Bread
  PL: Chleb

- Type: Ingredient
  ID: example_bread_02
  EN: Bread
  PL: Chleb

- Type: Ingredient
  ID: example_bread_03
  EN: Bread
  PL: Chleb
```

These entries produce:

```text
Fallback groups: 1
Translation variants: 1
Merged duplicates: 2
```

All three source identifiers remain associated with the resulting variant.

### 12.2. Book and Magic Effect Deduplication

For books and magic effects, deduplication requires equivalent original matching values and identical translated values.

The following must match:

- Record type.
- Original English name.
- Original English text after CRLF-to-LF normalization.
- Translated name.
- Translated text.

If the original text differs, the entries belong to separate fallback groups.

If the original matching values are identical but the translated text differs, the entries become conflicting variants within the same group.

### 12.3. Deduplication Scope

Deduplication occurs internally during dictionary loading.

It does not:

- Modify dictionary files.
- Delete dictionary entries.
- Remove source identifiers.
- Merge original game records.
- Reduce exact ID translation coverage.

Its purpose is to avoid storing redundant fallback translation variants and to simplify conflict detection.

## 13. English Fallback Conflict Detection

A fallback conflict occurs when the same original matching values are associated with multiple different translations.

### 13.1. Standard Record Conflict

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

Both entries belong to the same fallback group but define different translation variants.

Result:

```text
Fallback groups: 1
Translation variants: 2
Conflicting groups: 1
Available fallback groups: 0
```

English fallback is disabled for this group.

### 13.2. Translated Text Conflict

Books and magic effects may conflict even when their translated names are identical.

```yaml
- Type: Book
  ID: example_letter_01
  EN: Letter
  PL: List
  ENText: |-
    Return immediately.
  PLText: |-
    Natychmiast wracaj.<BR>

- Type: Book
  ID: example_letter_02
  EN: Letter
  PL: List
  ENText: |-
    Return immediately.
  PLText: |-
    Wróæ bezzw³ocznie.<BR>
```

The original names and contents are identical.

The translated names are also identical.

However, the translated contents differ.

The entries therefore create a fallback conflict.

### 13.3. Different Original Texts Are Not Conflicts

Consider the following entries:

```yaml
- Type: Book
  ID: example_letter_01
  EN: Letter
  PL: List
  ENText: |-
    Return immediately.
  PLText: |-
    Natychmiast wracaj.<BR>

- Type: Book
  ID: example_letter_02
  EN: Letter
  PL: Wiadomoœæ
  ENText: |-
    Wait until morning.
  PLText: |-
    Zaczekaj do rana.<BR>
```

These entries have different original texts.

They belong to separate fallback groups and do not conflict.

### 13.4. Conflict Resolution Policy

The script does not automatically select a preferred translation from a conflicting fallback group.

It does not resolve fallback conflicts using:

- Plugin load order.
- Dictionary filename order.
- Active dictionary priority.
- The number of entries supporting a translation.
- Translation length.
- Approximate similarity.

Instead, the entire conflicting fallback group is disabled.

Exact ID translations remain unaffected.

### 13.5. Conflicts from Inactive Dictionaries

Inactive dictionaries participate in global conflict detection.

A translation from an inactive dictionary may therefore conflict with a translation from an active dictionary.

This behavior is intentional.

The script treats all eligible fallback translation sources as part of the same global translation knowledge base.

## 14. Translation Application

Translation application takes place in two main stages.

### 14.1. Stage One: Exact ID Translations

The script processes the active ID index.

For each eligible entry:

1. Identify the corresponding record collection.
2. Search for the specified record ID.
3. Apply the translated value and additional text when applicable.
4. Track successfully translated records.
5. Record entries for which an exact ID match could not be found.

GMST translations are completed during this stage.

### 14.2. Stage Two: English Fallback Translations

For supported record types eligible for fallback, the script evaluates records that have not received an exact ID translation.

The relevant record collection is scanned and each record is evaluated against the global English index.

Fallback candidates are identified before their translations are applied.

This prevents changes made by the fallback mechanism from influencing subsequent matching decisions during the same processing stage.

For each candidate:

1. Determine its original matching values.
2. Generate the corresponding fallback key.
3. Search the global English index.
4. Check whether a matching group exists.
5. Check whether the group contains a unique translation variant.
6. Apply the translation if all conditions are satisfied.

### 14.3. Translation Decision Flow

```text
Start
  |
  v
Exact ID translation available?
  |
  +-- Yes --> Apply exact ID translation
  |                    |
  |                    v
  |                   End
  |
  +-- No
       |
       v
Record type eligible for fallback?
       |
       +-- No --> Leave unchanged
       |
       +-- Yes
            |
            v
Matching fallback group exists?
            |
            +-- No --> Leave unchanged
            |
            +-- Yes
                 |
                 v
Fallback group conflicting?
                 |
                 +-- Yes --> Leave unchanged
                 |
                 +-- No --> Apply fallback translation
```

For books and magic effects, the matching fallback group must include equivalent original text.

## 15. Matching Priority Summary

| Situation | Result |
|---|---|
| Valid exact ID translation exists | Exact ID translation applied |
| Multiple active dictionaries define the same ID | Later-loaded plugin takes priority |
| Only an inactive dictionary defines the ID | No exact ID translation from that dictionary |
| No exact ID translation, unique fallback match exists | Fallback translation applied |
| Multiple identical fallback translations exist | Translations deduplicated and fallback remains available |
| Multiple different fallback translations exist | Fallback disabled for the group |
| Exact ID translation exists alongside a fallback conflict | Exact ID translation applied |
| Book name matches but original text differs | No fallback match |
| Book or magic effect entry lacks ENText | Entry excluded from fallback |
| Original name and empty original text match | Fallback eligible |
| GMST has no exact ID translation | Record remains unchanged |
| No reliable translation is available | Record remains unchanged |

## 16. Unresolved Entries

An unresolved entry is an active dictionary entry for which no exact ID match was found and which could not be resolved through an applicable fallback translation.

Possible reasons include:

- The specified record ID does not exist.
- No matching original English name exists.
- No matching original English text exists.
- Required `ENText` is missing for fallback.
- The corresponding fallback group is conflicting.
- English fallback is unavailable for the record type.

Example:

```text
Unresolved: Book / test_book_fr; EN: "A Dance in Fire, Chapter 1"; reason: no matching record with identical EN and ENText
```

Another example:

```text
Unresolved: MagicEffect / test_waterbreathing_fr; EN: "Water Breathing"; reason: missing ENText; fallback disabled
```

Inactive dictionary entries are not counted as unresolved active entries.

An inactive dictionary may contain translations for records that are not present in the current game configuration. This is normal and does not indicate a translation failure.

### 16.1. Exact ID Misses Resolved by Fallback

An active dictionary entry may contain an outdated or incorrect record ID while still containing accurate original English values.

If its fallback translation is successfully applied to a matching record, the entry can be classified as resolved by fallback.

For example:

```yaml
- Type: Ingredient
  ID: outdated_bread_id
  EN: Bread
  PL: Chleb
```

If the specified ID does not exist but the fallback translation is applied to a matching ingredient record, the entry may be resolved through English fallback.

This mechanism improves compatibility but does not remove the need to maintain accurate dictionary identifiers.

## 17. Conflict Reporting

The script distinguishes between conflicts detected in the global index and conflicts that actually prevent records from being translated.

### 17.1. Conflicting Groups

A conflicting group exists whenever multiple different translation variants share the same fallback key.

The group is counted even if no corresponding game record requires fallback translation.

### 17.2. Blocking Conflicts

A blocking conflict occurs when a game record that has not received an exact ID translation matches a conflicting fallback group.

Only conflicts that actually prevent fallback translation are reported as blocking conflicts.

### 17.3. Blocked Records

A single conflicting fallback group may prevent multiple records from being translated.

For example:

```text
Conflicting groups: 1
Blocking conflicts: 1
Blocked records: 3
```

These values represent different aspects of the same conflict.

### 17.4. Conflict Diagnostics

Conflict reports identify:

- Record type.
- Original English name.
- Conflicting translation variants.
- Source dictionary identifiers and associated plugins.
- Whether translated text differences caused the conflict.
- Record IDs blocked by the conflict.

Example:

```text
EN conflict: Book / "paper"; fallback disabled
  Variant 1: "Papier"; sources: test_empty_book_fr (morrowind.esm)
  Variant 2: "Papier"; sources: test_empty_book_fr_2 (morrowind.esm)
  Conflict reason: different translated text
  Blocked IDs: sc_paper plain, sc_paper_plain_01_canodia
```

Complete book contents and magic effect descriptions are not required in conflict reports.

This keeps diagnostic output manageable while preserving information needed to identify the conflicting dictionary entries.

## 18. Translation Statistics

The script reports statistics describing dictionary loading, fallback index construction and translation application.

### 18.1. Dictionary Statistics

| Statistic | Meaning |
|---|---|
| Total dictionaries | Number of selected dictionaries considered for loading. |
| Loaded dictionaries | Number of successfully loaded dictionaries. |
| Active dictionaries | Loaded dictionaries associated with active plugins. |
| Inactive dictionaries | Loaded dictionaries not associated with active plugins. |
| Failed dictionaries | Dictionaries that could not be loaded. |
| Total entries | Number of processed entries from loaded dictionaries. |
| Valid entries | Entries that passed validation. |
| Invalid entries | Entries rejected during validation. |
| Unique active ID entries | Effective entries retained in the active ID index. |
| Overridden entries | ID-based entries replaced during index construction. |

### 18.2. English Fallback Index Statistics

| Statistic | Meaning |
|---|---|
| Entries excluded from EN fallback | Valid entries excluded by fallback eligibility rules. |
| GMST exclusions | GMST entries excluded from the global index. |
| Missing ENText exclusions | Book and magic effect entries excluded because ENText is missing. |
| Unique EN groups | Number of distinct fallback keys. |
| Unique translation variants | Number of distinct translation variants across all groups. |
| Merged duplicates | Redundant fallback variants merged during loading. |
| Conflicting groups | Groups containing multiple different translation variants. |
| Available fallback groups | Groups containing one unique translation variant. |
| Deduplication reduction | Percentage reduction in stored fallback variants resulting from deduplication. |

The deduplication reduction is calculated as:

```text
Merged duplicates
---------------------------------------------- × 100
Unique translation variants + Merged duplicates
```

GMST entries and other entries excluded from fallback are not included in this calculation.

### 18.3. Translation Application Statistics

| Statistic | Meaning |
|---|---|
| Total changed records | Number of records receiving translation assignments. |
| Exact ID translations | Number of records translated through exact ID matching. |
| EN fallback translations | Number of records translated through English fallback. |
| Used fallback groups | Number of distinct fallback groups successfully used. |
| Exact ID misses | Active ID entries for which no corresponding record was found. |
| Resolved by fallback | Unmatched active entries resolved through successfully applied fallback translations. |
| Unresolved active entries | Unmatched active entries that remain unresolved. |
| Blocking conflicts | Conflicting groups that prevented actual fallback translations. |
| Blocked records | Records prevented from receiving fallback translations by conflicts. |
| Unsupported entries | Valid entries referring to unsupported record types, counted through their global index sources. |

The number of fallback translations does not necessarily equal the number of used fallback groups or resolved active entries.

One fallback group can translate multiple records.

Similarly, multiple dictionary entries may contribute to a single deduplicated fallback group.

### 18.4. Statistics Validation

The script performs internal consistency checks on its translation statistics.

A successful check is reported as:

```text
Statistics validation: OK
```

This confirms that the implemented statistical consistency checks passed.

It does not guarantee:

- Complete game localization.
- Linguistic correctness.
- Correct source identifiers.
- Correct book formatting.
- Compatibility with every installed modification.

In-game verification remains necessary.

## 19. Performance Considerations

The translation system uses indexed matching rather than repeatedly comparing every dictionary entry against every game record.

Its main optimization mechanisms include:

- Loading only dictionaries for the selected target language.
- Maintaining a dedicated active ID index.
- Maintaining a separate global fallback index.
- Deduplicating equivalent fallback translations.
- Excluding GMST entries from the fallback index.
- Excluding books and magic effects without ENText from fallback.
- Scanning eligible record collections for fallback candidates.
- Using indexed fallback key lookups.
- Excluding records already translated through exact ID matching.

These mechanisms are intended to reduce redundant processing while preserving translation accuracy and diagnostic information.

### 19.1. Example Test Results

During the final Polish dictionary regression test, the following results were recorded:

| Metric | Result |
|---|---:|
| Loaded dictionaries | 2 |
| Valid dictionary entries | 1,897 |
| GMST entries excluded from fallback | 1,033 |
| Eligible fallback entries before deduplication | 864 |
| Unique fallback groups | 749 |
| Unique translation variants | 749 |
| Merged duplicates | 115 |
| Deduplication reduction | 13.31% |
| Conflicting fallback groups | 0 |
| Exact ID translations | 1,896 |
| English fallback translations | 154 |
| Used fallback groups | 27 |
| Total translated records | 2,050 |
| Unresolved active entries | 0 |

These results demonstrate the behavior of a specific tested configuration.

They are not a general performance benchmark or a guarantee of equivalent results with other dictionaries and plugin configurations.

## 20. Design Principles

The translation logic is based on the following principles:

### Accuracy Before Coverage

A potentially incorrect automatic translation is considered less desirable than an untranslated record.

### Explicit Translations Before Automatic Matching

Exact ID translations always take priority over English fallback.

### Respect for Plugin Load Order

ID-based overrides follow the active content file load order.

### Global Translation Reuse

Compatible translations may be reused across different plugins, including translations originating from inactive dictionaries.

### Strict Content Matching

Books and magic effects require matching original names and original text for fallback translation.

### Conflict Transparency

Ambiguous fallback translations are disabled and reported rather than silently resolved.

### Non-Destructive Localization

Original content files and translation dictionaries remain unchanged during translation application.

### Language Independence

The same translation logic is used regardless of the configured target language.

### Extensibility

The translation architecture is designed to accommodate additional record types as the required functionality becomes available through the OpenMW Lua API.

## 21. Current Limitations

The current translation logic does not provide:

- Fuzzy or approximate matching.
- Automatic translation generation.
- Context-based translation selection.
- Automatic fallback conflict resolution.
- Multiple simultaneous target languages.
- Automatic correction of outdated record identifiers.
- Automatic detection of outdated ID-based translations.
- Automatic repair of book formatting.
- Configurable matching priorities.

These limitations describe the current implementation rather than the final scope of the project.

Future changes should preserve the reliability of existing translation mechanisms.

---

[Back to README](../README.md) | [Dictionary Format](DICTIONARY_FORMAT.md) | [Supported Records](SUPPORTED_RECORDS.md)
