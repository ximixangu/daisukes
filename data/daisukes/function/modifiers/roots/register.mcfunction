data modify storage daisukes:registry modifiers append value "roots"
data modify storage daisukes:texts map.roots set value {text: "Grasping Roots", color: "#9C6B3C", bold: true}
data modify storage daisukes:texts desc.roots set value "Roots grab you if you stand still or sneak. Pull until they snap, or have a friend chop them."

# With Anchored you're already tied to something else
data modify storage daisukes:registry incompatible.roots set value ["anchor"]
