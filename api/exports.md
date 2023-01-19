---
description: List of exports to be called from external resources. All exports are client.
cover: ../.gitbook/assets/dream_TradingCard.jpg
coverY: 310
---

# ⚙ Exports

## Current Exports

### ExecuteHit

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('ExecuteHit', function(p1, p2, p3)
    return ExternalExecHit(p1, p2, p3)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports["CR-GunshotWound"]:ExecuteHit(victimPed, shooterPed, `WEAPON_PISTOL`)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Manually execute a hit against a ped.\
Requires a victim entity (p1), a shooter/suspect entity (p2), and a weapon hash (p3).\
None of the variables may be nil.\
\
With those 3 parameters, internally the script will fill in the blanks. Such as distance between victim & shooter/suspect, and damaged bone by the last damaged bone of the victim.\
\
\
**The victim must be owned by the client who you're executing the hit with, or else GSW will cancel the hit.**



### Revive

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('Revive', function(p1)
    return PlayerRevivingThemself(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:Revive(deadPed)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Programical way to revive a entity. You need to manually ensure that the entity is deceased.\
Requires a deceased entity (p1).\
\
**The deceased entity must be owned by the client who you're executing the hit with, or you will experience bugs.**\
**Death System and Player Self Revival must be enabled for the function to work.**



### ReviveNearest

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('ReviveNearest', function(p1)
    return PlayerRevivingAnother(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:ReviveNearest(referencePed)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Programical way to revive a entity, using a reference entity. You need to manually ensure that the entity is deceased.\
Requires a entity (p1) to use a reference.\
\
**The deceased entity must be owned by the client who you're executing the hit with, or you will experience bugs.**\
**Death System must be enabled, and the client you pick to run this export must be allowed to revive others (defined under UE\_Functions.lua), for the function to work.**



### RevivalOdds

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('RevivalOdds', function(p1)
    return GetRevivalChances(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
<pre class="language-lua" data-overflow="wrap"><code class="lang-lua"><strong>local shouldDie = exports["CR-GunshotWound"]:RevivalOdds(entity)
</strong></code></pre>
{% endtab %}
{% endtabs %}

Returns a true or false value based on if the inputed entity should survive a revival or not.\
Odds are based on time since death, blood list, and the total severity of damages based on bone and weapon groups.\
\
The entity does not need to be deceased, but may cause unexpected behavior if called on an alive entity.



### UpdateState

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('UpdateState', function(p1, p2, p3)
    return UpdateState(p1, p2, p3)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:UpdateState(entity, "age", 52)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Updates a state for a entity, utilizing GSW's internal system for buffering.\
Requires the entity (p1), state name (p2), and new state value (p3).



### FreshState

{% tabs %}
{% tab title="Export Function" %}
```lua
exports('FreshState', function(p1)
    return FreshStateBag(p1)
end)
```
{% endtab %}

{% tab title="Example" %}
```lua
exports["CR-GunshotWound"]:FreshState(entity)
```
{% endtab %}
{% endtabs %}

Resets a entities (p1) statebag to default GSW values.\
This resets blood levels, wipes injuries, but it will <mark style="color:red;">not</mark> clear effects.



### AddToDR

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('AddToDR', function(p1, p2, p3)
    return UpdateDRData(p1, p2, p3)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:AddToDR(playerEntity, 2, 6)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Adds a new entry to a entities damage record.\
Requires a entity (p1), a bone group index (p2) and a weapon group index (p3).



### SetEntityPersistent

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('SetEntityPersistent', function(p1)
    return SetPedPersistent(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:SetEntityPersistent(entity)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Sets a onesync entity to be persistent throughout the map, allowing the client to access it at all times, and disabling despawning.



### GetNearestDeadPedToEntity

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('GetNearestDeadPedToEntity', function(p1)
    return GetNearestPed(p1, true)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local deadEntity = exports["CR-GunshotWound"]:GetNearestDeadPedToEntity(entity)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Gets the nearest dead entity to a reference entity. Requires the dead entity to be within the "NPMinDist" distance defined in config.\
If there is no entity within that distance, it will return nil.



### GetNearestPedToEntity

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('GetNearestPedToEntity', function(p1)
    return GetNearestPed(p1, false)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local entity = exports["CR-GunshotWound"]:GetNearestPedToEntity(entity)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Gets the nearest entity (dead or alive) to a reference entity. Requires the entity to be within the "NPMinDist" distance defined in config.\
If there is no entity within that distance, it will return nil.



### GetLocalTimeFormatted

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('GetLocalTimeFormatted', function()
    return GetLocalTimeString()
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local time = exports["CR-GunshotWound"]:GetLocalTimeFormatted()
print(time)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Returns the local time as a string for printing.



### GetBoneGroupData

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('GetBoneGroupData', function(p1)
    return LookupBoneGroup(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local bonData = exports["CR-GunshotWound"]:GetBoneGroupData(2)
print(bonData.WoundSeverity)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Returns the bone group data for a bone group index (p1). Returns data such as Wound Severity, and Plain Text Print.\
\
Returns data as a table, directly from "BoneIndexerGroup" in config.



### GetWeaponIndexData

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('GetWeaponIndexData', function(p1)
    return LookupWeaponIndex(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local wepData = exports["CR-GunshotWound"]:GetWeaponIndexData(4)
print(wepData.ShouldHaveImpact)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Returns the weapon group data for a weapon group index (p1). Returns data such as Wound Severity, Plain Text Print, Fatal Headshot, and if the wound should have a impact.\
\
Returns data as a table, directly from "WeaponIndexerGroup" in config.



### HardkillAllEffects

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('HardkillAllEffects', function(p1)
    return HardKillEffects(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:HardkillAllEffects(playerPed)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Terminates all active effects for a entity (p1) using GSW's Hardkill System.\
\
This will <mark style="color:red;">not</mark> reset movement clipset (drunk/injured walk), or reset statebags.



### HardkillSpecificEffect

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('HardkillSpecificEffect', function(p1, p2)
    return SetIndividualHardkill(p1, p2)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:HardkillSpecificEffect(playerPed, 4)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Terminates a specific active effect (p2) for a entity (p1) using GSW's Hardkill System.\
\
This will <mark style="color:red;">not</mark> reset movement clipset (drunk/injured walk), or reset statebags.\
\
The active effect must be defined by [effect-ids.md](../types-and-ids/effect-ids.md "mention").



### DeathReset

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports("DeathReset", function(p1)
    HardKillEffects(p1)
    ResetPedMovementClipset(p1, 0.0)
    FreshStateBag(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:DeathReset(deadPed)
```
{% endcode %}
{% endtab %}
{% endtabs %}

A combined export to assist with compatability. Kills all effects, resets movement clipset, and gives the entity (p1) a fresh statebag.\
Should be used upon a revival event.







## Deprecated Exports

Do not use these exports. They are unsupported, and may be removed in a future update.

### CRGSW\_ExecuteHit

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_ExecuteHit', function(p1, p2, p3)
    return ExternalExecHit(p1, p2, p3)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports["CR-GunshotWound"]:CRGSW_ExecuteHit(victimPed, shooterPed, `WEAPON_PISTOL`)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Manually execute a hit against a ped.\
Requires a victim entity (p1), a shooter/suspect entity (p2), and a weapon hash (p3).\
None of the variables may be nil.\
\
With those 3 parameters, internally the script will fill in the blanks. Such as distance between victim & shooter/suspect, and damaged bone by the last damaged bone of the victim.\
\
\
**The victim must be owned by the client who you're executing the hit with, or else GSW will cancel the hit.**



### CRGSW\_Revive

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_Revive', function(p1)
    return PlayerRevivingThemself(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:CRGSW_Revive(deadPed)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Programical way to revive a entity. You need to manually ensure that the entity is deceased.\
Requires a deceased entity (p1).\
\
**The deceased entity must be owned by the client who you're executing the hit with, or you will experience bugs.**\
**Death System and Player Self Revival must be enabled for the function to work.**



### CRGSW\_ReviveNearest

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_ReviveNearest', function(p1)
    return PlayerRevivingAnother(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:CRGSW_ReviveNearest(referencePed)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Programical way to revive a entity, using a reference entity. You need to manually ensure that the entity is deceased.\
Requires a entity (p1) to use a reference.\
\
**The deceased entity must be owned by the client who you're executing the hit with, or you will experience bugs.**\
**Death System must be enabled, and the client you pick to run this export must be allowed to revive others (defined under UE\_Functions.lua), for the function to work.**



### CRGSW\_RevivalOdds

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_RevivalOdds', function(p1)
    return GetRevivalChances(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
<pre class="language-lua" data-overflow="wrap"><code class="lang-lua"><strong>local shouldDie = exports["CR-GunshotWound"]:CRGSW_RevivalOdds(entity)
</strong></code></pre>
{% endtab %}
{% endtabs %}

Returns a true or false value based on if the inputed entity should survive a revival or not.\
Odds are based on time since death, blood list, and the total severity of damages based on bone and weapon groups.\
\
The entity does not need to be deceased, but may cause unexpected behavior if called on an alive entity.



### CRGSW\_UpdateState

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_UpdateState', function(p1, p2, p3)
    return UpdateState(p1, p2, p3)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:CRGSW_UpdateState(entity, "age", 52)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Updates a state for a entity, utilizing GSW's internal system for buffering.\
Requires the entity (p1), state name (p2), and new state value (p3).



### CRGSW\_FreshState

{% tabs %}
{% tab title="Export Function" %}
```lua
exports('CRGSW_FreshState', function(p1)
    return FreshStateBag(p1)
end)
```
{% endtab %}

{% tab title="Example" %}
```lua
exports["CR-GunshotWound"]:CRGSW_FreshState(entity)
```
{% endtab %}
{% endtabs %}

Resets a entities (p1) statebag to default GSW values.\
This resets blood levels, wipes injuries, but it will <mark style="color:red;">not</mark> clear effects.



### CRGSW\_AddToDR

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_AddToDR', function(p1, p2, p3)
    return UpdateDRData(p1, p2, p3)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:CRGSW_AddToDR(playerEntity, 2, 6)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Adds a new entry to a entities damage record.\
Requires a entity (p1), a bone group index (p2) and a weapon group index (p3).



### CRGSW\_SetEntityPersistent

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_SetEntityPersistent', function(p1)
    return SetPedPersistent(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:CRGSW_SetEntityPersistent(entity)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Sets a onesync entity to be persistent throughout the map, allowing the client to access it at all times, and disabling despawning.



### CRGSW\_GetNearestDeadPedToEntity

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_GetNearestDeadPedToEntity', function(p1)
    return GetNearestPed(p1, true)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local deadEntity = exports["CR-GunshotWound"]:CRGSW_GetNearestDeadPedToEntity(entity)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Gets the nearest dead entity to a reference entity. Requires the dead entity to be within the "NPMinDist" distance defined in config.\
If there is no entity within that distance, it will return nil.



### CRGSW\_GetNearestPedToEntity

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_GetNearestPedToEntity', function(p1)
    return GetNearestPed(p1, false)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local entity = exports["CR-GunshotWound"]:CRGSW_GetNearestPedToEntity(entity)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Gets the nearest entity (dead or alive) to a reference entity. Requires the entity to be within the "NPMinDist" distance defined in config.\
If there is no entity within that distance, it will return nil.



### CRGSW\_GetLocalTimeFormatted

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_GetLocalTimeFormatted', function()
    return GetLocalTimeString()
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local time = exports["CR-GunshotWound"]:CRGSW_GetLocalTimeFormatted()
print(time)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Returns the local time as a string for printing.



### CRGSW\_GetBoneGroupData

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_GetBoneGroupData', function(p1)
    return LookupBoneGroup(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local bonData = exports["CR-GunshotWound"]:CRGSW_GetBoneGroupData(2)
print(bonData.WoundSeverity)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Returns the bone group data for a bone group index (p1). Returns data such as Wound Severity, and Plain Text Print.\
\
Returns data as a table, directly from "BoneIndexerGroup" in config.



### CRGSW\_GetWeaponIndexData

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_GetWeaponIndexData', function(p1)
    return LookupWeaponIndex(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
local wepData = exports["CR-GunshotWound"]:CRGSW_GetWeaponIndexData(4)
print(wepData.ShouldHaveImpact)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Returns the weapon group data for a weapon group index (p1). Returns data such as Wound Severity, Plain Text Print, Fatal Headshot, and if the wound should have a impact.\
\
Returns data as a table, directly from "WeaponIndexerGroup" in config.



### CRGSW\_HardkillAllEffects

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_HardkillAllEffects', function(p1)
    return HardKillEffects(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:CRGSW_HardkillAllEffects(playerPed)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Terminates all active effects for a entity (p1) using GSW's Hardkill System.\
\
This will <mark style="color:red;">not</mark> reset movement clipset (drunk/injured walk), or reset statebags.



### CRGSW\_HardkillSpecificEffect

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports('CRGSW_HardkillSpecificEffect', function(p1, p2)
    return SetIndividualHardkill(p1, p2)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:CRGSW_HardkillSpecificEffect(playerPed, 4)
```
{% endcode %}
{% endtab %}
{% endtabs %}

Terminates a specific active effect (p2) for a entity (p1) using GSW's Hardkill System.\
\
This will <mark style="color:red;">not</mark> reset movement clipset (drunk/injured walk), or reset statebags.\
\
The active effect must be defined by [effect-ids.md](../types-and-ids/effect-ids.md "mention").



### CRGSW\_DeathReset

{% tabs %}
{% tab title="Export Function" %}
{% code overflow="wrap" lineNumbers="true" %}
```lua
exports("CRGSW_DeathReset", function(p1)
    HardKillEffects(p1)
    ResetPedMovementClipset(p1, 0.0)
    FreshStateBag(p1)
end)
```
{% endcode %}
{% endtab %}

{% tab title="Example" %}
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:CRGSW_DeathReset(deadPed)
```
{% endcode %}
{% endtab %}
{% endtabs %}

A combined export to assist with compatability. Kills all effects, resets movement clipset, and gives the entity (p1) a fresh statebag.\
Should be used upon a revival event.

