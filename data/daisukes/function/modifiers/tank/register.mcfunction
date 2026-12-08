# Tanks: A and D turn the player in place, like a tank, instead of strafing; Shift plants mines (yellow cubes) and
# jumping blows them all up
data modify storage daisukes:registry modifiers append value "tank"
data modify storage daisukes:texts map.tank set value {text: "Tanks", color: "#7F9A3A", bold: true}
data modify storage daisukes:texts desc.tank set value "A and D turn you in place like a tank instead of strafing. Sneak to plant a mine (up to 5) and jump to set them all off: they wreck blocks and hurt everything, you included."
# Backwards: strafing was the way out. Laser Limbo and Arrow Rush make you sneak and jump: mines planted and blowing
# up at your feet
data modify storage daisukes:registry incompatible.tank set value ["backwards", "laser_limbo", "arrow_rush"]
