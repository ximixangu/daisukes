# Overheat leaves nothing when it ends (deactivate removes everything: bars and scores), so there's nothing to clean
# here. It must exist because it's in the leftovers list: if it's missing, Minecraft drops the whole list
execute if data storage daisukes:state {active: ["overheat"]} run return 0
