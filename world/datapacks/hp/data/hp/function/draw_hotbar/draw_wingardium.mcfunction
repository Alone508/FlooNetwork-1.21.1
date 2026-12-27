# Clear Hotbar
# Wand animation
function hp:animation/main_animation

item replace entity @s[nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":14}}]}] weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=14,minecraft:unbreakable={show_in_tooltip:false},minecraft:custom_name="{\"text\":\" \",\"color\":\"gold\",\"bold\":true}",minecraft:hide_additional_tooltip={},minecraft:enchantments={levels:{},show_in_tooltip:false},minecraft:attribute_modifiers={modifiers:[],show_in_tooltip:false},minecraft:custom_data={qDetect:1b,fDetect:1b}]


# Cinematic bars
tag @s remove letterbox
