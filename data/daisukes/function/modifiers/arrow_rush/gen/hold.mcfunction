# Hold: the tail grows while you hold it (8 ticks); let go and it starts over.
# The time it gives (+16) is what it had when it needed 16 ticks of holding
$data modify storage daisukes:rush gen append value {a: $(a), k: 4, s: [[{text: "$(g) ", color: "#FF9A3D"}, {text: "————", color: "#4A4A4A"}], [{text: "$(g) —", color: "#FF9A3D"}, {text: "———", color: "#4A4A4A"}], [{text: "$(g) ——", color: "#FF9A3D"}, {text: "——", color: "#4A4A4A"}], [{text: "$(g) ———", color: "#FF9A3D"}, {text: "—", color: "#4A4A4A"}]], top: {text: "  $(g)—", color: "#FF9A3D"}}
scoreboard players operation #t daisukes.rush += #b daisukes.rush
scoreboard players add #t daisukes.rush 16
