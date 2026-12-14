# Drifting: every so often, each player's camera suddenly turns: they look straight at the sky or at the ground
data modify storage daisukes:registry modifiers append value "drifting"
data modify storage daisukes:texts map.drifting set value {text: "Drifting", color: "#9FD8FF", bold: true}
data modify storage daisukes:texts desc.drifting set value "Every so often your camera suddenly snaps to look straight up at the sky or straight down at the ground. Only the camera moves: you keep going the same way."
