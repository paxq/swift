# Take player uuid, save file, and menu output as input
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).abilities[0] set from storage spicymenu:
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).abilities[1] set from storage spicymenu:
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).abilities[2] set from storage spicymenu:
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).abilities[3] set from storage spicymenu:
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).stats.str set from storage spicymenu:
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).stats.dex set from storage spicymenu:
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).stats.int set from storage spicymenu:
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).stats.def set from storage spicymenu:
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).stats.agi set from storage spicymenu:
$data modify storage swift:data playerdata[{UUID:$(UUID)}].$(character_slot).weapon set from storage spicymenu: