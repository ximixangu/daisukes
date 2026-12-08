# Macro: blue (ax ay az, ax2 ay2 az2), red (bx..bz2), dimension (dim) and vault (vx..vz2). In the boxes' dimension:
# 1) blue -> vault; 2) red -> blue; 3) vault -> red. Each step only if the previous one worked (#s1 #s2 #s3), and if
# step 3 failed (it shouldn't), blue goes back to how it was: nothing is ever lost or duplicated. The vault ends empty
$execute store success score #s1 daisukes.we run clone $(ax) $(ay) $(az) $(ax2) $(ay2) $(az2) to minecraft:overworld $(vx) $(vy) $(vz) strict
$execute if score #s1 daisukes.we matches 1 store success score #s2 daisukes.we run clone $(bx) $(by) $(bz) $(bx2) $(by2) $(bz2) $(ax) $(ay) $(az)
$execute if score #s2 daisukes.we matches 1 store success score #s3 daisukes.we run clone from minecraft:overworld $(vx) $(vy) $(vz) $(vx2) $(vy2) $(vz2) to $(dim) $(bx) $(by) $(bz)
$execute if score #s2 daisukes.we matches 1 unless score #s3 daisukes.we matches 1 run clone from minecraft:overworld $(vx) $(vy) $(vz) $(vx2) $(vy2) $(vz2) to $(dim) $(ax) $(ay) $(az)
$execute in minecraft:overworld run fill $(vx) $(vy) $(vz) $(vx2) $(vy2) $(vz2) minecraft:air strict
