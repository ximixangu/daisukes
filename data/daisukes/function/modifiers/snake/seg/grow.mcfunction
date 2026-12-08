# As a segment placed the previous tick (the client already saw it small): grows to a full block in 3 ticks. One
# thousandth smaller than the block: if a real block is in the same square (someone placed it, water from an edge...),
# the faces don't overlap and don't flicker
tag @s remove daisukes.sn_new
data merge entity @s {start_interpolation: 0, interpolation_duration: 3, transformation: {translation: [0.001f, 0.001f, 0.001f], scale: [0.998f, 0.998f, 0.998f]}}
