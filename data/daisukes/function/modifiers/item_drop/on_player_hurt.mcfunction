# Recompensa de l'avancament item_drop/player_hurt: com al jugador que ha rebut mal (no si l'escut l'ha parat tot), als
# seus peus. Si el cop l'ha mort ja no: l'inventari ja ha caigut (o es queda, amb keepInventory)
advancement revoke @s only daisukes:item_drop/player_hurt
execute if data storage daisukes:state {active: ["item_drop"]} if entity @s[gamemode=!spectator] unless data entity @s {Health: 0.0f} run function daisukes:modifiers/item_drop/scatter
