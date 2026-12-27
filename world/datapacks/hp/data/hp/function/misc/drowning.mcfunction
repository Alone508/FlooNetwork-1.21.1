# This used to be a spell but we changed it to a potion, so some of the scoreboard and tag names don't make that much sense

execute as @s[tag=usingRespiratioPotion] run scoreboard players set @s air 300

# Effects
execute as @s[tag=!showingDrowningBar,tag=isDrowning] run function hp:misc/update_bossbars
execute as @s[tag=!showingDrowningBar,tag=isDrowning] run tag @s add showingDrowningBar
execute as @s[tag=isDrowning,tag=showTrackedQuest] run tag @s remove showTrackedQuest

execute as @s[scores={air=300,trackedQuestID=1..,questQueue=0},tag=!stunnedByDarkSpirit,tag=!stunnedByMandrake,tag=!inLumosTransitionArea,tag=!inLumosAir,tag=isDrowning] run tag @s add silentQuestAnimation
execute as @s[scores={air=300,trackedQuestID=1..,questQueue=0},tag=!stunnedByDarkSpirit,tag=!stunnedByMandrake,tag=!inLumosTransitionArea,tag=!inLumosAir,tag=isDrowning] run tag @s remove showingTrackedQuest
execute as @s[scores={air=300,trackedQuestID=1..,questQueue=0},tag=!stunnedByDarkSpirit,tag=!stunnedByMandrake,tag=!inLumosTransitionArea,tag=!inLumosAir,tag=isDrowning] run tag @s add showTrackedQuest
execute as @s[scores={air=300},tag=!inLumosTransitionArea,tag=!inLumosAir,tag=isDrowning] run tag @s add exitDrowningState
execute as @s[scores={air=300},tag=!inLumosTransitionArea,tag=!inLumosAir,tag=exitDrowningState] run tag @s remove isDrowning
execute as @s[scores={air=300},tag=!inLumosTransitionArea,tag=!inLumosAir,tag=exitDrowningState] run tag @s remove showingDrowningBar
execute as @s[scores={air=300},tag=!inLumosTransitionArea,tag=!inLumosAir,tag=exitDrowningState] run function hp:misc/update_bossbars
execute as @s[scores={air=300},tag=!inLumosTransitionArea,tag=!inLumosAir,tag=exitDrowningState] run tag @s remove exitDrowningState

execute at @s[tag=isDrowning,scores={air=150..299},tag=!inLumosAir,tag=!lumosScreenFade] run effect clear @s minecraft:nausea
execute at @s[tag=isDrowning,scores={air=119},tag=!inLumosAir,tag=!lumosScreenFade] run effect give @s minecraft:nausea 10 1 true
execute at @s[tag=isDrowning,scores={air=105},tag=!inLumosAir,tag=!lumosScreenFade] anchored eyes run particle minecraft:bubble ^ ^ ^1 0.2 0.2 0.2 0.1 10 normal
execute at @s[tag=isDrowning,scores={air=80},tag=!inLumosAir,tag=!lumosScreenFade] anchored eyes run particle minecraft:bubble ^ ^ ^1 0.2 0.2 0.2 0.1 10 normal
execute at @s[tag=isDrowning,scores={air=60},tag=!inLumosAir,tag=!lumosScreenFade] anchored eyes run particle minecraft:bubble ^ ^ ^1 0.2 0.2 0.2 0.1 10 normal
execute at @s[tag=isDrowning,scores={air=95..},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":23}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=23,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=90..94},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":12}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=12,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=85..89},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":11}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=11,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=80..84},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":10}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=10,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=75..79},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":9}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=9,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=70..74},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":8}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=8,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=65..69},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":7}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=7,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=60..64},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":6}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=6,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=55..59},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":5}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=5,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=50..54},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":4}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=4,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=45..49},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":3}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=3,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=40..44},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":2}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=2,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=35..39},tag=!inLumosAir,tag=!lumosScreenFade,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":1}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=1,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=30..34},tag=!inLumosAir,tag=!lumosScreenFade] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:damage=0] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=0,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute at @s[tag=isDrowning,scores={air=..1},tag=!inLumosAir,tag=!lumosScreenFade,tag=!inProperCutScene,tag=!inResetPoint] run function hp:respawn/init_respawn


# Bossbar
# execute as @s[tag=isDrowning,scores={tmp=10..}] store result score @s air run scoreboard players get @s tmp
# execute as @s[tag=isDrowning] run scoreboard players set @s tmp 3
execute as @s[tag=isDrowning] run scoreboard players operation @s tmp = @s air
execute as @s[tag=isDrowning] run scoreboard players add @s tmp 300
# execute as @s[tag=isDrowning] run tellraw @a {"score":{"name":"@s","objective":"tmp"}}


execute as @s[tag=isDrowning,scores={playerID=1}] store result bossbar minecraft:player1enemy value run scoreboard players get @s tmp
execute as @s[tag=isDrowning,scores={playerID=2}] store result bossbar minecraft:player2enemy value run scoreboard players get @s tmp
execute as @s[tag=isDrowning,scores={playerID=3}] store result bossbar minecraft:player3enemy value run scoreboard players get @s tmp
execute as @s[tag=isDrowning,scores={playerID=4}] store result bossbar minecraft:player4enemy value run scoreboard players get @s tmp




# Get spell duration - Can't be a timer since you might run on a lower tickrate if your computer is struggling.
scoreboard players set @s tmp 0
scoreboard players set @s respiratioTime 0


execute if data entity @s active_effects[{id:"minecraft:water_breathing"}] store result score @s respiratioTime run data get entity @s active_effects[{id:"minecraft:water_breathing"}].duration


















execute as @s[scores={respiratioTime=0},tag=usingRespiratioPotion] run tag @s remove usingRespiratioPotion
