scoreboard objectives add daisukes.item_drop dummy
scoreboard objectives add daisukes.item_drop_u dummy

# ================================ SETTINGS ================================
# How long you can hold the same item before it slips, in ticks (100 = 5 s)
scoreboard players set #hold daisukes.item_drop 100
# ==========================================================================
execute if score #hold daisukes.item_drop matches ..0 run scoreboard players set #hold daisukes.item_drop 1

# The item_drop/player_hurt advancement fires every time a player takes damage (it revokes itself each time)
advancement revoke @a only daisukes:item_drop/player_hurt
