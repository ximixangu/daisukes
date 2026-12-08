# Ender Mobs: mobs (not players) jump like an enderman when hurt, and hostile ones now and then for no reason. Wherever
# they land, they keep coming for you
data modify storage daisukes:registry modifiers append value "ender_mobs"
data modify storage daisukes:texts map.ender_mobs set value {text: "Ender Mobs", color: "#E079FA", bold: true}
data modify storage daisukes:texts desc.ender_mobs set value "Mobs teleport a few blocks away whenever they take damage, just like endermen, and hostile ones also blink around now and then. Wherever they land, they keep coming for you."
# jeb_: hit it and it jumps far, TNT falls, the blast hits it again... and on and on
data modify storage daisukes:registry incompatible.ender_mobs set value ["jeb"]
