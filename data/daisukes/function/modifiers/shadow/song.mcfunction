# The shadow's song: 4 bars of 4 beats (C - Am - F - G7) on repeat.
#   note   = plays a note (pitch) and pops a music note of its color (color)
#   leap   = each shadow jumps to where its player will be in 2 beats
#   strike = strikes where it jumped and plays the chord (high note + bass)
# A strike always comes 2 beats after its leap. For more difficulty, add more pairs

# Bar 1 - C: 1, 2 leap, 3, 4 STRIKE
execute if score #beat daisukes.shadow matches 0 run function daisukes:modifiers/shadow/note {pitch: 0.707107, color: 0.25}
execute if score #beat daisukes.shadow matches 1 run function daisukes:modifiers/shadow/note {pitch: 0.890899, color: 0.416667}
execute if score #beat daisukes.shadow matches 1 run function daisukes:modifiers/shadow/leap
execute if score #beat daisukes.shadow matches 2 run function daisukes:modifiers/shadow/note {pitch: 1.059463, color: 0.541667}
execute if score #beat daisukes.shadow matches 3 run function daisukes:modifiers/shadow/strike {pitch: 1.414214, bass: 0.707107}

# Bar 2 - A minor: 1, 2 leap, 3, 4 STRIKE
execute if score #beat daisukes.shadow matches 4 run function daisukes:modifiers/shadow/note {pitch: 0.594604, color: 0.125}
execute if score #beat daisukes.shadow matches 5 run function daisukes:modifiers/shadow/note {pitch: 0.707107, color: 0.25}
execute if score #beat daisukes.shadow matches 5 run function daisukes:modifiers/shadow/leap
execute if score #beat daisukes.shadow matches 6 run function daisukes:modifiers/shadow/note {pitch: 0.890899, color: 0.416667}
execute if score #beat daisukes.shadow matches 7 run function daisukes:modifiers/shadow/strike {pitch: 1.189207, bass: 0.594604}

# Bar 3 - F: 1 leap, 2, 3 STRIKE and leap again, 4
execute if score #beat daisukes.shadow matches 8 run function daisukes:modifiers/shadow/note {pitch: 0.943874, color: 0.458333}
execute if score #beat daisukes.shadow matches 8 run function daisukes:modifiers/shadow/leap
execute if score #beat daisukes.shadow matches 9 run function daisukes:modifiers/shadow/note {pitch: 1.189207, color: 0.625}
execute if score #beat daisukes.shadow matches 10 run function daisukes:modifiers/shadow/strike {pitch: 1.414214, bass: 0.943874}
execute if score #beat daisukes.shadow matches 10 run function daisukes:modifiers/shadow/leap
execute if score #beat daisukes.shadow matches 11 run function daisukes:modifiers/shadow/note {pitch: 1.887749, color: 0.958333}

# Bar 4 - G7: 1 STRIKE, 2, 3, 4 (rest until bar 1)
execute if score #beat daisukes.shadow matches 12 run function daisukes:modifiers/shadow/strike {pitch: 1.059463, bass: 0.529732}
execute if score #beat daisukes.shadow matches 13 run function daisukes:modifiers/shadow/note {pitch: 0.667420, color: 0.208333}
execute if score #beat daisukes.shadow matches 14 run function daisukes:modifiers/shadow/note {pitch: 0.793701, color: 0.333333}
execute if score #beat daisukes.shadow matches 15 run function daisukes:modifiers/shadow/note {pitch: 0.943874, color: 0.458333}
