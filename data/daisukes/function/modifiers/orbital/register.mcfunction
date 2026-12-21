data modify storage daisukes:registry modifiers append value "orbital"
data modify storage daisukes:texts map.orbital set value {text: "Orbital", color: "#B44DFF", bold: true}
data modify storage daisukes:texts desc.orbital set value "Orbs appear around you. Hit them before they burst: the purple ones kill."

# Short Arms can't reach the orbs
data modify storage daisukes:registry incompatible.orbital set value ["short_arms"]
