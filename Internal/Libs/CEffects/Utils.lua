---Validate flags that require other flags
---@param flags table
---@param effectName string
local function validateFlags(flags, effectName)
    -- End on Duration without Has Duration
    if flags.endOnDurationReach and not flags.hasDuration then
        error("Effect: " ..
            effectName .. " has Flag 'end on duration reach' set true, but flag 'has duration' set false.")
    end

    -- Add Duration without Has Duration
    if flags.addDuration and not flags.hasDuration then
        error("Effect: " ..
            effectName .. " has Flag 'add duration' set true, but flag 'has duration' set false.")
    end

    -- Has Duration and Call Once
    if flags.addDuration and flags.onlyCallOnce then
        error("Effect: " ..
            effectName .. " has Flag 'addDuration' and flag 'onlyCallOnce' both set true, despite being incompatible.")
    end

    -- Custom Combine and Add Duration
    if flags.customCombine and flags.addDuration then
        error("Effect: " ..
            effectName .. " has Flag 'customCombine' and flag 'addDuration' both set true, despite being incompatible.")
    end
end

---------------------------------------------------------------------------
---------------------------------------------------------------------------

---Get a named table of which flags are on
---@param effectDataFlags table
---@param effectName string
---@return table<string, boolean> flags
function GetEffectFlagsSet(effectDataFlags, effectName)
    local flags = {}

    -- Does the effect have a duration number within storage?
    --  Note that it is a requirement for this duration to be called "endTime".
    flags.hasDuration = effectDataFlags:isOn(1) or false
    flags.endOnDurationReach = effectDataFlags:isOn(2) or false

    -- For effects such as damage, where the effect will only be called once.
    flags.onlyCallOnce = effectDataFlags:isOn(4) or false

    -- Couldn't fully write this out due to length, but basically if another of this
    --  effect is active, it'll simply add to that effects duration,
    --  rather than create a new effect instance.
    flags.addDuration = effectDataFlags:isOn(8) or false

    -- If another instance of this effect is active on entity, than it'll
    --  call the function "customCombiner" within effectStorage.
    flags.customCombine = effectDataFlags:isOn(16) or false

    -- If nil storage should be allowed as the storage for the effect.
    -- When off, if a onStart, perFrame, or onEnd function return nil, it'll ignore it.
    flags.allowNilStorage = effectDataFlags:isOn(32) or false

    -- Simply dont allow more than 1 instance of this effect per entity
    flags.noMoreThanOne = effectDataFlags:isOn(64) or false

    -- Log
    CLog("blue", "-> Effect flags: ")
    for flagName, flagValue in pairs(flags) do
        if flagValue == true then
            SLog("-->" .. flagName)
        end
    end

    -- Validate the flags
    validateFlags(flags, effectName)

    -- Return
    return flags
end
