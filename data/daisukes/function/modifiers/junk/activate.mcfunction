# Per player, two accumulators (same system as cursed_potato or item_drop): junk in the inventory and junk on the ground
scoreboard objectives add daisukes.junk dummy
scoreboard objectives add daisukes.junk_drop dummy

# Diagonal constants (ahead) and the clock for thrown junk (tick)
scoreboard players set #7 daisukes.junk 7
scoreboard players set #10 daisukes.junk 10
scoreboard players set #mark daisukes.junk 0
