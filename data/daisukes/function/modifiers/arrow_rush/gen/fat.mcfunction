# Fat: two presses (it gets thin after the first)
$data modify storage daisukes:rush gen append value {a: $(a), k: 1, s: [{text: "$(f)", color: "#FFC53D"}, {text: "$(g)", color: "#FFC53D"}], top: {text: "  $(f)", color: "#FFC53D"}}
scoreboard players operation #t daisukes.rush += #b daisukes.rush
scoreboard players operation #t daisukes.rush += #b daisukes.rush
