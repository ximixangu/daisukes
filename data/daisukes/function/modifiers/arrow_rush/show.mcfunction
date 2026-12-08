# Center: the current step. Top: the ones done (✔), the current one (underlined) and the ones left
# (title times are always set again: another modifier may have changed them)
title @s times 0 200 6
$title @s subtitle {text: "", bold: true, extra: [{nbt: "p.$(id).cur", storage: "daisukes:rush", interpret: true}]}
title @s title ""
$bossbar set daisukes:rush_$(id) name ["", {nbt: "p.$(id).done[]", storage: "daisukes:rush", interpret: true, separator: ""}, {text: "", bold: true, underlined: true, extra: [{nbt: "p.$(id).cur", storage: "daisukes:rush", interpret: true}]}, {nbt: "p.$(id).rest[].top", storage: "daisukes:rush", interpret: true, separator: ""}]
