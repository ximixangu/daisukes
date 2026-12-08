# As the player who took damage: inflates and shoots up (~12 blocks)
playsound minecraft:ui.hud.bubble_pop player @a ~ ~ ~ 1 1
particle minecraft:cloud ~ ~0.5 ~ 0.3 0.2 0.3 0.05 12
effect give @s minecraft:levitation 1 12 true
