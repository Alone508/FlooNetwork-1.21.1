# Recover all scores from NBT
execute store result score @s npcArms run data get entity @s ArmorItems[3].components."minecraft:custom_data".npcArms 1
execute store result score @s npcHead run data get entity @s ArmorItems[3].components."minecraft:custom_data".npcHead 1
execute store result score @s house run data get entity @s ArmorItems[3].components."minecraft:custom_data".house 1
execute store result score @s conv run data get entity @s ArmorItems[3].components."minecraft:custom_data".conv 1
execute store result score @s npcRotY run data get entity @s ArmorItems[3].components."minecraft:custom_data".npcRotY 1
execute store result score @s npcRotX run data get entity @s ArmorItems[3].components."minecraft:custom_data".npcRotX 1
execute store result score @s clothesSlot1ID run data get entity @s ArmorItems[3].components."minecraft:custom_data".clothesSlot1ID 1
execute store result score @s clothesSlot2ID run data get entity @s ArmorItems[3].components."minecraft:custom_data".clothesSlot2ID 1
execute store result score @s clothesSlot3ID run data get entity @s ArmorItems[3].components."minecraft:custom_data".clothesSlot3ID 1

# Arms
data merge entity @s[scores={npcArms=1},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":129,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":129,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=2},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":128,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":128,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=3},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":131,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":131,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=4},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":130,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":130,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=5},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":127,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":127,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=6},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":126,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":126,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=7},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":125,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":125,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=8},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":124,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":124,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=9},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":123,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":122,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=10},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":121,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":120,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=11},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":119,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":118,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=12},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":117,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":116,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=13},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":115,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":114,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=14},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":113,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":113,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=15},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":112,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":112,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=16},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":111,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":110,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=17},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":109,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":108,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=18},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":107,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":106,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=19},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":105,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":104,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=20},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":103,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":102,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=21},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":101,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":100,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=22},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":99,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":98,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=23},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":73,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":73,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=24},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":72,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":72,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=25},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":71,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":70,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=26},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":69,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":68,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=27},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":67,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":66,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
# Ghosts
data merge entity @s[scores={npcArms=28},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":59,"minecraft:unbreakable":{}}},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=29},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":58,"minecraft:unbreakable":{}}},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=30},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":57,"minecraft:unbreakable":{}}},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=31},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":56,"minecraft:unbreakable":{}}},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=32},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":55,"minecraft:unbreakable":{}}},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={npcArms=33},tag=studentWithoutRobe] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":54,"minecraft:unbreakable":{}}},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}

data merge entity @s[scores={npcArms=1},tag=misc] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":61,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":61,"minecraft:unbreakable":{}}}]}
data merge entity @s[scores={npcArms=2},tag=misc] {HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":60,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":60,"minecraft:unbreakable":{}}}]}


execute as @s[tag=!scroll] run function hp:npc/update_npc_head_neutral

# House
data merge entity @s[scores={house=1},tag=studentWithRobe] {Profession:6}
data merge entity @s[scores={house=2},tag=studentWithRobe] {Profession:2} 
data merge entity @s[scores={house=3},tag=studentWithRobe] {Profession:3}
data merge entity @s[scores={house=4},tag=studentWithRobe] {Profession:1}

data merge entity @s[scores={house=1},tag=witch] {Profession:4}
data merge entity @s[scores={house=2},tag=witch] {Profession:5}

data merge entity @s[scores={house=1},tag=wizard] {Profession:4,HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":95,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":95,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={house=2},tag=wizard] {Profession:4,HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":94,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":94,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={house=3},tag=wizard] {Profession:3,HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":93,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":93,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={house=4},tag=wizard] {Profession:3,HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":92,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":92,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={house=5},tag=wizard] {Profession:5,HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":91,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":91,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={house=6},tag=wizard] {Profession:5,HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":90,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":90,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={house=7},tag=wizard] {Profession:4,HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":65,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":64,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}
data merge entity @s[scores={house=8},tag=wizard] {Profession:4,HandItems:[{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":63,"minecraft:unbreakable":{}}},{id:"minecraft:stone_shovel",count:1,components:{"minecraft:damage":62,"minecraft:unbreakable":{}}}],HandDropChances:[0.0F,0.0F]}

data merge entity @s[scores={house=1},tag=cat] {CatType:0}
data merge entity @s[scores={house=2},tag=cat] {CatType:1}
data merge entity @s[scores={house=3},tag=cat] {CatType:2}
data merge entity @s[scores={house=4},tag=cat] {CatType:3}

data merge entity @s[scores={house=1},tag=rabbit] {RabbitType:0}
data merge entity @s[scores={house=2},tag=rabbit] {RabbitType:1}
data merge entity @s[scores={house=3},tag=rabbit] {RabbitType:2}
data merge entity @s[scores={house=4},tag=rabbit] {RabbitType:3}
data merge entity @s[scores={house=5},tag=rabbit] {RabbitType:4}
data merge entity @s[scores={house=6},tag=rabbit] {RabbitType:5}

data merge entity @s[scores={house=1},tag=parrot] {Variant:0}
data merge entity @s[scores={house=2},tag=parrot] {Variant:1}
data merge entity @s[scores={house=3},tag=parrot] {Variant:2}
data merge entity @s[scores={house=4},tag=parrot] {Variant:3}
data merge entity @s[scores={house=5},tag=parrot] {Variant:4}

# Clothes Slot 1
execute as @s[scores={clothesSlot2ID=0}] run item replace entity @s armor.chest with minecraft:air
execute as @s[scores={clothesSlot2ID=1,house=1}] run item replace entity @s armor.chest with minecraft:leather_chestplate[minecraft:dyed_color=16735744]
execute as @s[scores={clothesSlot2ID=1,house=2}] run item replace entity @s armor.chest with minecraft:leather_chestplate[minecraft:dyed_color=7248624]
execute as @s[scores={clothesSlot2ID=1,house=3}] run item replace entity @s armor.chest with minecraft:leather_chestplate[minecraft:dyed_color=16770365]
execute as @s[scores={clothesSlot2ID=1,house=4}] run item replace entity @s armor.chest with minecraft:leather_chestplate[minecraft:dyed_color=8453952]
execute as @s[scores={clothesSlot2ID=1,house=5}] run item replace entity @s armor.chest with minecraft:leather_chestplate[minecraft:dyed_color=9408399]
execute as @s[scores={clothesSlot2ID=2}] run item replace entity @s armor.chest with minecraft:iron_chestplate
execute as @s[scores={clothesSlot2ID=3}] run item replace entity @s armor.chest with minecraft:golden_chestplate
execute as @s[scores={clothesSlot2ID=4}] run item replace entity @s armor.chest with minecraft:diamond_chestplate
execute as @s[scores={clothesSlot2ID=5}] run item replace entity @s armor.chest with minecraft:chainmail_chestplate


# Clothes Slot 2
execute as @s[scores={clothesSlot3ID=0}] run item replace entity @s armor.legs with minecraft:air
execute as @s[scores={clothesSlot3ID=1,house=1}] run item replace entity @s armor.legs with minecraft:leather_leggings[minecraft:dyed_color=16735744]
execute as @s[scores={clothesSlot3ID=1,house=2}] run item replace entity @s armor.legs with minecraft:leather_leggings[minecraft:dyed_color=7248624]
execute as @s[scores={clothesSlot3ID=1,house=3}] run item replace entity @s armor.legs with minecraft:leather_leggings[minecraft:dyed_color=16770365]
execute as @s[scores={clothesSlot3ID=1,house=4}] run item replace entity @s armor.legs with minecraft:leather_leggings[minecraft:dyed_color=8453952]
execute as @s[scores={clothesSlot3ID=1,house=5}] run item replace entity @s armor.legs with minecraft:leather_leggings[minecraft:dyed_color=9408399]
execute as @s[scores={clothesSlot3ID=2}] run item replace entity @s armor.legs with minecraft:iron_leggings
execute as @s[scores={clothesSlot3ID=3}] run item replace entity @s armor.legs with minecraft:golden_leggings
execute as @s[scores={clothesSlot3ID=4}] run item replace entity @s armor.legs with minecraft:diamond_leggings
execute as @s[scores={clothesSlot3ID=5}] run item replace entity @s armor.legs with minecraft:chainmail_leggings

# Clothes Slot 3
execute as @s[scores={clothesSlot1ID=0}] run item replace entity @s armor.feet with minecraft:air
execute as @s[scores={clothesSlot1ID=1}] run item replace entity @s armor.feet with minecraft:iron_boots
execute as @s[scores={clothesSlot1ID=2}] run item replace entity @s armor.feet with minecraft:golden_boots
execute as @s[scores={clothesSlot1ID=3}] run item replace entity @s armor.feet with minecraft:diamond_boots
execute as @s[scores={clothesSlot1ID=4}] run item replace entity @s armor.feet with minecraft:chainmail_boots
execute as @s[scores={clothesSlot1ID=5}] run item replace entity @s armor.feet with minecraft:leather_boots

