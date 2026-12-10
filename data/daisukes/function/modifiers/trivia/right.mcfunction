# As a player who got it right: a cheerful sound and a tick on the screen, and the next question in #every seconds
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.5 1.6
title @s times 0 30 10
title @s subtitle {text: "✔", color: "#7FCC5C", bold: true}
title @s title ""
function daisukes:modifiers/trivia/finish
