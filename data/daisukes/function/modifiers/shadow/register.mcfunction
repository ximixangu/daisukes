data modify storage daisukes:registry modifiers append value "shadow"
data modify storage daisukes:texts map.shadow set value {text: "Shadow Beat", color: "dark_aqua", bold: true}
data modify storage daisukes:texts desc.shadow set value "Your shadow dances to a song. On some beats it leaps to where you'll be and strikes 2 beats later (1.5 hearts): change direction!"

# Contagion and Soul Escape ignore #daisukes:non_mob (which includes mannequins), so the shadow doesn't count as a
# mob for them and they can come up together
