scoreboard objectives add daisukes.slippery dummy
scoreboard objectives add daisukes.slippery_u dummy

# ================================ SETTINGS ================================
# How long you can hold the same item before it slips, in ticks (100 = 5 s)
scoreboard players set #hold daisukes.slippery 100
# ==========================================================================
execute if score #hold daisukes.slippery matches ..0 run scoreboard players set #hold daisukes.slippery 1

# The slippery/player_hurt advancement fires every time a player takes damage (it revokes itself each time)
advancement revoke @a only daisukes:slippery/player_hurt
