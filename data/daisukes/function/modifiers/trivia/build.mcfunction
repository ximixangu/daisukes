# Macro {o0, o1, o2, o3}: the dialog, in daisukes:trivia show.dialog. At the top, Trivia and the difficulty; then the
# question and the time; below, the four answers in two columns (A B / C D). It can't be closed with Esc and has no
# button to leave
data modify storage daisukes:trivia show.dialog set value {type: "minecraft:multi_action", title: {text: "Trivia", color: "#6EC6FF", bold: true, extra: [{text: "", bold: false}]}, body: [{type: "minecraft:plain_message", width: 300, contents: {text: "", color: "white", bold: true}}, {type: "minecraft:plain_message", width: 300, contents: {text: "", color: "gray"}}], actions: [{label: "", width: 148, action: {type: "minecraft:run_command", command: "/trigger daisukes.trivia_a set 1"}}, {label: "", width: 148, action: {type: "minecraft:run_command", command: "/trigger daisukes.trivia_a set 2"}}, {label: "", width: 148, action: {type: "minecraft:run_command", command: "/trigger daisukes.trivia_a set 3"}}, {label: "", width: 148, action: {type: "minecraft:run_command", command: "/trigger daisukes.trivia_a set 4"}}], columns: 2, can_close_with_escape: false, pause: false}
data modify storage daisukes:trivia show.dialog.body[0].contents.text set from storage daisukes:trivia cur.q
data modify storage daisukes:trivia show.dialog.body[1].contents.text set from storage daisukes:trivia time
execute if data storage daisukes:trivia cur{d: 1} run data modify storage daisukes:trivia show.dialog.title.extra[0] set value {text: " · Easy", color: "#7FCC5C", bold: false}
execute if data storage daisukes:trivia cur{d: 2} run data modify storage daisukes:trivia show.dialog.title.extra[0] set value {text: " · Normal", color: "#F2C14E", bold: false}
execute if data storage daisukes:trivia cur{d: 3} run data modify storage daisukes:trivia show.dialog.title.extra[0] set value {text: " · Hard", color: "#FF6B6B", bold: false}
$data modify storage daisukes:trivia show.dialog.actions[0].label set from storage daisukes:trivia cur.a[$(o0)]
$data modify storage daisukes:trivia show.dialog.actions[1].label set from storage daisukes:trivia cur.a[$(o1)]
$data modify storage daisukes:trivia show.dialog.actions[2].label set from storage daisukes:trivia cur.a[$(o2)]
$data modify storage daisukes:trivia show.dialog.actions[3].label set from storage daisukes:trivia cur.a[$(o3)]
