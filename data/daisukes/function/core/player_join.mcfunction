# As a player who just joined the server (first time or returning). Called by core/tick.
# Whatever inactive modifiers left on them is cleaned up by core/leftovers (within 1 s)

# First join with this version of the datapack (no daisukes.left score yet)
scoreboard players set @s daisukes.left 0

# Victory (victory/watch): if they join in the End, the dragon still has to load. Don't take it for dead
scoreboard players set #dragons_before daisukes.victory 0

# Optional: greet them with the active modifiers (uncomment to enable)
# execute if score #engine_active daisukes.engine matches 1 unless score #intro daisukes.engine matches 1 if data storage daisukes:temp chat_texts[0] run tellraw @s ["", {text: "» ", color: "dark_red", bold: true}, {text: "Daisuke's Challenge", color: "red", bold: true}, {text: " · Active: ", color: "gray"}, {nbt: "chat_texts[]", storage: "daisukes:temp", interpret: true, separator: {text: ", ", color: "gray"}}]
