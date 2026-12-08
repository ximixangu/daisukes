# Snake: each player leaves a tail of glowing green blocks (block_display) on the squares they pass, like the snake game.
# It's 10 blocks long and grows 5 every time they eat, up to 100. It only advances when the player moves. Touching any
# tail (your own or a teammate's) hurts
data modify storage daisukes:registry modifiers append value "snake"
data modify storage daisukes:texts map.snake set value {text: "Snake", color: "#39FF14", bold: true}
data modify storage daisukes:texts desc.snake set value "You leave a glowing tail behind you, like the snake in the old game: 10 blocks long, 5 more every time you eat, up to 100. It only moves when you do. Touching any tail, yours or a friend's, hurts."
# Supersonic: at 10x the tail forms and vanishes in a moment and turning sharply is impossible. Arrow Rush makes you
# press S (backward, into your own tail). Heisenberg: standing still you jump around and leave segments everywhere,
# where you later land again
data modify storage daisukes:registry incompatible.snake set value ["sonic", "arrow_rush", "heisenberg"]
