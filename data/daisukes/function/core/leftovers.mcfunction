# Every second (core/tick). Each modifier that can leave something behind has a "leftovers" function in
# #daisukes:leftovers that, while it is NOT active, removes what's left:
#  - entities that were in unloaded chunks when it was deactivated (lasers, shadows, skeletons...)
#  - players who were offline (attributes, max health, petrified, Ghast Potatoes...)
scoreboard players set #leftovers daisukes.timer 0
function #daisukes:leftovers
