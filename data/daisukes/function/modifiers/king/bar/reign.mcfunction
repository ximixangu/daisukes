# Macro {id}. As the King: the court bar shows its name (the monster's, or the one it was given) and its health
$bossbar set daisukes:king_$(id) name ["", {text: "♚ ", color: "gold"}, {text: "King ", color: "gold", bold: true}, {selector: "@s", color: "gold", bold: true}, {text: " ♚", color: "gold"}]
$bossbar set daisukes:king_$(id) color yellow
$execute store result bossbar daisukes:king_$(id) max run attribute @s minecraft:max_health get
