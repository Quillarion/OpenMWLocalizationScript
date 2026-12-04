# Installation Guide

[Back to README](../README.md)

## 1. Requirements

Before installing OpenMW Localization Script, make sure you have:

- A working OpenMW installation.
- OpenMW 0.51.0 (the version used for development and testing).
- The OpenMW Localization Script package.
- At least one compatible translation dictionary for your preferred language.

Compatibility with other OpenMW versions has not yet been officially verified.

The script uses the official OpenMW Lua API. No custom OpenMW build, external executable or modified game engine is required.

## 2. Installing the Script

### Step 1 – Extract the archive

Extract the OpenMW Localization Script archive into a directory of your choice.

It is recommended to keep the script in a separate mod directory rather than copying its files directly into the original Morrowind installation.

Example:

```text
D:/OpenMW/Mods/OpenMWLocalizationScript/
```

The extracted package should contain the following structure:

```text
OpenMWLocalizationScript/
L¦¦ Data Files/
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

Do not rename the script directory or individual Lua files.

### Step 2 – Register the data directory

Open the OpenMW Launcher and add the `Data Files` directory from the extracted package to your OpenMW data directories.

Alternatively, you can register the directory manually by adding the following line to your `openmw.cfg` file:

```ini
data="D:/OpenMW/Mods/OpenMWLocalizationScript/Data Files"
```

Replace the example path with the actual location of your installation.

The registered data directory must directly contain the `OpenMWLocalizationScript.omwscripts` file and the `scripts` directory.

### Step 3 – Enable the script

Open the OpenMW Launcher and locate the following content file:

```text
OpenMWLocalizationScript.omwscripts
```

Enable it in your active content list.

If you are configuring OpenMW manually, add the following line to `openmw.cfg`:

```ini
content=OpenMWLocalizationScript.omwscripts
```

Make sure that the content file is enabled only once.

## 3. Installing Translation Dictionaries

Translation dictionaries must be placed in:

```text
scripts/OpenMWLocalizationScript/dictionaries/
```

Each dictionary must follow the required filename convention:

```text
PluginName_LANGUAGE.yaml
```

For example:

```text
Morrowind_PL.yaml
Tribunal_PL.yaml
Bloodmoon_PL.yaml
Morrowind_FR.yaml
ExampleMod_DE.yaml
```

The plugin name must correspond to the original content filename without its extension.

Examples:

| Original content file | Translation dictionary |
|---|---|
| Morrowind.esm | Morrowind_PL.yaml |
| Tribunal.esm | Tribunal_PL.yaml |
| Bloodmoon.esm | Bloodmoon_PL.yaml |
| ExampleMod.esp | ExampleMod_PL.yaml |
| ExampleMod.omwaddon | ExampleMod_PL.yaml |

All dictionaries must be encoded in UTF-8.

Dictionaries for different languages can coexist in the same directory. Only dictionaries matching the configured target language will be loaded.

Dictionaries associated with inactive plugins do not need to be removed. They may still provide global English fallback translations.

For more information about dictionary structure and requirements, see the [Dictionary Format](DICTIONARY_FORMAT.md) documentation.

## 4. Selecting the Target Language

Open the following file using a text editor:

```text
scripts/OpenMWLocalizationScript/config.lua
```

Locate the `targetLanguage` setting:

```lua
return {
    -- Target language code.
    -- Examples: PL, FR, DE, ES, IT, RU.
    targetLanguage = 'PL',
}
```

Replace `PL` with the desired two-letter language code.

Examples:

| Language | Code |
|---|---|
| Polish | PL |
| French | FR |
| German | DE |
| Spanish | ES |
| Italian | IT |
| Russian | RU |

The selected language code must correspond to the language suffix used in the dictionary filenames and the translation fields inside those dictionaries.

Save the configuration file before launching the game.

Changing the target language does not require reinstalling the script or removing dictionaries for other languages.

For additional information, see the [Configuration Guide](CONFIGURATION.md).

## 5. Launching the Game

Start OpenMW normally.

OpenMW Localization Script automatically loads the selected dictionaries and applies translations during content initialization.

No additional in-game actions are required.

Translations are applied without modifying the original ESM, ESP or OMWADDON files.

## 6. Verifying the Installation

After launching the game, check the OpenMW log file (`openmw.log`).

A successful script initialization should contain messages similar to the following:

```text
[OpenMW Localization Script] Starting...
[OpenMW Localization Script] Version: 0.1.0 ALPHA
[OpenMW Localization Script] Target language: PL
[OpenMW Localization Script] Loading dictionary: ...
```

The script will then report dictionary statistics, fallback index statistics and record translation statistics.

Example:

```text
--- Dictionary statistics ---
Total dictionaries: 2
Loaded dictionaries: 2; active: 2; inactive: 0
Failed dictionaries: 0
Total entries: 1897
Valid entries: 1897; active: 1897; inactive: 0
Invalid entries: 0
```

The translation summary may look similar to this:

```text
Total changed records: 2050
Exact ID translations: 1896
EN fallback translations: 154
Unresolved active entries: 0
Statistics validation: OK
Finished.
```

The actual values depend on your installed content, active plugins and available translation dictionaries.

`Statistics validation: OK` confirms that the internal translation statistics are consistent. It does not guarantee that every translation is linguistically correct or that all game content has been localized.

To complete the installation check, verify that translated content appears correctly in the game.

If the script fails to initialize or translations do not appear, see the [Troubleshooting Guide](TROUBLESHOOTING.md).

## 7. Updating the Script

When updating OpenMW Localization Script to a newer version:

1. Close OpenMW.
2. Back up your existing translation dictionaries and configuration file.
3. Replace the script files with those provided in the new release.
4. Review the release notes for changes to the configuration or dictionary format.
5. Restore your dictionaries and reapply your configuration settings if necessary.
6. Launch OpenMW and verify the log.

Do not overwrite your custom translation dictionaries unless you intend to replace them.

Always check the [Changelog](../CHANGELOG.md) before updating.

## 8. Updating Translation Dictionaries

Translation dictionaries can be updated independently of the core localization script, provided they remain compatible with the installed script version.

To update a dictionary:

1. Close OpenMW.
2. Replace or edit the corresponding YAML file.
3. Save the file using UTF-8 encoding.
4. Launch OpenMW again.

The updated translations will be loaded automatically during the next content initialization.

A game restart is required after modifying dictionaries or changing the target language.

## 9. Uninstalling the Script

To uninstall OpenMW Localization Script:

1. Close OpenMW.
2. Disable `OpenMWLocalizationScript.omwscripts` in the OpenMW Launcher.
3. Remove the script's data directory from the OpenMW configuration if it was registered separately.
4. Optionally, delete the extracted script directory.

Back up any custom translation dictionaries before deleting the directory.

Because OpenMW Localization Script does not directly modify the original game or mod files, no restoration of those files is required.

The script will no longer apply translations during subsequent game launches.

### Loading Existing Saves After Uninstallation

When loading a saved game after uninstalling OpenMW Localization Script, OpenMW may display a warning indicating that `OpenMWLocalizationScript.omwscripts` is missing from the active content files.

This is expected behavior when the active content file list differs from the one used when the game was saved.

During uninstallation testing, confirming the warning allowed the saved game to load normally, and localized names returned to their original values.

As a general precaution, backing up your saved games before changing your active content files is recommended.

## 10. Compatibility Notes

OpenMW Localization Script is currently in the ALPHA development stage.

- The script has been developed and tested using OpenMW 0.51.0.
- It requires the official OpenMW Lua API.
- It is not designed for the original Morrowind executable.
- Compatibility with other scripts that modify the same record fields has not been comprehensively tested.
- Translation coverage depends on the available dictionaries and supported record types.

For information about currently supported content, see [Supported Records](SUPPORTED_RECORDS.md).

---

[Back to README](../README.md) | [Configuration Guide](CONFIGURATION.md)
