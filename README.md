# Addon Breakdown

These independent Lua examples illustrate privacy questions about the Olympus
World of Warcraft add-on. They use fictional data only. This project contains
no Olympus source code and makes no findings about the add-on.

## Code breakdown

### How many messages per channel?

[`AddonMessages.lua`](AddonMessages.lua#L5-L8) reads `PARTY`, `GUILD` and `PARTY`
from three fictional messages in [`SampleData.lua`](SampleData.lua#L7-L11).
In `countByChannel`, `or 0` starts each new channel at zero. Each message adds one.

```lua
for _, message in ipairs(messages) do
    local channel = message.channel
    counts[channel] = (counts[channel] or 0) + 1
end
```

The last entry raises the party count to two. The guild count stays at one.

```text
GUILD = 1
PARTY = 2
```

### Which settings differ between Lark and Finch?

In [`SavedVariables.lua`](SavedVariables.lua#L6-L10), `differences` compares
Lark’s settings on the left with Finch’s on the right. The operator `~=`
means “not equal.” Both use a `scale` of 100, so the comparison skips it.

```lua
for key, value in pairs(left) do
    if right[key] ~= value then
        keys[#keys + 1] = key
    end
end
```

A second pass adds any keys unique to Finch. The function sorts the result
alphabetically. The output shows Lark’s value first on each line.

```text
compact = false / true
showHints = true / false
```

### What runs first?

[`Review.lua`](Review.lua#L5-L9) reads the events in [`SampleData.lua`](SampleData.lua#L12)
in order and looks up each handler in [`EventMap.lua`](EventMap.lua#L28-L31).

```lua
return {
    PROFILES_READY = compareProfiles,
    MESSAGES_READY = summarizeMessages
}
```

The loop prints each event name and passes the sample to its handler.
`PROFILES_READY` runs the comparison first. Then `MESSAGES_READY` counts
the messages and prints the channels in alphabetical order.

## Run the examples

From this directory, run `lua Review.lua` with Lua 5.1 or later. The examples
run offline without a game client, saved game files, or extra packages.
