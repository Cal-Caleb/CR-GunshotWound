Standarized Setup with all Variants:
    * Download CR-Common, and add it to your resource list.
    * Ensure CR-Common is started before GSW. -- Note: Do not rename CR-Common.

Standalone Setup
    * Complete Standarized Setup.
    * Configure config.lua and the Datasets folder to your liking.
    * And your done.

Framework (ESX/QBCore) Setup
    * Complete Standarized Setup.

    * If you use the default esx/qb_ambulancejob:
        * Download the modified esx/qb_ambulancejob at https://github.com/FordPIU/qb-ambulancejob <-- Only for QBCore. You can use it as a guideline for ESX if needed. Idea is to gut the wound handling, while only maintaining the job portion.
        * Replace your esx/qb_ambulancejob with the modified esx/qb_ambulancejob. -- Note: the config file is not changed, feel free to copy over your configuration.
    * If you do not use the default esx/qb_ambulancejob:
        * You'll want to modify your ambulancejob.
        * Gut the wounding code, fully removing the wounding functionality.
        * Replace any revive/heal commands, you'll want to utilize GSW exports (see System/Exports) to hardkill effects upon heals.
        * Gut any medical item code, or disable GSWs medical system and replace medical item code to utilize GSW exports.
    
    * You will now need to modify any multichar you have.
    * Upon character logout, you'll want to call the event "CR_GSW_LOGOUT", and pass the source. Example: TriggerClientEvent("CR_GSW_LOGOUT", src)

    * Note: /GSW_Examine is the command to examine a persons wound. This system is temp, as 0.10.0 is a WIP, and will combine the Standalone and QB medical systems into 1.

    * For ESX Only:
    -->     * You will need to go threw every UE_*.lua file and edit it to ESX, and Systems/Medical_Framework