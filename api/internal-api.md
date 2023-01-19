---
description: >-
  List of functions that can be called natively inside the resource, either by
  added files, or ConfiurableFunctions.lua.
cover: ../.gitbook/assets/dream_TradingCard (1).jpg
coverY: 0
---

# 🍏 Internal API

## Functions in Effects/

### Blackout.lua

{% tabs %}
{% tab title="DoBlackoutToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoBlackoutToPed(targetEntity, weaponData, boneData)
```
{% endcode %}

_**Arguments**_\
[`targetEntity`](#user-content-fn-1)[^1]`,`[`weaponData`](#user-content-fn-2)[^2]`,`[`boneData`](#user-content-fn-3)[^3]\
\
_**Description**_\
Triggers the effect "Blackout" against the target entity.\
\
_**Function Info**_\
Client sided function. Not immediately threaded after call.
{% endtab %}
{% endtabs %}

### Bleedout.lua

{% tabs %}
{% tab title="DoBleedoutToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoBleedoutToPed(targetEntity, weaponData, boneData, drawBlood, localizedHitCoords, hitId)
```
{% endcode %}

_**Arguments**_\
[`targetEntity`](#user-content-fn-4)[^4]`,`[`weaponData`](#user-content-fn-5)[^5]`,`[`boneData`](#user-content-fn-6)[^6]`,`[`drawBlood`](#user-content-fn-7)[^7]`,`[`localizedHitCoords`](#user-content-fn-8)[^8]`,`[`hitId`](#user-content-fn-9)[^9]\
\
_**Description**_\
Triggers the effect "Bleedout" against the target entity.\
\
_**Function Info**_\
Client sided function. Not threaded at all.
{% endtab %}

{% tab title="GetEntityBloodLevels" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local bloodLevel = GetEntityBloodLevels(entity)
```
{% endcode %}

_**Arguments**_

``[`entity`](#user-content-fn-10)[^10]\
\
_**Description**_\
Returns the blood levels as a int for a entity.\
\
_**Function Info**_\
Client sided function. Not threaded at all.
{% endtab %}

{% tab title="GetPendingDecals" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local pendingDecals = GetPendingDecals()
```
{% endcode %}

_**Description**_\
Returns a table of pending decals for blood on the ground. This table is used to avoid network overflows, by queing all the decal positions and sending multiple at once.\
\
_**Function Info**_\
Client sided function. Not threaded at all.
{% endtab %}

{% tab title="ResetPendingDecals" %}
_**Example**_

{% code overflow="wrap" %}
```lua
ResetPendingDecals()
```
{% endcode %}

_**Description**_\
Empties the table for pending blood decals, cancelling them from being drawn.\
\
_**Function Info**_\
Client sided function. Not threaded at all.
{% endtab %}

{% tab title="GetBleedingEntities" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local bleedingEnts = GetBleedingEntities()
```
{% endcode %}

_**Description**_\
Returns a table of all entities that are actively bleeding. This table is indexed by entity net id, and the value is all of the entities [bleed-data.md](../types-and-ids/bleed-data.md "mention")\
\
_**Function Info**_\
Client sided function. Not threaded at all.
{% endtab %}

{% tab title="ClearEntityBleedingWounds" %}
_**Example**_

{% code overflow="wrap" %}
```lua
ClearEntityBleedingWounds(entity)
```
{% endcode %}

_**Arguments**_

``[`entity`](#user-content-fn-11)[^11]\
\
_**Description**_\
Clears all bleeding wounds of a entity, stopping the effect for the entity.\
\
_**Function Info**_\
Client sided function. Not threaded at all.
{% endtab %}

{% tab title="ClearEntityBleedingWound" %}
_**Example**_

{% code overflow="wrap" %}
```lua
ClearEntityBleedingWound(entity)
```
{% endcode %}

_**Arguments**_

``[`entity`](#user-content-fn-12)[^12]\
\
_**Description**_\
Clears a single bleeding wound of a entity, either slowing blood loss, or ending blood loss.\
\
_**Function Info**_\
Client sided function. Not threaded at all.
{% endtab %}
{% endtabs %}



[^1]: The Target Entity must be owned by client triggering the export. You can use ((REF)) to check for this condition.

[^2]: [weapon-data.md](../types-and-ids/weapon-data.md "mention")\
    Alternatively, if you wish to pass dummy/custom data, this functions wants `"wepData.Blackout.Times[boneGroup]"`.

[^3]: [bone-data.md](../types-and-ids/bone-data.md "mention")

    Alternatively, if you wish to pass dummy/custom data, this functions wants `"dummy.BoneTable.BoneGroup = 3"`

    The value assigned to bone group must be in the weapon data blackout times array if your using custom/dummy weapon data.

[^4]: The Target Entity must be owned by client triggering the export. You can use ((REF)) to check for this condition.

[^5]: [weapon-data.md](../types-and-ids/weapon-data.md "mention")

[^6]: [bone-data.md](../types-and-ids/bone-data.md "mention")

[^7]: A <mark style="color:blue;">true</mark> or <mark style="color:red;">false</mark> value, toggling if blood should be drawn on the ground.

[^8]: ((REF))\
    Alternatively, this can be nil.

[^9]: ((REF)) ((FILL))

[^10]: The entity you want to get blood levels for.\
    The client does not need to own this entity.

[^11]: The entity you want to get blood levels for.\
    The client does not need to own this entity.

[^12]: The entity you want to get blood levels for.\
    The client does not need to own this entity.
