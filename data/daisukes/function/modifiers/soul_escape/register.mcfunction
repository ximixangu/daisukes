# Soul Escape: every mob you kill releases 1 to 3 souls. They circle you like a vex and dive at you until they explode.
# Hitting them (left or right click) breaks them and a shield stops them
data modify storage daisukes:registry modifiers append value "soul_escape"
data modify storage daisukes:texts map.soul_escape set value {text: "Soul Escape", color: "#4FD6F2", bold: true}
data modify storage daisukes:texts desc.soul_escape set value "Every mob you kill releases one to three souls. They circle you like a vex, then dive in and explode: punch them (left or right click) or block them with a shield."

# Short Arms can't reach the souls to punch them
data modify storage daisukes:registry incompatible.soul_escape set value ["short_arms"]
