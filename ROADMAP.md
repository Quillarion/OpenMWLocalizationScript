# Development Roadmap

[Back to README](README.md)

## 1. Project Vision

*A universal, community-driven localization system for OpenMW.*

The long-term objective of OpenMW Localization Script is to provide a comprehensive, language-independent localization system for game content supported by OpenMW.

The project aims to make localization possible without directly modifying original game or mod files, while providing a consistent and maintainable translation format.

The final objective is not limited to item names or individual record types. It includes all localizable game content, including character names, world locations, dialogue, journal entries and other textual content.

Development will continue alongside the evolution of the official OpenMW Lua API.

## 2. Core Development Principles

The following principles guide the development of OpenMW Localization Script:

- Comprehensive localization coverage.
- Language independence.
- Compatibility with official OpenMW releases.
- Non-destructive runtime localization.
- Translation accuracy over automatic coverage.
- Independent translation dictionaries.
- Predictable translation matching.
- Transparent conflict detection.
- Detailed diagnostics.
- Modular and maintainable architecture.
- Community-driven translation development.
- Backward compatibility whenever reasonably possible.

New functionality should not compromise the reliability of existing translation mechanisms.

## 3. Versioning Strategy

OpenMW Localization Script uses its own version numbering, independent of OpenMW engine versions.

The current version is:

**0.1.0 ALPHA**

The long-term target version is:

**1.0.0**

Version 1.0.0 is intended to represent comprehensive localization coverage of game content supported by OpenMW.

The project will remain in pre-1.0 development while major localization categories remain unsupported.

### Development Stages

| Stage | Primary objective |
|---|---|
| ALPHA | Establish the localization architecture and progressively expand supported functionality. |
| BETA | Validate comprehensive localization coverage, compatibility and reliability. |
| Release Candidate | Final stabilization, documentation and release preparation. |
| 1.0.0 | First stable release providing comprehensive localization coverage. |
| Post-1.0 | Maintenance, compatibility updates and additional improvements. |

Intermediate version numbers will be assigned according to implemented functionality.

Specific features are not assigned to fixed future version numbers until their technical feasibility has been established.

## 4. Version 0.1.0 ALPHA – Core Localization System

**Status: Implementation completed; release preparation in progress.**

**Tested OpenMW version: 0.51.0**

Version 0.1.0 ALPHA establishes the technical foundation of the project.

### 4.1. Core Architecture

- [x] Modular Lua script architecture.
- [x] Dedicated configuration file.
- [x] Language-independent translation system.
- [x] External YAML dictionaries.
- [x] Plugin-specific dictionary association.
- [x] Support for ESM, ESP and OMWADDON content files.
- [x] Automatic dictionary discovery.
- [x] Target language selection.
- [x] Runtime translation application.
- [x] Separation of localization from original content files.

### 4.2. Translation Matching

- [x] Exact record ID matching.
- [x] Global English fallback matching.
- [x] Record type isolation.
- [x] Active plugin load order handling.
- [x] Active and inactive dictionary separation.
- [x] English fallback using inactive dictionaries.
- [x] Exact ID translation priority.
- [x] Translation deduplication.
- [x] Fallback conflict detection.
- [x] Automatic disabling of conflicting fallback groups.
- [x] Independent ID and fallback indexes.
- [x] GMST exclusion from English fallback.
- [x] Strict original text matching for books and magic effects.
- [x] CRLF-to-LF normalization for original text fallback keys.
- [x] Support for explicitly empty text fields.

### 4.3. Supported Record Types

- [x] Activator.
- [x] Book.
- [x] Door.
- [x] GMST.
- [x] Ingredient.
- [x] Light.
- [x] MagicEffect.
- [x] Miscellaneous.
- [x] Potion.
- [x] Probe.
- [x] Spell.

### 4.4. Validation and Diagnostics

- [x] Dictionary entry validation.
- [x] Required field validation.
- [x] Field data type validation.
- [x] YAML parsing error handling.
- [x] Invalid entry reporting.
- [x] Detailed validation error messages.
- [x] ID override reporting.
- [x] English fallback reporting.
- [x] Translation source tracking.
- [x] Conflict variant reporting.
- [x] Blocked record reporting.
- [x] Unresolved active entry reporting.
- [x] Unsupported entry reporting.
- [x] Dictionary loading statistics.
- [x] Fallback index statistics.
- [x] Translation application statistics.
- [x] Internal statistics validation.

### 4.5. Testing

- [x] Initial supported record implementation tests.
- [x] 21 planned functional tests.
- [x] 4 final regression tests.
- [x] Polish dictionary verification.
- [x] French dictionary verification.
- [x] Active and inactive dictionary isolation tests.
- [x] Plugin load order override tests.
- [x] Translation conflict tests.
- [x] Book and magic effect text matching tests.
- [x] Empty text tests.
- [x] Invalid dictionary entry tests.
- [x] YAML parsing error recovery tests.

### 4.6. Release Preparation

- [x] Complete project documentation.
- [ ] Review documentation against the final implementation.
- [x] Select the project license.
- [x] Prepare example translation dictionaries.
- [x] Prepare the distribution package.
- [ ] Verify the final distribution package.
- [ ] Prepare the public project repository.
- [ ] Publish version 0.1.0 ALPHA.

The first public release will establish a foundation for further development and community feedback.

## 5. Future ALPHA Development – Expanded Record Support

**Status: Planned; dependent on OpenMW Lua API availability.**

The next major development objective is to expand the number of supported record types.

Previously unavailable record types will be reviewed whenever relevant OpenMW API changes become available.

### 5.1. Item and Object Records

The following record types were previously investigated or tested but could not be successfully localized using the tested OpenMW 0.51.0 API.

| Record type | Intended localization | Current status |
|---|---|---|
| Apparatus | Name | Tested – unavailable |
| Armor | Name | Tested – unavailable |
| Clothing | Name | Tested – unavailable |
| Container | Name | Tested – unavailable |
| Lockpick | Name | Tested – unavailable |
| Repair | Name | Tested – unavailable |
| Weapon | Name | Tested – unavailable |

Planned tasks:

- [ ] Review new OpenMW Lua API functionality.
- [ ] Retest previously unavailable record types.
- [ ] Implement newly available record handlers.
- [ ] Integrate new record types into existing translation indexes.
- [ ] Verify exact ID matching.
- [ ] Verify English fallback matching.
- [ ] Verify translation conflict handling.
- [ ] Perform in-game verification.
- [ ] Update documentation and dictionary examples.

Support for these record types will significantly expand localization coverage of inventory items and interactive objects.

### 5.2. Character and World Records

Future localization targets include:

| Record type | Intended localization |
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

Planned tasks:

- [ ] Investigate record accessibility.
- [ ] Investigate writable localization fields.
- [ ] Identify dependencies between related records.
- [ ] Define appropriate dictionary structures.
- [ ] Establish safe matching rules for each record type.
- [ ] Implement supported localization mechanisms.
- [ ] Verify localization in relevant game interfaces.
- [ ] Extend validation and diagnostic mechanisms where necessary.

The listed fields represent intended localization targets, not confirmed writable properties of the current API.

### 5.3. Additional Record Categories

Further record types and localizable fields will be identified through continued investigation of the Morrowind record format and OpenMW functionality.

Not every record type requires a dedicated localization handler.

For example, Enchantment records do not contain a separate localizable display name. Their associated magic effect names can be localized through the relevant MagicEffect and GMST records.

Future development will distinguish between directly localizable records, indirectly localizable content and records that do not contain translatable information.

## 6. Advanced Localization – Dialogue and Journal Content

**Status: Long-term objective; technical feasibility to be established.**

Dialogue and journal localization represent essential components of comprehensive game localization.

Unlike standard record names, dialogue and journal content may involve relationships between multiple records, identifiers, conditions and game systems.

### 6.1. Dialogue Localization

Intended localization targets:

- Dialogue topic names.
- Dialogue responses.
- Greetings.
- Persuasion responses.
- Other dialogue-related text.

Planned tasks:

- [ ] Investigate dialogue record accessibility.
- [ ] Investigate runtime modification of dialogue text.
- [ ] Identify reliable dialogue response identifiers.
- [ ] Investigate relationships between dialogue topics and responses.
- [ ] Define a suitable dictionary format.
- [ ] Establish safe translation matching rules.
- [ ] Preserve dialogue conditions and gameplay behavior.
- [ ] Investigate dialogue topic recognition and linking.
- [ ] Preserve game-controlled text placeholders.
- [ ] Verify translated dialogue in the game.

Dialogue localization must preserve the functionality of the original dialogue system.

Translating displayed text must not unintentionally modify dialogue conditions, quest progression or other gameplay logic.

### 6.2. Journal Localization

Intended localization targets:

- Quest names.
- Journal entries.
- Other journal-related textual content.

Planned tasks:

- [ ] Investigate journal record accessibility.
- [ ] Investigate runtime modification of journal text.
- [ ] Identify reliable journal entry identifiers.
- [ ] Define a suitable dictionary format.
- [ ] Preserve quest identifiers and progression.
- [ ] Verify journal localization in the game.

Journal localization must preserve the original quest structure and gameplay behavior.

### 6.3. Matching Strategy

The existing English fallback mechanism may not be suitable for every dialogue or journal record.

Future localization categories may require additional matching information or specialized matching rules.

Matching strategies will be designed according to the structure and behavior of each content category.

The existing principle of prioritizing translation accuracy over automatic coverage will remain unchanged.

## 7. Advanced Localization – Scripted and Embedded Text

**Status: Long-term research objective.**

Some localizable text may not be stored in conventional record name or description fields.

Potential localization targets include:

- Script-generated messages.
- Message box text.
- Message box button labels.
- Text embedded in original game scripts.
- Text embedded in mod scripts.
- Other dynamically displayed textual content.

Planned tasks:

- [ ] Identify relevant sources of scripted text.
- [ ] Investigate available OpenMW localization mechanisms.
- [ ] Determine whether runtime localization is technically possible.
- [ ] Identify safe methods of matching scripted text.
- [ ] Preserve original script behavior.
- [ ] Define appropriate translation structures where required.
- [ ] Implement and verify supported mechanisms.

Scripted text localization may require an approach different from standard record translation.

No specific implementation method is currently established.

## 8. Localization Tools and Dictionary Management

**Status: Planned as a separate development track.**

Creating and maintaining translation dictionaries manually is practical for small translation projects.

However, large-scale localization of Morrowind and extensive mod collections requires more efficient tools.

A separate localization tool is planned to simplify dictionary creation, editing and maintenance.

### 8.1. Dictionary Generation

The first tooling objective is to provide an efficient method of extracting original localizable content.

Planned functionality:

- [ ] Read supported Morrowind content files.
- [ ] Extract record types.
- [ ] Extract original record identifiers.
- [ ] Extract original English names and values.
- [ ] Extract book contents.
- [ ] Extract magic effect descriptions.
- [ ] Generate compatible YAML dictionary structures.
- [ ] Preserve original text formatting.
- [ ] Preserve significant whitespace.
- [ ] Select appropriate YAML multiline text syntax.
- [ ] Export dictionaries using UTF-8 encoding.
- [ ] Generate dictionaries for selected target languages.

Generated dictionaries should contain accurate source information and provide a reliable starting point for translators.

The dictionary generation tool must preserve the original English values required by the localization script's matching mechanisms.

### 8.2. Desktop Translation Application

A dedicated desktop application is a proposed long-term tooling objective.

Its intended purpose is to allow translators to create and maintain localization dictionaries without manually editing YAML files.

Potential functionality includes:

- [ ] Import Morrowind content files.
- [ ] Import existing localization dictionaries.
- [ ] Browse extracted records by type.
- [ ] Display original and translated values.
- [ ] Edit translated names and descriptions.
- [ ] Edit multiline book contents.
- [ ] Select a target language.
- [ ] Search and filter records.
- [ ] Identify untranslated entries.
- [ ] Validate dictionary fields.
- [ ] Detect duplicate entries.
- [ ] Detect potential English fallback conflicts.
- [ ] Display translation progress.
- [ ] Export compatible YAML dictionaries.

Additional functionality may be introduced according to translator requirements.

### 8.3. Translation Maintenance

Future tooling may also support maintenance of translations when original game or mod content changes.

Potential functionality includes:

- [ ] Compare different versions of content files.
- [ ] Identify newly added records.
- [ ] Identify removed records.
- [ ] Detect changed original names.
- [ ] Detect changed book contents and descriptions.
- [ ] Identify potentially outdated translations.
- [ ] Preserve existing translations where appropriate.
- [ ] Update dictionaries without losing completed translation work.

This functionality would help maintain translations for actively developed modifications.

### 8.4. Relationship Between the Script and Localization Tools

The runtime localization script and dictionary creation tools will remain separate components.

The runtime script must not require the desktop application or dictionary generation tool to function.

Translation dictionaries will remain the common exchange format between these components.

Translators will continue to be able to create and edit dictionaries manually.

The localization tools may follow their own development and release schedule.

Their completion is not a prerequisite for the runtime script to reach version 1.0.0.

## 9. Translation System Improvements

**Status: Potential future enhancements.**

The current translation architecture provides a foundation for additional improvements.

Possible areas of development include:

### 9.1. Configuration

- [ ] Investigate configurable English fallback behavior.
- [ ] Investigate per-record-type localization settings.
- [ ] Investigate per-dictionary localization settings.
- [ ] Investigate configurable logging levels.
- [ ] Investigate additional language configuration options.

### 9.2. Translation Validation

- [ ] Improve dictionary structure validation.
- [ ] Investigate detection of outdated source values.
- [ ] Improve diagnostics for missing translations.
- [ ] Improve conflict reporting where necessary.
- [ ] Investigate optional book formatting validation.

### 9.3. Translation Management

- [ ] Investigate explicit fallback exclusion options.
- [ ] Investigate additional matching rules for complex content categories.
- [ ] Improve handling of large translation collections.
- [ ] Investigate dictionary format versioning.
- [ ] Maintain backward compatibility where possible.

### 9.4. Performance

- [ ] Evaluate dictionary loading performance with large datasets.
- [ ] Evaluate fallback index memory usage.
- [ ] Evaluate translation application performance.
- [ ] Identify unnecessary processing.
- [ ] Optimize performance without weakening matching accuracy.

These items represent possible development directions rather than committed features.

Changes to existing matching behavior will be evaluated carefully to avoid introducing incorrect translations or unexpected compatibility problems.

## 10. Community and Translation Ecosystem

**Status: Planned ongoing development.**

OpenMW Localization Script is intended to support independent translation projects maintained by different language communities.

The core localization system should remain independent of any particular language or translation project.

### 10.1. Community Translation Dictionaries

Long-term objectives include:

- Encourage independently maintained language dictionaries.
- Support translations of the original game and expansions.
- Support translations of third-party modifications.
- Provide consistent dictionary format documentation.
- Encourage reusable and maintainable translation packages.
- Support collaboration between translators and mod authors.

The project does not require every translation dictionary to be maintained within the core script repository.

### 10.2. Community Contributions

Potential contributions include:

- New translation dictionaries.
- Dictionary corrections.
- Compatibility reports.
- Bug reports.
- Documentation improvements.
- Additional record support.
- Localization tool development.
- Testing with different languages and mod configurations.

Contribution procedures may be established as the project develops.

### 10.3. Language Independence

Polish and French have been verified during development.

Additional languages can use the same dictionary architecture.

The project will aim to support different languages without introducing language-specific logic into the core localization system unless technically necessary.

Character rendering and font support remain dependent on the OpenMW installation.

## 11. OpenMW Compatibility Strategy

The project is designed to work with the official OpenMW engine.

Development will prioritize functionality available through the official OpenMW Lua API.

The core project is not intended to depend on unofficial engine forks or custom OpenMW builds.

### 11.1. Monitoring OpenMW Development

Planned ongoing tasks:

- [ ] Monitor changes to the official OpenMW Lua API.
- [ ] Review new record access functionality.
- [ ] Review new writable record properties.
- [ ] Investigate newly introduced localization capabilities.
- [ ] Retest previously unavailable record types.
- [ ] Identify breaking API changes.
- [ ] Update the script when required.
- [ ] Maintain compatibility documentation.

### 11.2. Future OpenMW Versions

OpenMW 0.52.0 and subsequent releases will be evaluated for new localization opportunities.

No specific record type or localization feature is currently guaranteed to become available in a particular future OpenMW release.

New functionality will be implemented only after the required API behavior has been confirmed.

### 11.3. Compatibility Verification

When introducing support for a new OpenMW version:

- Verify script initialization.
- Verify dictionary loading.
- Verify existing record handlers.
- Verify exact ID matching.
- Verify English fallback matching.
- Verify conflict handling.
- Verify book and magic effect text localization.
- Perform regression testing.
- Update the documented compatibility information.

A newer OpenMW version should not automatically be classified as supported without verification.

## 12. BETA Development Stage

**Status: Future milestone.**

The BETA stage is intended to begin when the major localization categories have been implemented and comprehensive localization coverage has become technically achievable.

The primary focus will shift from expanding fundamental functionality to validating reliability, compatibility and completeness.

### Planned Objectives

- [ ] Complete implementation of major localization categories.
- [ ] Verify all implemented record handlers.
- [ ] Review remaining localization gaps.
- [ ] Test large translation dictionaries.
- [ ] Test extensive mod configurations.
- [ ] Expand language compatibility testing.
- [ ] Investigate compatibility with other runtime scripts.
- [ ] Improve performance where necessary.
- [ ] Resolve significant implementation defects.
- [ ] Review dictionary format stability.
- [ ] Review configuration stability.
- [ ] Complete and update documentation.

The BETA stage will not begin solely because a predetermined version number has been reached.

Its introduction will depend on the actual functionality and maturity of the project.

## 13. Release Candidate Stage

**Status: Future milestone.**

The Release Candidate stage will focus on final stabilization before version 1.0.0.

Planned objectives:

- [ ] Verify comprehensive localization coverage.
- [ ] Resolve known release-blocking defects.
- [ ] Complete final functional testing.
- [ ] Complete final regression testing.
- [ ] Verify installation and update procedures.
- [ ] Review compatibility requirements.
- [ ] Finalize the supported dictionary format.
- [ ] Finalize configuration documentation.
- [ ] Finalize troubleshooting documentation.
- [ ] Verify the final distribution package.
- [ ] Prepare stable release documentation.

New major functionality should generally be deferred during final release stabilization.

## 14. Version 1.0.0 – First Stable Release

**Status: Long-term target.**

Version 1.0.0 is intended to represent the achievement of the project's primary objective:

**Comprehensive localization of game content supported by OpenMW without directly modifying original game or mod files.**

### Release Criteria

- [ ] Comprehensive coverage of localizable record names.
- [ ] Comprehensive coverage of localizable record descriptions.
- [ ] Book and document localization.
- [ ] Character and world localization.
- [ ] Dialogue localization.
- [ ] Journal localization.
- [ ] Localization of other relevant textual content.
- [ ] Reliable runtime translation mechanisms.
- [ ] Stable language-independent dictionary format.
- [ ] Predictable translation matching.
- [ ] Reliable conflict handling.
- [ ] Detailed validation and diagnostics.
- [ ] Comprehensive documentation.
- [ ] Successful functional and regression testing.
- [ ] No known release-blocking defects.

The exact technical scope will be refined as OpenMW exposes additional localization capabilities.

Version 1.0.0 will not be declared solely because all record types accessible through a particular intermediate OpenMW release have been implemented.

The release must represent comprehensive localization coverage rather than merely the completion of the currently available API functionality.

## 15. Post-1.0 Development

Development will continue after the first stable release.

Potential objectives include:

- Compatibility updates for new OpenMW versions.
- Bug fixes.
- Performance improvements.
- Additional configuration options.
- Improved localization tools.
- Expanded diagnostic functionality.
- Community-requested improvements.
- Support for newly introduced OpenMW content features.
- Continued documentation maintenance.

Stable releases should prioritize reliability and compatibility with existing translation dictionaries.

## 16. Development Priorities

The general development order is:

1. Complete and publish the initial ALPHA release.
2. Monitor new OpenMW Lua API functionality.
3. Expand support for previously unavailable record types.
4. Implement additional character and world localization.
5. Investigate and implement dialogue and journal localization.
6. Investigate scripted and embedded text localization.
7. Develop supporting dictionary creation and maintenance tools in parallel.
8. Validate comprehensive localization coverage.
9. Enter the BETA development stage.
10. Prepare the Release Candidate.
11. Publish version 1.0.0.

This order represents development priorities rather than a fixed implementation sequence.

Independent features may be developed in parallel.

Features may be introduced earlier or later depending on technical feasibility and OpenMW API availability.

## 17. Roadmap Policy

This roadmap describes the intended direction of OpenMW Localization Script.

It is not a fixed release schedule.

Development priorities, implementation details and intermediate milestones may change according to:

- OpenMW Lua API development.
- Technical feasibility.
- Testing results.
- Compatibility requirements.
- Community feedback.
- Available development resources.

No fixed release dates are currently established.

Features will be marked as completed only after their implementation and relevant verification have been performed.

The roadmap will be updated as development progresses.

---

[Back to README](README.md) | [Supported Records](docs/SUPPORTED_RECORDS.md) | [Changelog](CHANGELOG.md)
