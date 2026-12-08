# Macro {half, spread}. As a box fading without swapping, at its origin: smoke and a hiss from the center
$particle minecraft:smoke ~$(half) ~$(half) ~$(half) $(spread) $(spread) $(spread) 0.02 40 normal
$playsound minecraft:block.fire.extinguish block @a ~$(half) ~$(half) ~$(half) 1.5 0.8
