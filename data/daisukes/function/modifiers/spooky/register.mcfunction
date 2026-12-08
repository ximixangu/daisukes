# Spooky: every mob is invisible and everyone wears a carved pumpkin with Curse of Binding on their head (it can't come
# off and you can barely see). A mob that gets too close appears suddenly with a scream and stays visible. The helmet
# is kept inside the pumpkin and comes back when it ends
data modify storage daisukes:registry modifiers append value "spooky"
data modify storage daisukes:texts map.spooky set value {text: "Spooky", color: "#F08C1E", bold: true}
data modify storage daisukes:texts desc.spooky set value "Every mob turns invisible, and a carved pumpkin with Curse of Binding gets stuck on everyone's head: it won't come off, and you can barely see through it. Any mob that gets too close appears out of nowhere with a scream, and stays visible from then on. Your helmet comes back when this ends."
# Don't Blink: with the pumpkin on, the creaking doesn't stop when you look at it
data modify storage daisukes:registry incompatible.spooky set value ["heartbound"]
