execute unless predicate aspects:item/focus/shulk/held_item_placable run return run playsound entity.ender_eye.death player
execute align xyz run kill @n[distance=..0.1,tag=aspects.shulk.camouflage_block]
execute align xyz run summon minecraft:block_display ~ ~ ~ {Tags:["this","aspects.shulk.camouflage_block"]}
execute align xyz run summon armor_stand ~ ~ ~ {Tags:["aspects.shulk.camouflage_block"],Invisible:1b,Marker:1b,NoBasePlate:1b,Small:1b,DisabledSlots:4144959,equipment:{head:{id:"minecraft:poisonous_potato",components:{"minecraft:item_model":"minecraft:air",enchantments:{"aspects:focus/shulk/camouflage/check_and_destroy":1}}}}}
execute align xyz run data modify entity @n[distance=..0.1,tag=this] block_state.Name set from entity @s SelectedItem.id
execute as @n[distance=..0.1,tag=this] run tag @s remove this
function aspects:item/focus/shulk/camouflage/back_home_advancement

