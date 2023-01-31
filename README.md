# 📃 Latest Changelog (9.4.0)

## **Additions**

> New File to have conditional revival\
> First iteration of documentation ([Link Here](https://gswdocs.calebsrealism.com))

## **Changes**

> Added configuration item for feature to be introduced in 9.5.0\
> Decrypted Keymappings (under Systems/ClientUtils)\
> Fixed a duplicate entry in exports\
> Fixed a bug with armor damage\
> Fixed a bug with thread termination\
> Fixed a bug with improper structuring\
> Fixed a bug with improper function calls

## Files to Update

{% tabs %}
{% tab title="To Replace" %}
* Systems/Death/Functions.lua
* Systems/Death/UE\_OnDeath.lua
* Systems/ClientUtils/Keymappings.lua
* Systems/ClientUtils/HardKill.lua
* Systems/Exports.lua
* Systems/ConfigurableFunctions.lua
* Effects/Damage.lua
* Config.lua <--- Config.Analytics
{% endtab %}

{% tab title="New Files" %}
* Systems/Death/UE\_Functions.lua
{% endtab %}

{% tab title="Removed Files" %}

{% endtab %}
{% endtabs %}
