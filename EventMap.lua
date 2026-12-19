local SavedVariables = require("SavedVariables")
local AddonMessages = require("AddonMessages")

local function compareProfiles(sample)
    local left, right = sample.profiles[1], sample.profiles[2]
    local keys = SavedVariables.differences(left.settings, right.settings)
    print("Settings that differ between " .. left.name .. " and " .. right.name)
    for _, key in ipairs(keys) do
        print(string.format("  %s = %s / %s", key,
            tostring(left.settings[key]), tostring(right.settings[key])))
    end
end

local function summarizeMessages(sample)
    local counts = AddonMessages.countByChannel(sample.messages)
    local channels = {}
    for channel in pairs(counts) do
        channels[#channels + 1] = channel
    end
    table.sort(channels)
    print("Sample messages by channel")
    for _, channel in ipairs(channels) do
        print(string.format("  %s = %d", channel, counts[channel]))
    end
end

-- These event names exist only in SampleData.lua.
return {
    PROFILES_READY = compareProfiles,
    MESSAGES_READY = summarizeMessages
}
