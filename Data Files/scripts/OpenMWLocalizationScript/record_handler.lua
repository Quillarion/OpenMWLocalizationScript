-- OpenMW Localization Script
-- Copyright (c) 2026 Quillarion
-- SPDX-License-Identifier: MIT
-- See LICENSE for details.

local content = require('openmw.content')
local fallback = require('scripts.OpenMWLocalizationScript.fallback_utils')
local PREFIX = '[OpenMW Localization Script] '
local function log(s) print(PREFIX .. s) end
local collections = {
    Potion=content.potions.records, Ingredient=content.ingredients.records,
    Miscellaneous=content.miscs.records, Book=content.books.records,
    Spell=content.spells.records, Light=content.lights.records,
    Door=content.doors.records, Activator=content.activators.records,
    Probe=content.probes.records, MagicEffect=content.magicEffects.records,
}
local function normalize(id) return tostring(id):lower() end
local function sortedJoin(values) table.sort(values); return table.concat(values, ', ') end
local function sourceIds(group)
    local ids, seen = {}, {}
    for _, variant in ipairs(group.variants) do
        for _, source in ipairs(variant.sources) do
            if not seen[source.ID] then seen[source.ID]=true; ids[#ids+1]=source.ID end
        end
    end
    return sortedJoin(ids)
end
local function variantSources(variant)
    local sources={}
    for _, s in ipairs(variant.sources) do sources[#sources+1]=string.format('%s (%s)', s.ID,s.source) end
    return sortedJoin(sources)
end
local function logConflict(kind, group, ids)
    log(string.format('EN conflict: %s / "%s"; fallback disabled', kind, group.name))
    local nameDiff, textDiff = false, false
    for i, variant in ipairs(group.variants) do
        log(string.format('  Variant %d: "%s"; sources: %s', i, variant.value, variantSources(variant)))
        if variant.value~=group.variants[1].value then nameDiff=true end
        if fallback.requiresText(kind) and variant.text~=group.variants[1].text then textDiff=true end
    end
    if fallback.requiresText(kind) then
        log('  Conflict reason: '..(nameDiff and textDiff and 'different translated name and text' or textDiff and 'different translated text' or 'different translated name'))
    end
    log('  Blocked IDs: '..sortedJoin(ids))
end
local function applyTranslation(kind, records, id, record, tr, stats)
    if kind=='GMST' then records[id]=tr.value
    else
        record.name=tr.value
        if kind=='Book' then record.text=tr.text
        elseif kind=='MagicEffect' then record.description=tr.text end
    end
    stats.changed=stats.changed+1
    stats.changedByType[kind]=stats.changedByType[kind]+1
end
local function processType(kind, active, global, records, stats)
    local processed, missing, matches, blocked, resolved = {}, {}, {}, {}, {}
    stats.changedByType[kind]=0
    for id,tr in pairs(active) do
        local record=records[id]
        if record~=nil then
            local actualId=kind=='GMST' and id or record.id
            applyTranslation(kind,records,id,record,tr,stats)
            processed[normalize(actualId)]=true
            stats.exactApplied=stats.exactApplied+1
        else missing[id]=tr; stats.missing=stats.missing+1 end
    end
    if kind~='GMST' and next(global)~=nil then
        -- Collect matches before changing any fallback record.
        for _,record in pairs(records) do
            local id=record.id
            if id~=nil and not processed[normalize(id)] then
                local originalText
                if kind=='Book' then originalText=record.text
                elseif kind=='MagicEffect' then originalText=record.description end
                local key=fallback.key(kind,record.name,originalText)
                local group=key and global[key]
                if group then
                    if group.conflict then
                        blocked[key]=blocked[key] or {}
                        blocked[key][#blocked[key]+1]=tostring(id)
                    else
                        matches[key]=matches[key] or {}
                        matches[key][#matches[key]+1]={id=id,record=record}
                    end
                end
            end
        end
        for key,list in pairs(matches) do
            local group,ids=global[key],{}
            for _,match in ipairs(list) do
                local id=normalize(match.id)
                if not processed[id] then
                    applyTranslation(kind,records,match.id,match.record,group.variants[1],stats)
                    processed[id]=true
                    stats.fallbackApplied=stats.fallbackApplied+1
                    ids[#ids+1]=tostring(match.id)
                end
            end
            if #ids>0 then
                resolved[key]=true
                stats.fallbackGroups=stats.fallbackGroups+1
                log(string.format('EN fallback: %s / "%s"; dictionary IDs: %s; matched IDs: %s',kind,group.name,sourceIds(group),sortedJoin(ids)))
            end
        end
        for key,ids in pairs(blocked) do
            stats.conflicts=stats.conflicts+1
            stats.blockedRecords=stats.blockedRecords+#ids
            logConflict(kind,global[key],ids)
        end
    end
    for id,tr in pairs(missing) do
        local key=fallback.key(kind,tr.EN,tr.ENText)
        if key and resolved[key] then stats.resolvedByFallback=stats.resolvedByFallback+1
        else
            stats.unresolved=stats.unresolved+1
            local reason='no matching record'
            if kind=='GMST' then reason='EN fallback disabled for GMST'
            elseif not key then reason='missing ENText; fallback disabled'
            elseif global[key] and global[key].conflict then reason='EN conflict'
            elseif fallback.requiresText(kind) then reason='no matching record with identical EN and ENText' end
            log(string.format('Unresolved: %s / %s; EN: "%s"; reason: %s',kind,id,tr.EN,reason))
        end
    end
end
local function apply(translations)
    local stats={changed=0,changedByType={},exactApplied=0,missing=0,fallbackApplied=0,fallbackGroups=0,
        resolvedByFallback=0,unresolved=0,unsupported=0,conflicts=0,blockedRecords=0}
    local active,global=translations.activeById,translations.globalByEN
    local kinds,seen={},{}
    for _,index in ipairs({active,global}) do
        for kind in pairs(index) do if not seen[kind] then seen[kind]=true; kinds[#kinds+1]=kind end end
    end
    table.sort(kinds)
    for _,kind in ipairs(kinds) do
        local records=kind=='GMST' and content.gameSettings.records or collections[kind]
        if records then processType(kind,active[kind] or {},global[kind] or {},records,stats)
        else
            local count=0
            for _,group in pairs(global[kind] or {}) do
                for _,variant in ipairs(group.variants) do count=count+#variant.sources end
            end
            stats.unsupported=stats.unsupported+count
            log(string.format('Unsupported type: %s; entries: %d',kind,count))
        end
    end
    return stats
end
return {apply=apply}
