# Spooky: every mob is invisible and everyone wears a carved pumpkin with Curse of Binding on their head (it can't come
# off and you can barely see). A mob that gets too close appears suddenly with a scream and stays visible. The helmet
# is kept inside the pumpkin and comes back when it ends
data modify storage daisukes:registry modifiers append value "spooky"
data modify storage daisukes:texts map.spooky set value {text: "Spooky", color: "#F08C1E", bold: true}
data modify storage daisukes:texts desc.spooky set value "Mobs are invisible until they get close, and a pumpkin is stuck on your head."
# Don't Blink: with the pumpkin on, the creaking doesn't stop when you look at it
data modify storage daisukes:registry incompatible.spooky set value ["dont_blink"]
