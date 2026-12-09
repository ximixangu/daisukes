# Incompatible modifiers

In a modifier's `register.mcfunction`, add a line with the ones that must **not** come up at the same time:

```mcfunction
data modify storage daisukes:registry incompatible.lava_roulette set value ["hush", "gorguns_gaze", "heisenberg", "ice_run"]
```

- List as many as needed (quoted, inside `[ ]`, even if there's only one).
- It works both ways: if `uhc` can't go with `high_stress`, `high_stress` can't go with `uhc` either. Writing it in one of the two files is enough.
- `/reload` to load it. A misspelled name shows a warning in chat.
- Each list has a comment above it saying why. For example, `lava_roulette` with `hush`, `gorguns_gaze`, `heisenberg` and `ice_run`: the first three would leave you helpless on the lava, and Ice Run turns everything you step on into ice.

## How a roll picks

- Every modifier that comes up removes everything incompatible with it from that roll's candidates (they stay in the pool for later rolls).
- The previous roll's modifiers can't come right back, as long as there are enough others to reach the count.
- If the pool runs out of compatible candidates before reaching the count, it refills once (and then the previous roll's modifiers may repeat).
- If that's still not enough, the roll comes out with fewer modifiers: everything left is incompatible with something already picked.

Incompatibilities only matter with 2 or more modifiers at once (from the 2-1 phase of the milestones, or with more at the start in the settings).

## To test it

The datapack turns command feedback off, so turn it on first to see what `/data get` says:

```
/gamerule send_command_feedback true
/function daisukes:debug/set2_active_modifier {a: "uhc", b: "high_stress"}
/data get storage daisukes:registry conflicts
```
