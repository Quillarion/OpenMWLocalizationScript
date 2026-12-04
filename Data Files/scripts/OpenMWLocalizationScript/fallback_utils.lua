-- OpenMW Localization Script
-- Copyright (c) 2026 Quillarion
-- SPDX-License-Identifier: MIT
-- See LICENSE for details.

local M = {}
function M.requiresText(recordType)
    return recordType == 'Book' or recordType == 'MagicEffect'
end

-- Length prefix prevents collisions even when names or texts contain separators.
function M.key(recordType, name, originalText)
    if recordType == 'GMST' or type(name) ~= 'string' then return nil end
    if M.requiresText(recordType) then
        if type(originalText) ~= 'string' then return nil end
        originalText = originalText:gsub('\r\n', '\n')
        return tostring(#name) .. ':' .. name .. originalText
    end
    return name
end
return M
