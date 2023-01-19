---
description: List of exports to be called from external resources. All exports are client.
coverY: 0
---

# ⚙ Exports

## Current Exports

### ExecuteHit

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
{% code overflow="wrap" %}
```lua
exports["CR-GunshotWound"]:RevivalOdds(entity)
```
{% endcode %}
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
exports["CR-GunshotWound"]:UpdateState(entity)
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

Resets a entities (p1) statebag to default GSW values.



## Deprecated Exports

