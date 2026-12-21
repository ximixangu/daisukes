data modify storage daisukes:registry modifiers append value "laser_eyes"
data modify storage daisukes:texts map.laser_eyes set value {text: "Laser Eyes", color: "#FF3B30", bold: true}
data modify storage daisukes:texts desc.laser_eyes set value "Your eyes shoot lasers: whatever you stare at catches fire, friends included."

# High Stress: the first burn leaves you at half a heart and the second kills you. Balloon Boy: every burn launches you.
# Laser Limbo: also red lasers, and those must be dodged (they'd be confused)
data modify storage daisukes:registry incompatible.laser_eyes set value ["high_stress", "balloon", "laser_limbo"]
