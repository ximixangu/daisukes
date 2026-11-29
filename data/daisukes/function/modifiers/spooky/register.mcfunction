# Spooky: tots els mobs son invisibles i tothom porta una carbassa tallada al cap amb Curse of Binding (no se la pot
# treure i gairebe no hi veu). Un mob que s'acosta massa apareix de cop amb un crit i ja es queda visible. El casc es
# guarda dins la carbassa i hi torna quan s'acaba
data modify storage daisukes:registry modifiers append value "spooky"
data modify storage daisukes:texts map.spooky set value {"text": "Spooky", "color": "#F08C1E", "bold": true}
data modify storage daisukes:texts desc.spooky set value "Every mob turns invisible, and a carved pumpkin with Curse of Binding gets stuck on everyone's head: it won't come off, and you can barely see through it. Any mob that gets too close appears out of nowhere with a scream, and stays visible from then on. Your helmet comes back when this ends."
# Don't Blink: amb la carbassa al cap el creaking no s'atura quan el mires
data modify storage daisukes:registry incompatible.spooky set value ["heartbound"]
