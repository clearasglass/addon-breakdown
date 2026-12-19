local SavedVariables = {}

-- Compare flat settings, including keys present on just one character.
function SavedVariables.differences(left, right)
    local keys = {}
    for key, value in pairs(left) do
        if right[key] ~= value then
            keys[#keys + 1] = key
        end
    end
    for key in pairs(right) do
        if left[key] == nil then
            keys[#keys + 1] = key
        end
    end
    table.sort(keys)
    return keys
end

return SavedVariables
