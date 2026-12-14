# The King: Enter the Gungeon's Long Live the King, in an open world: no rooms, courts instead. Near each player a
# random monster is crowned King and, while it lives, every monster within 24 blocks of it is invincible. If the King
# falls, the court is defenseless during the interregnum, and then the crown looks for another.
#
# The crown (text_display tagged daisukes.king_crown) holds the state of each court:
#   king_reign   on the King's head (it rides it)
#   king_fly     flying to an heir's head (monster) or, with king_to_wearer, to whoever killed the King (player)
#   king_worn    on the head of whoever killed the King, until the interregnum ends
#   king_vacant  floating where the King fell (empty throne)
# Monsters: daisukes.king (the King), daisukes.king_heir (the crown is flying to it), daisukes.king_reject (can't ride
# it). Players: daisukes.king_wearer (wears it or it's coming), daisukes.king_slayer (just killed a King)
#
#  king: clock and global values (#...), interregnum of each crown (below 0, time waiting for an heir) and each
#        player's wait between warnings
#  king_id: court of each crown, of its King, heir and wearer. #ids: crowns (and bars) created
#  king_t: ticks each crown has been flying | king_fx: pending music of each crown
#  king_sub: monsters protected right now (1)
scoreboard objectives add daisukes.king dummy
scoreboard objectives add daisukes.king_id dummy
scoreboard objectives add daisukes.king_t dummy
scoreboard objectives add daisukes.king_fx dummy
scoreboard objectives add daisukes.king_sub dummy
scoreboard players set #5 daisukes.king 5
scoreboard players set #20 daisukes.king 20

# =====================================================================
#  SETTINGS
# =====================================================================
# Interregnum: ticks from the King's fall until the crown looks for a new one (300 = 15 s, min 20).
# Also how long the killer's Strength and Speed and the glowing of the court they leave last
scoreboard players set #interregnum daisukes.king 300
# The court radius (24 blocks) is in court/hold and court/shatter; the area searched for a King, in court/found and
# crown/seek
# =====================================================================

# Seconds of the interregnum, for the effects that depend on it (macros with the "s" key)
scoreboard players operation #secs daisukes.king = #interregnum daisukes.king
scoreboard players operation #secs daisukes.king /= #20 daisukes.king
execute if score #secs daisukes.king matches ..0 run scoreboard players set #secs daisukes.king 1
execute store result storage daisukes:king arg.s int 1 run scoreboard players get #secs daisukes.king

# Clock (the intro, first ticks), crowns created, golden threads every 2 s and crown bobbing
scoreboard players set #clock daisukes.king 0
scoreboard players set #ids daisukes.king 0
data remove storage daisukes:king bars
scoreboard players set #pulse daisukes.king 0
scoreboard players set #bob daisukes.king 0

# The King glows gold (the team color)
team add daisukes.king
team modify daisukes.king color gold

# Leftovers from an earlier activation in loaded chunks
kill @e[type=minecraft:text_display,tag=daisukes.king_crown]
execute as @e[tag=daisukes.king] run function daisukes:modifiers/king/ruler/strip
tag @e[tag=daisukes.king_reject] remove daisukes.king_reject
