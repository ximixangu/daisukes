# Start after debug/stop: the modifiers that were active come back (debug/stop saved them with their texts).
# stop deactivated them, so they're activated again
data modify storage daisukes:state active set from storage daisukes:state stopped.active
data modify storage daisukes:temp display_texts set from storage daisukes:state stopped.display_texts
data modify storage daisukes:temp chat_texts set from storage daisukes:state stopped.chat_texts
data remove storage daisukes:state stopped

function daisukes:engine/activate_execute
