# Macro {key: "modifier"}: adds the modifier's name to the action bar / boss bar list, and to the chat list with its
# description on hover
$data modify storage daisukes:temp display_texts append from storage daisukes:texts map.$(key)
$data modify storage daisukes:temp chat_texts append value {nbt: "map.$(key)", storage: "daisukes:texts", interpret: true, hover_event: {action: "show_text", value: {nbt: "desc.$(key)", storage: "daisukes:texts", interpret: true}}}
