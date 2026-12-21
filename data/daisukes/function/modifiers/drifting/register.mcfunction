# Drifting: every so often, each player's camera suddenly turns: they look straight at the sky or at the ground
data modify storage daisukes:registry modifiers append value "drifting"
data modify storage daisukes:texts map.drifting set value {text: "Drifting", color: "#9FD8FF", bold: true}
data modify storage daisukes:texts desc.drifting set value "Your camera keeps snapping to the sky or the ground."
