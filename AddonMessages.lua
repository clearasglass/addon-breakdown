local AddonMessages = {}

function AddonMessages.countByChannel(messages)
    local counts = {}
    for _, message in ipairs(messages) do
        local channel = message.channel
        counts[channel] = (counts[channel] or 0) + 1
    end
    return counts
end

return AddonMessages
