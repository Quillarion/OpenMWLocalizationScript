-- OpenMW Localization Script
-- Copyright (c) 2026 Quillarion
-- SPDX-License-Identifier: MIT
-- See LICENSE for details.

local config = require('scripts.OpenMWLocalizationScript.config')
local loader = require('scripts.OpenMWLocalizationScript.dictionary_loader')
local handler = require('scripts.OpenMWLocalizationScript.record_handler')
local VERSION = '0.1.0 ALPHA'
local function log(s) print('[OpenMW Localization Script] '..s) end
local function logDictionaryStats(s)
    log('--- Dictionary statistics ---')
    log('Total dictionaries: ' .. (s.dictionaries + s.failedDictionaries))
    log(string.format('Loaded dictionaries: %d; active: %d; inactive: %d',
        s.dictionaries, s.activeDictionaries, s.inactiveDictionaries))
    log('Failed dictionaries: ' .. s.failedDictionaries)
    log('Total entries: ' .. (s.entries + s.invalidEntries))
    log(string.format('Valid entries: %d; active: %d; inactive: %d',
        s.entries, s.activeEntries, s.inactiveEntries))
    log('Invalid entries: ' .. s.invalidEntries)
    log(string.format('Unique active ID entries: %d; overridden: %d',s.activeIDEntries,s.overridden))
    log('--- Global EN index statistics ---')
    log('Entries excluded from EN fallback: '..s.fallbackExcludedEntries)
    log('  GMST: '..s.excludedGMST)
    log('  Missing ENText: '..s.excludedMissingENText)
    log('Unique EN groups: '..s.uniqueENGroups)
    log('Unique translation variants: '..s.uniqueTranslations)
    log('Merged duplicates: '..s.mergedDuplicates)
    log('Conflicting EN groups: '..s.conflictingENGroups)
    log('Available fallback translations: '..s.availableFallbacks)
    local eligible=s.entries-s.fallbackExcludedEntries
    log(string.format('Translation variant reduction: %.2f%%',eligible>0 and s.mergedDuplicates/eligible*100 or 0))
end
local function logRecordStats(s)
    log('--- Record translation statistics ---')
    log('Changed records by type:')
    local kinds={}
    for kind in pairs(s.changedByType) do kinds[#kinds+1]=kind end
    table.sort(kinds)
    for _,kind in ipairs(kinds) do log('  '..kind..': '..s.changedByType[kind]) end
    for _,item in ipairs({
        {'Total changed records',s.changed}, {'Exact ID translations',s.exactApplied},
        {'EN fallback translations',s.fallbackApplied}, {'Used EN fallback groups',s.fallbackGroups},
        {'Exact ID misses',s.missing}, {'Missing ID entries resolved by fallback',s.resolvedByFallback},
        {'Unresolved active entries',s.unresolved}, {'Blocking EN conflicts',s.conflicts},
        {'Records blocked by EN conflicts',s.blockedRecords}, {'Unsupported entries',s.unsupported},
    }) do log(item[1]..': '..item[2]) end
end
local function validate(d,r)
    local valid=true
    local function check(condition,message)
        if not condition then valid=false; log('WARNING: Statistics mismatch: '..message) end
    end
    check(d.dictionaries==d.activeDictionaries+d.inactiveDictionaries,'dictionary count')
    check(d.entries==d.uniqueTranslations+d.mergedDuplicates+d.fallbackExcludedEntries,'translation deduplication')
    check(d.fallbackExcludedEntries==d.excludedGMST+d.excludedMissingENText,'fallback exclusion count')
    check(d.uniqueENGroups==d.availableFallbacks+d.conflictingENGroups,'EN group count')
    check(d.entries==d.activeEntries+d.inactiveEntries,'dictionary entry count')
    check(d.activeEntries==d.activeIDEntries+d.overridden,'active ID entry count')
    check(r.changed==r.exactApplied+r.fallbackApplied,'translated record count')
    check(r.missing==r.resolvedByFallback+r.unresolved,'missing ID entry count')
    log('Statistics validation: '..(valid and 'OK' or 'FAILED'))
end
local function applyTranslations()
    log('Starting...'); log('Version: '..VERSION)
    if type(config.targetLanguage)~='string' then log('ERROR: targetLanguage must be a string.'); return end
    local language=config.targetLanguage:gsub('^%s+',''):gsub('%s+$',''):upper()
    if not language:match('^[A-Z][A-Z]$') then log('ERROR: Invalid target language: '..language); return end
    log('Target language: '..language)
    local translations,d=loader.loadAll(config)
    local r=handler.apply(translations)
    logDictionaryStats(d); logRecordStats(r); validate(d,r)
    log('Finished.')
end
return {engineHandlers={onContentFilesLoaded=applyTranslations}}
