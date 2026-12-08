# New game confirmed in the menu: everything goes back to zero and the challenge waits, with everyone frozen, until
# someone presses Start. Settings and enabled modifiers stay. The welcome message comes back 2 s later (core/welcome)
function daisukes:engine/new_game
tellraw @a ["", {text: "» ", color: "gold", bold: true}, {selector: "@s", color: "white"}, {text: " started a new game", color: "gray"}]
dialog show @s daisukes:menu
