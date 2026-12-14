# Daisuke's Challenge

Datapack for Minecraft Java 26.1, for 1 or more players. Every few minutes the active modifiers change (Anvil Rain, Ice Run, Gorgun's Gaze...) and you have to kill the Ender Dragon. How many modifiers are active at once, how often they change and which ones can come up is chosen in the menu.

## The menu

Everything is done from a menu (Minecraft dialogs):

- In a new world, chat shows a short welcome with an **[Open the menu]** link.
- It's also in the pause menu (**Daisuke's** button) and on the quick actions key (**G** by default).

The main menu has four buttons: **Start**, **Settings**, **Modifiers** and **New game**, plus **Close** at the bottom. It works without cheats or op (the buttons use `/trigger`), in singleplayer and on servers, and any player can change the settings: every change is announced in chat.

In every screen the navigation sits apart from the content: **Done** / **Close** at the bottom, page links above the list. **Esc** works like Done / Close.

Until someone presses **Start**, nobody can move, jump, touch blocks or entities, or take damage (so nobody gets a head start). The action bar says how to open the menu. Creative and spectator players aren't affected.

Start shows the **Challenge Mode** title with the dragon's growl, sets the time to morning and, once the title is gone, a 5 s countdown brings the first modifier.

## Settings

| Option | Values | Default |
|---|---|---|
| Difficulty | Milestones, +1 every 10 / 15 / 20 / 30 / 45 min or every hour, Fixed | Milestones |
| Modifiers at the start | 1 to 5 | 1 |
| Max at once | No limit, 2 to 6 | No limit |
| Change every | 30 s, 45 s, 1 min, 1 min 30 s, 2, 3, 4 or 5 min | 2 min |
| Twice as fast in the End | on / off | on |
| A death ends the challenge | on / off | on |

The line at the top shows how many modifiers will be active with the saved settings (hover over it for the milestones). **Done** (or Esc) saves and goes back; if the game is running, changes apply from the next modifier change.

**Milestones** (the original challenge). Phases only go up:

1. At the start, 1.
2. At 40 minutes or on entering the Nether (whichever comes first), difficulty **2-1**: 2 and 1 take turns at each change.
3. Once someone has a blaze rod (*Into Fire*) and someone has traded with a piglin (*Oh Shiny*), in any order: 2. Or at 160 min.
4. 40 minutes later, difficulty **3-2**. Or at 280 min.
5. On reaching the stronghold (*Eye Spy*): 3.
6. In the End (dragon fight): 4.

More modifiers at the start add the same number to every phase (with 2: 2 · 3-2 · 3 · 4-3 · 4 · 5). **Max at once** caps every phase. **+1 every...** adds one every so often of play time and **Fixed** never goes up. When the difficulty goes up it's announced in chat and, if more modifiers must come up than are active, the change comes in 5 s.

Presets (saved at once; they don't touch which modifiers are enabled):

| | Difficulty | Change every | A death ends it |
|---|---|---|---|
| **Default** | Milestones, 1 at the start, no limit | 2 min (1 min in the End) | yes |
| **Easy** | Milestones, max 2 at once | 3 min (1 min 30 s in the End) | no |
| **Hard** | Milestones, 2 at the start (2 · 3-2 · 3 · 4-3 · 4 · 5) | 1 min 30 s (45 s in the End) | yes |
| **Chaos** | 3 at the start, +1 every 15 min, max 6 | 30 s (15 s in the End) | yes |

## Modifiers

All modifiers in alphabetical order, 12 per page. Hover over one to see what it does; click it to enable or disable it. Disabled ones never come up. Above the list: **◀ Prev** / **Next ▶**, how many are enabled, and **Enable all** / **Disable all** (e.g. disable all, then enable only the ones you want). At least one must be enabled to start.

If the game is running, changes apply from the next modifier change.

## During the game

- The active modifiers are always shown in the action bar.
- If any player dies (and **A death ends the challenge** is on), the challenge ends: **YOU DIED** with a defeat sound, and the modifiers stop.
- When the dragon dies: victory, with title, music and fireworks.
- The **Challenge Mode** advancement tab shows every modifier, with its description, in a grid by category (Mobs, Hazards, Blocks, Movement, Teleports, Health, Inventory, Senses, Minigames). The ones that already came up show as completed, and so does a category once all of its modifiers have come up.

Leaving and rejoining the world (or `/reload`) mid-game carries on as it was, without the title: same modifiers and same time to the next change. With nobody online the challenge doesn't advance.

## New game

**New game** (in the menu, with confirmation) resets time, milestones and difficulty, in the same world. Settings and enabled modifiers stay. The game waits, with everyone frozen, until someone presses Start. When the game is over (victory or defeat), Start also offers a new game.

## Server with Fahare

The datapack also works on a Paper server with the [Fahare](https://modrinth.com/plugin/fahare) plugin, which makes a new world with another seed when someone dies (with Fahare this always happens, even if deaths don't end the challenge in the menu). When Fahare resets the world, the datapack's game resets too and waits for Start, with everyone frozen. Fahare makes the new worlds with the default game rules, so 2 s after each reset the datapack turns command feedback off again (see Advanced settings). The "Regenerated ..." lines during a reset are Fahare's own messages: no game rule hides them.

## Commands (operator)

Not needed to play; they're for whoever runs the world.

| Command | What it does |
|---|---|
| `/function daisukes:start` | Like Start in the menu. After `debug/stop`, resumes with the same modifiers and time |
| `/function daisukes:reset` | New game, started right away with the intro (like New game + Start) |
| `/function daisukes:debug/status` | Time played, active modifiers, next change and phase |
| `/function daisukes:debug/skip` | Starts the 5 s countdown to the next change now |
| `/function daisukes:debug/set_active_modifier {active: "space"}` | Forces one modifier for 2 minutes |
| `/function daisukes:debug/set2_active_modifier {a: "hush", b: "jeb"}` | Forces two modifiers together for 2 minutes |
| `/function daisukes:debug/stop` | Stops the challenge (Start resumes it) |
| `/function daisukes:debug/victory` | Plays the victory animation without ending the game |

## Advanced settings

Menu settings are saved in the world (scoreboard `daisukes.config` and storage `daisukes:settings`): `/reload` doesn't change them. Defaults are in `data/daisukes/function/settings/defaults.mcfunction` and the presets in `settings/preset_*.mcfunction`.

The milestone constants (the 40 minutes, how many in each phase) and how long the victory fireworks last are in `data/daisukes/function/core/load.mcfunction`. After changing them, `/reload`. Some modifiers have their own **SETTINGS** block at the top of their `activate.mcfunction`.

Command feedback is off in every world: the game rules `send_command_feedback` and `command_block_output` are set to false on load and after each Fahare reset (`core/game_rules.mcfunction`), so menu clicks don't show up in chat. That also hides the result of the commands you type: `/gamerule send_command_feedback true` shows them again until the next `/reload` or reset.

## Removing the datapack

If the datapack is removed before pressing Start, players stay frozen (the attribute modifiers are saved on the player). Better press Start before removing it; otherwise remove them by hand:

```
/execute as @a run attribute @s minecraft:movement_speed modifier remove daisukes:freeze
/execute as @a run attribute @s minecraft:jump_strength modifier remove daisukes:freeze
/execute as @a run attribute @s minecraft:block_interaction_range modifier remove daisukes:freeze
/execute as @a run attribute @s minecraft:entity_interaction_range modifier remove daisukes:freeze
/effect clear @a minecraft:resistance
```

## Adding a modifier

1. Create `data/daisukes/function/modifiers/<id>/` with:
   - `register.mcfunction`: appends `"<id>"` to `daisukes:registry modifiers` and sets its name (`daisukes:texts map.<id>`) and description (`daisukes:texts desc.<id>`). Copy any existing one.
   - `activate.mcfunction`, `tick.mcfunction` (every tick while active) and `deactivate.mcfunction` (must leave nothing behind).
   - Optional `leftovers.mcfunction`: runs every second while the modifier is not active, to clean up what was in unloaded chunks or on offline players. Add it to `data/daisukes/tags/function/leftovers.json`.
2. Add `"daisukes:modifiers/<id>/register"` to `data/daisukes/tags/function/register.json`, anywhere: the build (step 4) sorts it by name, and the menu lists the modifiers in that order.
3. Put it in a category of the Challenge Mode tab: one line in `tools/challenge_tab.json`, in the `modifiers` of its category, with the item for its icon and its motto (the white line under the name). For example:
   ```json
   "zombie_tsunami": {"icon": "minecraft:zombie_spawn_egg", "motto": "You kill or you die, or you die and you kill"}
   ```
   The name, color and description come from `register.mcfunction`, so they're not written again here.
4. Run `python tools/build.py` (on Windows, `py tools\build.py`). It sorts `register.json` and rebuilds the tab. If step 2 or 3 is missing, it says exactly what to add and writes nothing.
5. `/reload`. To try it: `/function daisukes:debug/set_active_modifier {active: "<id>"}`.

Incompatibilities: [INCOMPATIBILITIES.md](INCOMPATIBILITIES.md).

## The Challenge Mode tab

The tab is generated: `tools/build.py` writes everything in `data/daisukes/advancement/gui/` from `tools/challenge_tab.json` and each modifier's `register.mcfunction`. Don't edit that folder by hand, because the next build overwrites it (and deletes files that no longer belong). Run the build after any change to `challenge_tab.json` or to a modifier's name, color or description. `python tools/build.py --check` only checks that everything is up to date and writes nothing (handy before a commit). It needs Python 3.8 or newer, nothing else.

In the game, each category has a header on the left (rounded frame; hover for what it groups) followed by its modifiers in rows of up to 6, in alphabetical order from left to right. Six fit the advancement window without scrolling sideways, so you only drag up and down. A header shows as completed once you've faced every modifier in its category.

In `challenge_tab.json`:

- **Move a modifier** to another category: move its line.
- **New category**: add an object to `categories` with `id` (a-z, 0-9 and `_`), `title`, `icon`, `description` (white line) and `modifiers`. The gray line comes from `category_note`.
- `row_length`: modifiers per row. `{modifiers}` and `{categories}` in the texts become the counts.

Minecraft places advancements on its own (the JSON has no coordinates): each one goes one column to the right of its parent, and the ones that share a parent are stacked in an order Minecraft picks. So which category (or which row of a category) comes first is up to Minecraft and can change after a `/reload`; only the order inside a row is fixed. To make a grid, every row is a chain: its first modifier hangs from the category header, and each of the rest from the one on its left. Minecraft only shows an advancement you haven't completed if its parent or grandparent is completed, so the end of a long row would stay hidden. That's why each row ends in an invisible advancement (`gui/rows/`) granted on the first tick: an advancement with something completed after it is always shown, so the whole row is there from the start.
