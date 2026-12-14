# Jump King: space no longer jumps when pressed. Holding it charges the jump (crouched, still) and releasing jumps,
# higher and further the longer it charged, toward the WASD direction. Walls bounce you and long falls splat you on the
# ground for a moment
data modify storage daisukes:registry modifiers append value "jump_king"
data modify storage daisukes:texts map.jump_king set value {text: "Jump King", color: "#F2C230", bold: true}
data modify storage daisukes:texts desc.jump_king set value "Space doesn't jump anymore: hold it to crouch and charge, let go to leap. The longer you hold (just over a second at most), the higher and farther you fly, towards the WASD keys you're holding. Walls bounce you back, and long falls leave you splatted for a moment."
# Broken Legs: no jumping at all. Ender Step also removes jumping (jumping is a TP). Tanks: every jump sets off the
# mines, and with Jump King even a single block needs a jump
data modify storage daisukes:registry incompatible.jump_king set value ["broken_legs", "ender_step", "tank"]
