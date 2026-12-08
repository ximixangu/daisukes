# Ekko: pressing Shift leaves an echo (a glowing blue silhouette tied to the player by a thread) and 5 s later the
# player returns to it with the health they had then, whether they lost it or healed
data modify storage daisukes:registry modifiers append value "ekko"
data modify storage daisukes:texts map.ekko set value {text: "Ekko", color: "#4F8BFF", bold: true}
data modify storage daisukes:texts desc.ekko set value "Sneak and a glowing blue echo of you stays behind. 5 s later you snap back to it, with the health you had back then: any damage since is undone, and so is any healing."
# Arrow Rush makes you sneak, and Tanks and Katamari use Shift: you'd leave an echo every time. Snake: you'd come back
# facing your own tail
data modify storage daisukes:registry incompatible.ekko set value ["arrow_rush", "tank", "katamari", "snake"]
