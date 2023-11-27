Citizen.CreateThread(function()
    while true do
        Wait(0)

        local activeEffects = GetActiveEffects()

        for effectId, effectData in pairs(activeEffects) do
            -- Data Verification
            if effectData.storage.__UID__ ~= effectData.storageUID then
                error("Effect #" ..
                    effectId ..
                    " has differing storageUIDs. Effect is supposed to have UID " ..
                    effectData.storageUID ..
                    ", but instead storage has " ..
                    effectData.storage.__UID__ .. ". Last Updater was " .. effectData.storage.__LUS__)
            end

            -- Check that perFrame is ready
            if not effectData.perFrameReady then
                goto skip
            end

            -- Handle the End Conditions
            if effectData.endConditions then
                local endConditionsValue = effectData.endConditions(effectData)

                if type(endConditionsValue) == "string" then
                    -- Log that conditions have been met
                    CLog("dark_red", "Effect #: " ..
                        effectId .. " has been terminated by end conditions, with message: " .. endConditionsValue)

                    -- Terminate
                    TerminateEffectById(effectId, "see above termination log.")

                    -- And skip to the next effect
                    goto skip
                end
            else
                warn("Effect: " ..
                    effectData.name ..
                    " does not have end conditions. This is dangerous, and can lead to the effect being permament.")
            end


            -- Duration termination check
            if effectData.flagsSet.endOnDurationReach then
                if effectData.storage.endTime == nil then
                    -- warn, as the flag is on, but no data is stored?
                    warn("Effect: " ..
                        effectData.name ..
                        " has flag 'endOnDurationReach' on, but never set endTime? Terminated as a precaution.")

                    -- Terminate
                    TerminateEffectById(effectId, "precautionary, see warn.")

                    -- And skip to the next effect
                    goto skip
                end

                if GetGameTimer() >= effectData.storage.endTime then
                    -- Log the termination
                    CLog("dark_red",
                        "Terminating effect #: " .. effectId .. " due to flag 'endOnDurationReach', and time expiring.")

                    -- Terminate
                    TerminateEffectById(effectId, "duration reached")

                    -- And skip to the next effect
                    goto skip
                end
            end

            -- Handle the perFrame call
            effectData.callPerFrame(effectData)

            -- Skip goto so we can skip to the next effect
            ::skip::
        end
    end
end)
