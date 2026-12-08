# As the pulse, at the tip of the lightning rod: discharges there without hurting anyone
particle minecraft:flash{color: [0.42, 0.72, 1.0, 1.0]} ~ ~ ~ 0 0 0 0 1 force
particle minecraft:electric_spark ~ ~-0.5 ~ 0.1 0.5 0.1 0.2 30 force
playsound minecraft:entity.lightning_bolt.impact hostile @a ~ ~ ~ 1 1.6
playsound minecraft:block.copper_bulb.turn_on hostile @a ~ ~ ~ 1 2
