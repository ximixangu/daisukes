scoreboard objectives add daisukes.item_drop dummy
scoreboard objectives add daisukes.item_drop_u dummy

# ============================== CONFIGURACIO ==============================
# Temps que pots tenir el mateix objecte a la ma abans que et rellisqui, en ticks (100 = 5 s)
scoreboard players set #hold daisukes.item_drop 100
# ==========================================================================
execute if score #hold daisukes.item_drop matches ..0 run scoreboard players set #hold daisukes.item_drop 1

# L'avancament item_drop/player_hurt salta cada cop que un jugador rep mal (es revoca sol a cada cop)
advancement revoke @a only daisukes:item_drop/player_hurt
