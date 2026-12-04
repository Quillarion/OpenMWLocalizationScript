-- OpenMW Localization Script
-- Copyright (c) 2026 Quillarion
-- SPDX-License-Identifier: MIT
-- See LICENSE for details.

local core = require('openmw.core')
local markup = require('openmw.markup')
local vfs = require('openmw.vfs')
local fallback = require('scripts.OpenMWLocalizationScript.fallback_utils')
local DIR = 'scripts/OpenMWLocalizationScript/dictionaries/'
local PREFIX = '[OpenMW Localization Script] '
local function log(s) print(PREFIX .. s) end
local function trim(s) return (s:gsub('^%s+', ''):gsub('%s+$', '')) end

local function findActivePlugin(base)
    local candidates = {}
    for _, ext in ipairs({'.esm', '.esp', '.omwaddon'}) do
        local name = base .. ext
        if core.contentFiles.has(name) then
            local index = core.contentFiles.indexOf(name)
            if index ~= nil then candidates[#candidates+1] = {name=name, index=index} end
        end
    end
    if #candidates == 1 then return candidates[1] end
    if #candidates > 1 then return nil, 'ambiguous' end
    return nil, 'inactive'
end

local function addGlobal(index, kind, tr, stats)
    local key = fallback.key(kind, tr.EN, tr.ENText)
    if key == nil then
        stats.fallbackExcludedEntries = stats.fallbackExcludedEntries + 1
        if kind == 'GMST' then stats.excludedGMST = stats.excludedGMST + 1
        else stats.excludedMissingENText = stats.excludedMissingENText + 1 end
        return
    end
    index[kind] = index[kind] or {}
    local group = index[kind][key]
    local source = {ID=tr.ID, source=tr.source}
    if not group then
        group = {name=tr.EN, originalText=tr.ENText, conflict=false, variants={}}
        index[kind][key] = group
        stats.uniqueENGroups = stats.uniqueENGroups + 1
        stats.availableFallbacks = stats.availableFallbacks + 1
    end
    for _, variant in ipairs(group.variants) do
        if variant.value == tr.value and (not fallback.requiresText(kind) or variant.text == tr.text) then
            variant.sources[#variant.sources+1] = source
            stats.mergedDuplicates = stats.mergedDuplicates + 1
            return
        end
    end
    group.variants[#group.variants+1] = {value=tr.value, text=tr.text, sources={source}}
    stats.uniqueTranslations = stats.uniqueTranslations + 1
    if #group.variants > 1 and not group.conflict then
        group.conflict = true
        stats.conflictingENGroups = stats.conflictingENGroups + 1
        stats.availableFallbacks = stats.availableFallbacks - 1
    end
end

local function addActive(index, kind, tr, stats)
    index[kind] = index[kind] or {}
    local previous = index[kind][tr.ID]
    if previous then
        stats.overridden = stats.overridden + 1
        log(string.format('Override: %s / %s (%s -> %s)', kind, tr.ID, previous.source, tr.source))
    else stats.activeIDEntries = stats.activeIDEntries + 1 end
    index[kind][tr.ID] = tr
end

local function readDictionary(dict, language, active, global, stats)
    local ok, entries = pcall(markup.loadYaml, dict.path)
    if not ok or type(entries) ~= 'table' then
        stats.failedDictionaries = stats.failedDictionaries + 1
        log(string.format('%s: %s (%s)', ok and 'Invalid dictionary structure' or 'YAML error', dict.path, tostring(entries)))
        return
    end
    stats.dictionaries = stats.dictionaries + 1
    if dict.active then stats.activeDictionaries = stats.activeDictionaries + 1
    else stats.inactiveDictionaries = stats.inactiveDictionaries + 1 end
    for entryIndex, entry in ipairs(entries) do
        local kind, id, en, value, enText, translatedText
        if type(entry) == 'table' then
            kind, id, en = entry.Type, entry.ID, entry.EN
            value, enText, translatedText = entry[language], entry.ENText, entry[language .. 'Text']
        end
        local reason
        if type(entry) ~= 'table' then
            reason = 'Invalid entry type (expected mapping)'
        else
            for _, field in ipairs({'Type', 'ID', 'EN', language}) do
                local fieldValue = entry[field]
                if fieldValue == nil then
                    reason = 'Missing required field: ' .. field
                elseif type(fieldValue) ~= 'string' then
                    reason = 'Invalid field type: ' .. field .. ' (expected string)'
                elseif trim(fieldValue) == '' then
                    reason = 'Empty required field: ' .. field
                end
                if reason then break end
            end
            if not reason then
                kind, id, en, value = trim(kind), trim(id), trim(en), trim(value)
                local textField = language .. 'Text'
                if enText ~= nil and type(enText) ~= 'string' then
                    reason = 'Invalid field type: ENText (expected string)'
                elseif translatedText ~= nil and type(translatedText) ~= 'string' then
                    reason = 'Invalid field type: ' .. textField .. ' (expected string)'
                elseif fallback.requiresText(kind) and translatedText == nil then
                    reason = 'Missing required field: ' .. textField
                end
            end
        end
        if not reason then
            local tr = {ID=id, EN=en, ENText=enText, value=value, text=translatedText, source=dict.pluginName}
            addGlobal(global, kind, tr, stats)
            if dict.active then
                addActive(active, kind, tr, stats)
                stats.activeEntries = stats.activeEntries + 1
            else stats.inactiveEntries = stats.inactiveEntries + 1 end
            stats.entries = stats.entries + 1
        else
            stats.invalidEntries = stats.invalidEntries + 1
            log(string.format('Invalid entry #%d: %s / %s (%s); reason: %s',
                entryIndex, tostring(kind), tostring(id), dict.path, reason))
        end
    end
end

local function loadAll(config)
    local active, global = {}, {}
    local stats = {dictionaries=0, activeDictionaries=0, inactiveDictionaries=0, failedDictionaries=0,
        entries=0, activeEntries=0, inactiveEntries=0, invalidEntries=0, activeIDEntries=0, overridden=0,
        uniqueENGroups=0, uniqueTranslations=0, mergedDuplicates=0, conflictingENGroups=0, availableFallbacks=0,
        fallbackExcludedEntries=0, excludedGMST=0, excludedMissingENText=0}
    local result = {activeById=active, globalByEN=global}
    local language = type(config)=='table' and config.targetLanguage or nil
    if type(language)~='string' then log('ERROR: targetLanguage must be a string.'); return result, stats end
    language = trim(language):upper()
    if not language:match('^[A-Z][A-Z]$') then log('ERROR: Invalid target language: '..language); return result, stats end
    local dictionaries = {}
    for path in vfs.pathsWithPrefix(DIR) do
        path = path:gsub('\\', '/')
        local filename = path:match('([^/]+)$')
        local base, code
        if filename then base, code = filename:match('^(.+)_([A-Za-z][A-Za-z])%.yaml$') end
        if base and code:upper()==language then
            local plugin, reason = findActivePlugin(base:lower())
            local dict = {path=path, pluginName=base, active=false}
            if plugin then dict.active=true; dict.pluginName=plugin.name; dict.index=plugin.index
            elseif reason=='ambiguous' then log('Ambiguous plugin name: '..base); dict.pluginName=base..' (ambiguous)' end
            dictionaries[#dictionaries+1] = dict
        end
    end
    table.sort(dictionaries, function(a,b)
        if a.active~=b.active then return a.active end
        if a.active and a.index~=b.index then return a.index<b.index end
        return a.path<b.path
    end)
    for _, dict in ipairs(dictionaries) do
        log(string.format('Loading dictionary: %s (%s)', dict.path, dict.active and 'active' or 'inactive'))
        readDictionary(dict, language, active, global, stats)
    end
    return result, stats
end
return {loadAll=loadAll}
