# Configuration Guide

[Back to README](../README.md)

## 1. Configuration File

OpenMW Localization Script uses a dedicated Lua configuration file to store user-defined settings.

The configuration file is located at:

```text
scripts/OpenMWLocalizationScript/config.lua
```

The default configuration for version 0.1.0 ALPHA is:

```lua
return {
    -- Target language code.
    -- Examples: PL, FR, DE, ES, IT, RU.
    targetLanguage = 'PL',
}
```

The configuration file can be edited using any plain text editor. No additional software is required.

## 2. Available Settings

| Setting | Type | Default value | Description |
|---|---|---|---|
| `targetLanguage` | String | `'PL'` | Defines the target language used by the localization system. |

Additional configuration options may be introduced in future releases.

## 3. Target Language

The `targetLanguage` setting determines which translation dictionaries are loaded and which fields are used as translated values.

The language code must consist of exactly two ASCII letters. Uppercase notation is recommended for consistency.

Examples:

| Language | Language code |
|---|---|
| Polish | PL |
| French | FR |
| German | DE |
| Spanish | ES |
| Italian | IT |
| Russian | RU |
| Czech | CS |
| Ukrainian | UK |
| Japanese | JA |
| Chinese | ZH |

The localization system is not restricted to the languages listed above.

Other two-letter language codes can be used, provided that compatible translation dictionaries are available. Do not use `EN` as the target language in this release: `EN` and `ENText` are reserved source fields. Only PL and FR have been tested in-game. Leading and trailing whitespace is removed and the code is converted to uppercase.

The script does not automatically translate content. All translations must be supplied through dictionaries.

## 4. Language Selection and Dictionary Loading

The configured language determines three elements of the localization process:

- The dictionary filename suffix.
- The translated name or value field.
- The translated text field for books and magic effects.

For example:

| Configuration | Dictionary suffix | Translation field | Text field |
|---|---|---|---|
| `targetLanguage = 'PL'` | `_PL.yaml` | `PL` | `PLText` |
| `targetLanguage = 'FR'` | `_FR.yaml` | `FR` | `FRText` |
| `targetLanguage = 'DE'` | `_DE.yaml` | `DE` | `DEText` |

The original English fields remain unchanged regardless of the selected target language:

- `EN` – original English name or value.
- `ENText` – original English book contents or magic effect description.

### Example directory

```text
dictionaries/
+¦¦ Morrowind_PL.yaml
+¦¦ Tribunal_PL.yaml
+¦¦ Bloodmoon_PL.yaml
+¦¦ Morrowind_FR.yaml
+¦¦ Bloodmoon_FR.yaml
+¦¦ Morrowind_DE.yaml
L¦¦ ExampleMod_PL.yaml
```

With the following configuration:

```lua
targetLanguage = 'FR',
```

Only these dictionaries will be selected for loading:

```text
Morrowind_FR.yaml
Bloodmoon_FR.yaml
```

Dictionaries for other languages are ignored.

All dictionaries matching the selected language are considered for loading, regardless of whether their associated plugins are active.

However, only dictionaries associated with active plugins can provide exact ID translations. Dictionaries associated with inactive plugins can contribute to the global English fallback index.

GMST records are excluded from English fallback matching.

For more information, see [Translation Logic](TRANSLATION_LOGIC.md).

## 5. Changing the Target Language

To change the localization language:

1. Close OpenMW.
2. Open `config.lua` using a text editor.
3. Change the `targetLanguage` value.
4. Save the configuration file.
5. Make sure that compatible dictionaries for the selected language are available.
6. Launch OpenMW again.

For example, to switch from Polish to French:

```lua
return {
    targetLanguage = 'FR',
}
```

To switch to German:

```lua
return {
    targetLanguage = 'DE',
}
```

There is no need to remove dictionaries for previously selected languages.

Changing the target language does not modify the original game files or the translation dictionaries.

A game restart is required for configuration changes to take effect.

## 6. Invalid Configuration

The target language must be provided as a valid two-letter string.

Valid examples:

```lua
targetLanguage = 'PL',
targetLanguage = 'FR',
targetLanguage = 'DE',
```

Invalid examples:

```lua
targetLanguage = 'Polish',
targetLanguage = 'PL-PL',
targetLanguage = 'ENG',
targetLanguage = '',
targetLanguage = 123,
```

These examples are individual setting values and should not be combined into a single configuration.

An invalid target language prevents normal localization initialization.

Check the OpenMW log for configuration-related error messages.

The configuration file must also follow valid Lua syntax.

## 7. Current Configuration Limitations

Version 0.1.0 ALPHA supports one target language at a time.

The following options are not currently available:

- Automatic target language detection.
- Multiple target languages used simultaneously.
- A secondary target language for missing translations.
- Enabling or disabling English fallback through the configuration file.
- Per-record-type localization settings.
- Per-plugin localization settings.
- Configurable logging levels.
- In-game configuration menus.
- Dynamic language switching without restarting the game.

The current translation rules, matching priorities and validation mechanisms are defined internally by the script.

Additional configuration options may be introduced in future versions.

## 8. Configuration and Game Language

The `targetLanguage` setting controls OpenMW Localization Script only.

It does not automatically change OpenMW's own language settings, font configuration or other engine-level localization options.

The selected target language must be supported by the fonts and character rendering configuration used by OpenMW.

Translation dictionaries must be encoded in UTF-8.

## 9. Verifying the Configuration

After launching OpenMW, check `openmw.log` for the following messages:

```text
[OpenMW Localization Script] Starting...
[OpenMW Localization Script] Version: 0.1.0 ALPHA
[OpenMW Localization Script] Target language: FR
```

The reported target language should correspond to the value defined in `config.lua`.

The subsequent dictionary loading messages should refer only to dictionaries matching the selected language.

If the expected dictionaries are not loaded, verify:

- The configured language code.
- The dictionary filename suffix.
- The dictionary directory location.
- The dictionary format and encoding.

For additional assistance, see the [Troubleshooting Guide](TROUBLESHOOTING.md).

---

[Back to README](../README.md) | [Installation Guide](INSTALLATION.md) | [Dictionary Format](DICTIONARY_FORMAT.md)
