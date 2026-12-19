# Addon Breakdown

These independent Lua examples illustrate privacy questions about the Olympus
World of Warcraft add-on. They use fictional data only. This project contains
no Olympus source code and makes no findings about the add-on.

## Run the examples

From this directory, run `lua Review.lua` with Lua 5.1 or later. The examples
run offline without a game client, saved game files, or extra packages.

[`SampleData.lua`](SampleData.lua) defines two character profiles, three sample
messages and two events. [`EventMap.lua`](EventMap.lua) connects each event
to a handler.

- [`SavedVariables.lua`](SavedVariables.lua) compares Lark and Finch. Their
  `compact` and `showHints` settings differ. They use the same `scale`.
- [`AddonMessages.lua`](AddonMessages.lua) counts two `PARTY` entries and
  one `GUILD` entry. It sends and receives no messages.
