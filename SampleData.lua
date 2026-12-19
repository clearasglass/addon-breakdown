-- Invented examples for the offline walkthrough.
return {
    profiles = {
        { name = "Lark", settings = { showHints = true,  scale = 100, compact = false } },
        { name = "Finch", settings = { showHints = false, scale = 100, compact = true } }
    },
    messages = {
        { channel = "PARTY" },
        { channel = "GUILD" },
        { channel = "PARTY" }
    },
    events = { "PROFILES_READY", "MESSAGES_READY" }
}
