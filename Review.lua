local sample = require("SampleData")
local handlers = require("EventMap")

print("Addon Breakdown | Fictional Lua examples")
for _, event in ipairs(sample.events) do
    local handle = assert(handlers[event], "Unknown sample event " .. event)
    print(event)
    handle(sample)
end
