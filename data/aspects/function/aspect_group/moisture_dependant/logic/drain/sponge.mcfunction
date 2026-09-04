advancement revoke @s only aspects:aspect_group/moisture/drain/sponge

# Drain Moisture when damaged by Sponge
scoreboard players remove @s aspects.aspect_group.moisture_dependant.current 150
function aspects:aspect_group/moisture_dependant/logic/bossbar/update

# Consume the Sponge
execute on attacker at @s run item modify entity @s weapon.mainhand aspectlib:consume/1

# Give Wet Sponge
data modify storage aspectlib:cache temp.item_modifier set value {type:"minecraft:sequence",functions:[{type:"minecraft:set_components",components:{"minecraft:item_model":"minecraft:wet_sponge"}},{type:"minecraft:set_item",item:"minecraft:wet_sponge"},{type:"minecraft:set_count",count:1}]}
execute on attacker at @s run function aspectlib:utility/summon_item_macro with storage aspectlib:cache temp
