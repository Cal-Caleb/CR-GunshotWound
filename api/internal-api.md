---
description: >-
  List of functions that can be called natively inside the resource, either by
  added files, or ConfiurableFunctions.lua.
cover: ../.gitbook/assets/dream_TradingCard (1).jpg
coverY: 0
---

# 🍏 Internal API

#### <mark style="color:red;">**This section is unfinished, please be patient.**</mark>

## Functions in Effects/

### Blackout.lua

{% tabs %}
{% tab title="DoBlackoutToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoBlackoutToPed(targetEntity, weaponData, boneData, hitId)
```
{% endcode %}

_**Arguments**_\
[`targetEntity`](#user-content-fn-1)[^1]`,weaponData,`[`boneData`](#user-content-fn-2)[^2]`,hitId`\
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
[`targetEntity`](#user-content-fn-3)[^3]`,weaponData,`[`boneData`](#user-content-fn-4)[^4]`,drawBlood,`[`localizedHitCoords`](#user-content-fn-5)[^5]`,hitId`\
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

\`\`[`entity`](#user-content-fn-6)[^6]\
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
{% endtabs %}

{% tabs %}
{% tab title="ClearEntityBleedingWounds" %}
_**Example**_

{% code overflow="wrap" %}
```lua
ClearEntityBleedingWounds(entity)
```
{% endcode %}

_**Arguments**_

`entity`\
\
_**Description**_\
Clears all bleeding wounds of an entity, stopping the effect for the entity.\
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

\`\`[`entity`](#user-content-fn-7)[^7]\
\
_**Description**_\
Clears a single bleeding wound of a entity, either slowing blood loss, or ending blood loss.\
\
_**Function Info**_\
Client sided function. Not threaded at all.
{% endtab %}
{% endtabs %}

### BoneFracture.lua

{% tabs %}
{% tab title="DoBoneFractureToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoBoneFractureToPed(targetEntity, weaponData, boneData, hitId)
```
{% endcode %}

_**Arguments**_\
`targetEntity,`[`weaponData`](#user-content-fn-8)[^8]`,boneData,`[`hitId`](#user-content-fn-9)[^9]\
\
_**Description**_\
Triggers the effect "Bone Fracture" against the target entity.\
\
_**Function Info**_\
Client sided function. Not immediately threaded after call.\
This effect only effects players.
{% endtab %}
{% endtabs %}

### Concussion.lua

{% tabs %}
{% tab title="DoConcussionToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoConcussionToPed(targetEntity, weaponData, hitId)
```
{% endcode %}

_**Arguments**_\
`targetEntity,`[`weaponData`](#user-content-fn-10)[^10]`,hitId`\
\
_**Description**_\
Triggers the effect "Concussion" against the target entity.\
\
_**Function Info**_\
Client sided function. Not immediately threaded after call.
{% endtab %}
{% endtabs %}

### Damage.lua

{% tabs %}
{% tab title="DoDamageToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoDamageToPed(targetEntity, weaponData, boneData, distance, armorData, armorActive, hitId)
```
{% endcode %}

_**Arguments**_\
[`targetEntity`](#user-content-fn-11)[^11]`,weaponData,`[`boneData`](#user-content-fn-12)[^12]`,` `distance,` [`armorData`](#user-content-fn-13)[^13]`,` `armorActive,`[`hitId`](#user-content-fn-14)[^14]\
\
_**Description**_\
Triggers the effect "Damage" against the target entity.\
\
_**Function Info**_\
Client sided function. Not immediately threaded after call.
{% endtab %}
{% endtabs %}

### Paralyzation.lua

{% tabs %}
{% tab title="DoParalyzationToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoParalyzationToPed(targetEntity, weaponData, nil, hitCoords, hitId)
```
{% endcode %}

_**Arguments**_\
`targetEntity,`[`weaponData`](#user-content-fn-15)[^15]`,hitCoords,`[`hitId`](#user-content-fn-16)[^16]\
\
_**Description**_\
Triggers the effect "Paralyzation" against the target entity.\
\
_**Function Info**_\
Client sided function. Not immediately threaded after call.
{% endtab %}
{% endtabs %}

### Ragdoll.lua

{% tabs %}
{% tab title="DoRagdollToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoRagdollToPed(targetEntity, weaponData, boneData, armorData, armorActive, hitId)
```
{% endcode %}

_**Arguments**_\
`targetEntity,`[`weaponData`](#user-content-fn-17)[^17]`,boneData,` [`armorData`](#user-content-fn-18)[^18]`,` `armorActive,`[`hitId`](#user-content-fn-19)[^19]\
\
_**Description**_\
Triggers the effect "Ragdoll" against the target entity.\
\
_**Function Info**_\
Client sided function. Not immediately threaded after call.
{% endtab %}
{% endtabs %}

### Shock.lua

{% tabs %}
{% tab title="DoShockToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoShockToPed(targetEntity, weaponData, nil, hitId)
```
{% endcode %}

_**Arguments**_\
`targetEntity,`[`weaponData`](#user-content-fn-20)[^20]`,hitId`\
\
_**Description**_\
Triggers the effect "Shock" against the target entity.\
\
_**Function Info**_\
Client sided function. Not immediately threaded after call.
{% endtab %}
{% endtabs %}

### TBI.lua

{% tabs %}
{% tab title="DoTBIToPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
DoTBIToPed(targetEntity, weaponData, boneData, hitId)
```
{% endcode %}

_**Arguments**_\
[`targetEntity`](#user-content-fn-21)[^21]`,weaponData,`[`boneData`](#user-content-fn-22)[^22]`,hitId`\
\
_**Description**_\
Triggers the effect "TBI" against the target entity.\
\
_**Function Info**_\
Client sided function. Not immediately threaded after call.
{% endtab %}
{% endtabs %}

### TunnelVision.lua

{% tabs %}
{% tab title="TriggerTunnelVision" %}
_**Example**_

{% code overflow="wrap" %}
```lua
TriggerTunnelVision(targetEntity, weaponIndex, boneGroup, hitId)
```
{% endcode %}

_**Arguments**_\
[`targetEntity`](#user-content-fn-23)[^23]`,weaponIndex,`[`boneGroup`](#user-content-fn-24)[^24]`,hitId`\
\
_**Description**_\
Triggers the effect "TunnelVision" against the target entity.\
\
_**Function Info**_\
Client sided function. Not immediately threaded after call.
{% endtab %}
{% endtabs %}

## Functions in Systems/

## ClientUtils/

### Hardkill.lua

{% tabs %}
{% tab title="HardKillEffects" %}
_**Example**_

{% code overflow="wrap" %}
```lua
HardKillEffects(targetEntity)
```
{% endcode %}

_**Arguments**_\
[`targetEntity`](#user-content-fn-25)[^25]\
\
_**Description**_\
Terminates all active effects on the entity.\
This will also terminate visual effects and camera shaking, but <mark style="color:red;">not</mark> injured walking.\
Alternatively, you can use the export [#hardkillalleffects](exports.md#hardkillalleffects "mention") to call this externally.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="SetIndividualHardkill" %}
_**Example**_

{% code overflow="wrap" %}
```lua
SetIndividualHardkill(targetEntity, effectId)
```
{% endcode %}

_**Arguments**_\
`targetEntity,`[`effectId`](#user-content-fn-26)[^26]\
\
_**Description**_\
Terminates a specific effect on the entity.\
This will <mark style="color:red;">not</mark> terminate visual effects, camera shaking, or injured walking.\
Alternatively, you can use the export [#hardkillspecificeffect](exports.md#hardkillspecificeffect "mention") to call this externally.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="SearchThreads" %}
_**Example**_

{% code overflow="wrap" %}
```lua
SearchThreads(targetEntity, effectId)
```
{% endcode %}

_**Arguments**_\
`targetEntity,`[`effectId`](#user-content-fn-27)[^27]\
\
_**Description**_\
Used to terminate effect threads.\
This will not terminate bleedout, as bleedout uses it owns threading system separate from the rest of the effects.\
\
_**Function Info**_\
Client sided function. Not threaded.\
<mark style="color:red;">**This method is depreceated. Though in use, is due to be removed.**</mark>
{% endtab %}

{% tab title="InsertThread" %}
_**Example**_

{% code overflow="wrap" %}
```lua
InsertThread(targetEntity, effectId, threadId)
```
{% endcode %}

_**Arguments**_\
`targetEntity,`[`effectId`](#user-content-fn-28)[^28]`,threadId`\
\
_**Description**_\
Used to register threads from <mark style="color:red;">**((REF CRTHREAD))**</mark> to HardKills memory.\
This is automatically done when a new <mark style="color:red;">**((REF CRTHREAD))**</mark> is created.\
\
_**Function Info**_\
Client sided function. Not threaded.\
<mark style="color:red;">**This method is depreceated. Though in use, is due to be removed.**</mark>
{% endtab %}

{% tab title="GetAllActiveThreads" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local threads = GetAllActiveThreads()
```
{% endcode %}

\
_**Description**_\
Returns all threads HardKill has registered.\
\
_**Function Info**_\
Client sided function. Not threaded.\
<mark style="color:red;">**This method is depreceated. Though in use, is due to be removed.**</mark>
{% endtab %}
{% endtabs %}

### MiscFunctions.lua

{% tabs %}
{% tab title="GetNearestPed" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local ped = GetNearestPed(referenceEntity, shouldBeDead)
```
{% endcode %}

_**Arguments**_\
referenceEntity[^29] , shouldBeDead\
\
_**Description**_\
Returns the nearest entity to a reference entity. This entity must be within "NPMinDist" (under Config) from the reference entity.\
\
Alternatively, you can use [#getnearestpedtoentity](exports.md#getnearestpedtoentity "mention") or [#getnearestdeadpedtoentity](exports.md#getnearestdeadpedtoentity "mention") exports to call this function externally.\
\
Will return nil if there is no nearby entity.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetNearestPedToCoords" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local ped = GetNearestPedToCoords(ignoredPed, referenceCoords, shouldBeDead)
```
{% endcode %}

_**Arguments**_\
ignoredPed[^30] , referenceCoords , shouldBeDead[^31]\
\
_**Description**_\
Returns the nearest entity to the reference coords. This entity must be within "NPMinDist" (under Config) from the reference coords.\
\
Will return nil if there is no nearby entity.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetNearestMedicalVehicle" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local veh = GetNearestMedicalVehicle(someEntity)
```
{% endcode %}

\
_**Description**_\
Returns the nearest vehicle defined in Datasets/StandaloneSpecific/Vehicles.lua\
\
Has a non-configurable minimum distance of 10.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="LookupBoneGroup" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local boneGroupData = LookupBoneGroup(boneGroup)
```
{% endcode %}

_**Arguments**_\
boneGroup\
\
_**Description**_\
Returns the data defiend under "BoneIndexerGroup" (in Config) for the bone group.\
\
Alternatively, you can use the [#getbonegroupdata](exports.md#getbonegroupdata "mention") export to call this externally.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="LookupWeaponIndex" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local weaponIndexData = LookupWeaponIndex(weaponIndex)
```
{% endcode %}

_**Arguments**_\
weaponIndex[^32]\
\
_**Description**_\
Returns the data defiend under "WeaponIndexerGroup" (in Config) for the weapon index.\
\
Alternatively, you can use the [#getweaponindexdata](exports.md#getweaponindexdata "mention") export to call this externally.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}
{% endtabs %}

{% tabs %}
{% tab title="GetLocalTimeString" %}
_**Example**_

{% code overflow="wrap" %}
```lua
print(GetLocalTimeString())
```
{% endcode %}

\
_**Description**_\
Returns the local UTC time as a string.\
\
Alternatively, you can use [#getlocaltimeformatted](exports.md#getlocaltimeformatted "mention") export to call this function externally.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="NetIDFromEntity" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local netId = NetIDFromEntity(entity)
local netId = NetIdFromEntity(entity)
```
{% endcode %}

_**Arguments**_\
entity\
\
_**Description**_\
Returns the NetId for a entity.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="NetEntityFromID" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local entity = NetEntityFromID(netId)
local entity = NetEntityFromId(netId)
```
{% endcode %}

_**Arguments**_\
netId[^33]\
\
_**Description**_\
Returns the entity for a netId.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetGroundCoordsAtEntity" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local coords = GetGroundCoordsAtEntity(entity)
```
{% endcode %}

_**Arguments**_\
entity\
\
_**Description**_\
Returns the ground coords for a entity, or the entities coords if native failed.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="SetPedWalkStyle" %}
_**Example**_

{% code overflow="wrap" %}
```lua
SetPedWalkStyle(entity, animation)
```
{% endcode %}

_**Arguments**_\
entity[^34] , animation\
\
_**Description**_\
Loads and sets the entities movement clipset.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}
{% endtabs %}

{% tabs %}
{% tab title="SetPlayerDrunkShake" %}
_**Example**_

{% code overflow="wrap" %}
```lua
SetPlayerDrunkShake(entity, intensity)
```
{% endcode %}

_**Arguments**_\
entity[^35] , intensity[^36]\
\
_**Description**_\
Sets the players screen shake to drunk.\
Function will verify the entity is the playerPed.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="SetPedChancedRagdoll" %}
_**Example**_

{% code overflow="wrap" %}
```lua
SetPedChancedRagdoll(entity, chance, timings)
```
{% endcode %}

_**Arguments**_\
entity[^37] , [chance ](#user-content-fn-38)[^38], timings[^39]\
\
_**Description**_\
Sets the entity to have a chance and random durationed ragdoll.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetActiveLocalization" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local loc = GetActiveLocalization()
```
{% endcode %}

\
_**Description**_\
Gets the active localization language as defined in Config `Localization.Active`.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="Localize" %}
_**Example**_

{% code overflow="wrap" %}
```lua
Localize(string, keys, values)

local locString = Localize("Dummy string {W} replace{A}", {"W", "A"}, {"a", "."})

local locString = Localize("{A} should use the localization table.", {
"A"}, {19})
```
{% endcode %}

\
_**Arguments**_\
[string ](#user-content-fn-40)[^40], [keys ](#user-content-fn-41)[^41], values[^42]\
\
_**Description**_\
Localizes a string of text, or replaces multiple values.\
Keys are a table {} of multiple terms to search for, while values are what to replace that with.\
Values may be a string for declared replacement, while numbers reference the localization table inside of the Config file.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="Localization" %}
_**Example**_

{% code overflow="wrap" %}
```lua
Localization(localizationTableKey, keys, values)

local locString = Localization(15, {"You/Them"}, {19})
```
{% endcode %}

\
_**Arguments**_\
localizationTableKey[^43] , [keys ](#user-content-fn-44)[^44], values[^45]\
\
_**Description**_\
Localizes a string of text, or replaces multiple values. While like [#localize](internal-api.md#localize "mention"), this one will not accept a string input, but rather a integer to point to localization table inside of the Config file.\
Keys are a table {} of multiple terms to search for, while values are what to replace that with.\
Values may be a string for declared replacement, while numbers reference the localization table inside of the Config file.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}
{% endtabs %}

{% tabs %}
{% tab title="NLOCAL" %}
_**Example**_

{% code overflow="wrap" %}
```lua
NLOCAL(localizationTableKey, keys, values)

NLOCAL(15, {"You/Them"}, {19})
```
{% endcode %}

\
_**Arguments**_\
[localizationTableKey ](#user-content-fn-46)[^46], [keys ](#user-content-fn-47)[^47], values[^48]\
\
_**Description**_\
Localizes a string of text, or replaces multiple values, and sends it to CF\_NOTIFY(). While like [#localize](internal-api.md#localize "mention") and [#localization](internal-api.md#localization "mention"), this one will not return any value, but directly notify the client. Additionally, keys and values may be nil.\
Keys are a table {} of multiple terms to search for, while values are what to replace that with.\
Values may be a string for declared replacement, while numbers reference the localization table inside of the Config file.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetWeaponInfo" %}
_**Example**_

{% code overflow="wrap" %}
```lua
GetWeaponInfo(weaponHash)

local weaponInfo = GetWeaponInfo(weaponHash)
print(weaponInfo.Hash, weaponInfo.Index)
```
{% endcode %}

\
_**Arguments**_\
[weaponHash\
](#user-content-fn-49)[^49]\
_**Description**_\
Returns the hash, and the weapon group index.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetWeaponData" %}
_**Example**_

{% code overflow="wrap" %}
```lua
GetWeaponData(weaponHash, weaponInfo)

local weaponData = GetWeaponData(weaponHash, weaponInfo)
```
{% endcode %}

\
_**Arguments**_\
[weaponHash ](#user-content-fn-50)[^50], weaponInfo[^51]\
\
_**Description**_\
Returns the [weapon-data.md](../types-and-ids/weapon-data.md "mention") of a weapon hash.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetBoneData" %}
_**Example**_

{% code overflow="wrap" %}
```lua
GetBoneData(boneIndexNumber)

local boneData = GetBoneData(boneIndexNumber)
```
{% endcode %}

\
_**Arguments**_\
boneIndexNumber[^52]\
\
_**Description**_\
Returns the [bone-data.md](../types-and-ids/bone-data.md "mention") of a bone index.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetArmorData" %}
_**Example**_

{% code overflow="wrap" %}
```lua
GetArmorData(entity)

local armorData = GetArmorData(entity)
local body = armorData.Body
local helmet = armorData.Helmet
```
{% endcode %}

\
_**Arguments**_\
entity[^53]\
\
_**Description**_\
Returns the [armor-data.md](../types-and-ids/armor-data.md "mention") of a entity.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}
{% endtabs %}

{% tabs %}
{% tab title="RequestVehicle" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local vehicleData = RequestVehicle(vehicleModelHash)
```
{% endcode %}

\
_**Arguments**_\
vehicleModelHash[^54]\
\
_**Description**_\
Returns the data from Datasets/StandaloneSpecific/Vehicles.lua for the specific model hash.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="RequestMedicalTable" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local medicalData = RequestMedicalTable("HEADREST-IFAK")
```
{% endcode %}

\
_**Arguments**_\
string/medical item name\
\
_**Description**_\
Returns the data from Datasets/StandaloneSpecific/Medical.lua for the specific medical item.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="CreateMedicalTable" %}
<mark style="color:red;">**UNK/TBD**</mark>
{% endtab %}

{% tab title="RequestAllMedical" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local medData = RequestAllMedical()
```
{% endcode %}

\
_**Description**_\
Returns all the data from Datasets/StandaloneSpecific/Medical.lua.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="ColoredPrint" %}
_**Example**_

{% code overflow="wrap" %}
```lua
ColoredPrint(string, color)
ColoredPrint("Warning", "yellow")
```
{% endcode %}

\
_**Arguments**_\
string[^55] , color[^56]\
\
_**Description**_\
Prints a colored string to the console.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}
{% endtabs %}

{% tabs %}
{% tab title="SetPedPersistent" %}
_**Example**_

{% code overflow="wrap" %}
```lua
SetPedPersistent(entity)
```
{% endcode %}

\
_**Arguments**_\
entity[^57]\
\
_**Description**_\
Sets the entity to be persistent on onesync servers.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetOSTime" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local time = GetOSTime()
```
{% endcode %}

\
_**Description**_\
Returns the OS time in seconds. Unix Epoch.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}

{% tab title="GetNITableCount" %}
_**Example**_

{% code overflow="wrap" %}
```lua
local tableLength = GetNITableCount(stringKeyedTable)
```
{% endcode %}

\
_**Arguments**_\
table[^58]\
\
_**Description**_\
Returns the length of a string keyed table.\
\
_**Function Info**_\
Client sided function. Not threaded.
{% endtab %}
{% endtabs %}

1. [weapon-data.md](../types-and-ids/weapon-data.md "mention")\
   Alternatively, if you wish to pass dummy/custom data, this functions wants `wepData.Blackout.Times[boneGroup]`.
2. <mark style="color:red;">**((TBA))**</mark>
3. [weapon-data.md](../types-and-ids/weapon-data.md "mention")
4. A <mark style="color:blue;">true</mark> or <mark style="color:red;">false</mark> value, toggling if blood should be drawn on the ground.
5. <mark style="color:red;">**((TBA))**</mark>
6. The entity you want to get blood levels for.\
   The client does not need to own this entity.
7. The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.
8.  [bone-data.md](../types-and-ids/bone-data.md "mention")

    Alternatively, if you wish to pass dummy/custom data, this functions wants `dummy.BoneTable.BoneGroup = 3`

    The value assigned to bone group must be in the weapon data blackout times array if your using custom/dummy weapon data.
9. The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.
10. <mark style="color:red;">**((TBA))**</mark>
11. [weapon-data.md](../types-and-ids/weapon-data.md "mention")\
    Alternatively, if you wish to pass dummy/custom data, this functions wants `wepData.Damage.Damages[boneGroup]` and `wepData.Damage.DamageFalloffMulti`.
12. The distance between the shooter and the victim. Used in Damage Falloff calculations.\
    \
    May be nil if you don't pass damage falloff.\
    Or you may get the distance using ((REF)).
13. If the hit was to the armor. This can be retrieved by using <mark style="color:red;">**((TBA))**</mark>.
14. The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.
15. Hit coords localized to the entity.\
    Can be grabbed using ((REF)), or alternatively 0,0,0.\
    \
    Used to determine if the hit is on the spine.
16. The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.
17. [bone-data.md](../types-and-ids/bone-data.md "mention")

    Alternatively, if you wish to pass dummy/custom data, this functions wants `dummy.BoneTable.BoneGroup = 3`

    The value assigned to bone group must be in the weapon data blackout times array if your using custom/dummy weapon data.
18. If the hit was to the armor. This can be retrieved by using ((REF)).
19. The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.
20. <mark style="color:red;">**((TBA))**</mark>
21. [weapon-data.md](../types-and-ids/weapon-data.md "mention")\
    Alternatively, if you wish to pass dummy/custom data, this functions wants `wepData.TBI.Tomes[boneGroup]`.
22. <mark style="color:red;">**((TBA))**</mark>
23. WeaponIndex can be fetched using ((REF)).
24. <mark style="color:red;">**((TBA))**</mark>
25. The Target Entity does not need to be owned by the client triggering the function.
26. The Target Entity does not need to be owned by the client triggering the function.
27. The Target Entity does not need to be owned by the client triggering the function.
28. ((REF CRTHREAD))
29. If the entity you want should be deceased or not.\
    Will default to false if nil.
30. Coords to start our search from.
31. BoneGroup is under [bone-data.md](../types-and-ids/bone-data.md "mention").
32. Entity to get the NetId from.
33. Entity to get the coords from.
34. [https://docs.fivem.net/natives/?\_0xAF8A94EDE7712BEF](https://docs.fivem.net/natives/?\_0xAF8A94EDE7712BEF)

[^1]: The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.

[^2]: [bone-data.md](../types-and-ids/bone-data.md "mention")

    Alternatively, if you wish to pass dummy/custom data, this functions wants `dummy.BoneTable.BoneGroup = 3`

    The value assigned to bone group must be in the weapon data blackout times array if your using custom/dummy weapon data.

[^3]: The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.

[^4]: [bone-data.md](../types-and-ids/bone-data.md "mention")

[^5]: <mark style="color:red;">**((TBA))**</mark>\
    Alternatively, this can be nil.

[^6]: The entity you want to get blood levels for.\
    The client does not need to own this entity.

[^7]: The entity you want to get blood levels for.\
    The client does not need to own this entity.

[^8]: [weapon-data.md](../types-and-ids/weapon-data.md "mention")\
    Alternatively, if you wish to pass dummy/custom data, this functions wants `wepData.BoneFracture.Times[boneGroup]`.

[^9]: <mark style="color:red;">**((TBA))**</mark>

[^10]: [weapon-data.md](../types-and-ids/weapon-data.md "mention")\
    Alternatively, if you wish to pass dummy/custom data, this functions wants `wepData.BoneFracture.Times[boneGroup]`.

[^11]: The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.

[^12]: [bone-data.md](../types-and-ids/bone-data.md "mention")

    Alternatively, if you wish to pass dummy/custom data, this functions wants `dummy.BoneTable.BoneGroup = 3`

    The value assigned to bone group must be in the weapon data blackout times array if your using custom/dummy weapon data.

[^13]: [armor-data.md](../types-and-ids/armor-data.md "mention")\
    Alternatively, if you want to use custom/dummy data, this function wants `"armorData.DamageMultiplier"`.

[^14]: <mark style="color:red;">**((TBA))**</mark>

[^15]: [weapon-data.md](../types-and-ids/weapon-data.md "mention")\
    Alternatively, if you wish to pass dummy/custom data, this functions wants `wepData.Paralyzation.DeepPenetration`.

[^16]: <mark style="color:red;">**((TBA))**</mark>

[^17]: [weapon-data.md](../types-and-ids/weapon-data.md "mention")\
    Alternatively, if you wish to pass dummy/custom data, this functions wants `wepData.Ragdoll.Times[boneGroup]`.

[^18]: [armor-data.md](../types-and-ids/armor-data.md "mention")\
    Alternatively, if you want to use custom/dummy data, this function wants `armorData.RagdollTimeMultiplier`.

[^19]: <mark style="color:red;">**((TBA))**</mark>

[^20]: [weapon-data.md](../types-and-ids/weapon-data.md "mention")\
    Alternatively, if you wish to pass dummy/custom data, this functions wants `wepData.Shock.Intensity`.

[^21]: The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.

[^22]: [bone-data.md](../types-and-ids/bone-data.md "mention")

    Alternatively, if you wish to pass dummy/custom data, this functions wants `dummy.BoneTable.BoneGroup = 3`

    The value assigned to bone group must be in the weapon data blackout times array if your using custom/dummy weapon data.

[^23]: The Target Entity must be owned by client triggering the function. You can use <mark style="color:red;">**((TBA))**</mark> to check for this condition.

[^24]: BoneGroup is under [bone-data.md](../types-and-ids/bone-data.md "mention").

[^25]: The Target Entity does not need to be owned by the client triggering the function.

[^26]: [effect-ids.md](../types-and-ids/effect-ids.md "mention")

[^27]: [effect-ids.md](../types-and-ids/effect-ids.md "mention")\
    Alternatively it can be 255 as a wildcard for all effects.

[^28]: [effect-ids.md](../types-and-ids/effect-ids.md "mention")\
    Alternatively it can be 255 as a wildcard for all effects.

[^29]: Entity who's coords were using as a starting point for the search.

[^30]: This is a ped to skip over in search.\
    May be nil.

[^31]: If the entity you want should be deceased or not.\
    Will default to false if nil.

[^32]: WeaponIndex can be fetched using ((REF)).

[^33]: [#netidfromentity](internal-api.md#netidfromentity "mention")

[^34]: Entity to get the coords from.

[^35]: Entity to get the coords from.

[^36]: Float value for the intensity of the screen shake.

[^37]: Entity to get the coords from.

[^38]: Integer chance of the ragdoll happening.\
    Internal code prases it as a 1 in X chance.

[^39]: {Min, Max} table for duration of the ragdoll.\
    Time is in miliseconds.

[^40]: String of text to work on.

[^41]: A table of key terms to replace with values.

[^42]: Table of values to replace keys with.

[^43]: Integer pointing to string position inside of the localization table in Config.

[^44]: A table of key terms to replace with values.

[^45]: Table of values to replace keys with.

[^46]: Integer pointing to string position inside of the localization table in Config.

[^47]: A table of key terms to replace with values.

[^48]: Table of values to replace keys with.

[^49]: Hashkey of a valid weapon, or damage.

[^50]: Hashkey of a valid weapon, or damage.

[^51]: [#getweaponinfo](internal-api.md#getweaponinfo "mention")

[^52]: [https://docs.fivem.net/natives/?\_0xFB71170B7E76ACBA](https://docs.fivem.net/natives/?\_0xFB71170B7E76ACBA)

[^53]: The entity to get the data on.

[^54]: [https://docs.fivem.net/natives/?\_0x9F47B058362C84B5](https://docs.fivem.net/natives/?\_0x9F47B058362C84B5)

[^55]: The string to print

[^56]: Must be a color from the following list:\
    "red"\
    "green"\
    "yellow"\
    "blue"\
    "purple"\
    "white"\
    "dark\_blue"\
    "dark\_red"\
    "dark\_purple"

[^57]: Entity to set persistent.

[^58]: The table in count the length of.
