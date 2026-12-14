# Players: every tick (they lose the modifiers on death, and late joiners need them too)
execute as @a run function daisukes:modifiers/space/apply

# New mobs: only once each. Every new entity used to go through ALL the ones in the world again
execute as @e[type=!minecraft:player,type=!#daisukes:non_mob,tag=!daisukes.space] run function daisukes:modifiers/space/apply
