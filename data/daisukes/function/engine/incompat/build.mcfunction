# Reads the incompatibilities declared in each modifier's register.mcfunction:
#   data modify storage daisukes:registry incompatible.icarus set value ["balloon", "space"]
# and builds the two-way table daisukes:registry conflicts used by the roll:
#   conflicts.icarus  = [{id: "balloon"}, {id: "space"}]
#   conflicts.balloon = [{id: "icarus"}]
#   conflicts.space    = [{id: "icarus"}]
data remove storage daisukes:registry conflicts

data remove storage daisukes:temp build_queue
data modify storage daisukes:temp build_queue set from storage daisukes:registry modifiers

execute if data storage daisukes:temp build_queue[0] run function daisukes:engine/incompat/build_loop
