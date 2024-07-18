Utils = {
    ---Process Wound Data into its finalized form
    ---@param entity number
    ---@param woundData table
    ---@return table
    ProcessWoundData = function(entity, woundData)
        -- Start to trim woundData
        -- Ammo
        if woundData.Ammo ~= nil then
            woundData.__METADATA.damagePassthrough = woundData.__METADATA.damagePassthrough +
                (woundData.Ammo["damagePassthrough"] or 0)

            woundData.__METADATA.penetratingPowerMultiplier = woundData.__METADATA.penetratingPowerMultiplier +
                (woundData.Ammo["penetrating_power_multiplier"] or 0)

            woundData.Ammo = nil
        end

        -- Armor
        if woundData.Armor ~= nil then
            -- Blah blah, do stuff here
            local armorData = woundData.Armor
            local boneCovered = armorData.Covers[woundData.Bone.Group] ~= nil
            local hasRequired = Utils.GetEntityArmorData(entity, armorData.requires)

            if boneCovered and hasRequired and armorData.PenetratingPowerRequired > (woundData.Damage.PenetratingPower * woundData.__METADATA.penetratingPowerMultiplier) then
                woundData.__METADATA.damagePassthrough = woundData.__METADATA.damagePassthrough +
                    (armorData.damagePassthrough or 0)

                woundData.__METADATA.ragdollPassthrough = woundData.__METADATA.ragdollPassthrough +
                    (armorData.ragdollPassthrough or 0)

                woundData.__METADATA.isArmorProtected = true
                woundData.Armor = nil
            end
        end

        -- Wound effects
        for effectIndex, effectData in pairs(woundData.Effects) do
            if effectData.enabled ~= true then
                woundData.Effects[effectIndex] = nil
            end
        end

        -- Tick
        woundData.tick = function(entityData, woundId)
            local entityWound = entityData.wounds[woundId]
            local entityDataChanges = {}
            local entityWoundChanges = {}

            for effectIndex, effectData in pairs(entityWound.Effects) do
                local dataChanges, woundChanges = effectData.tick_function(entityData, entityWound)

                if dataChanges ~= nil then
                    for i, v in pairs(dataChanges) do
                        if entityDataChanges[i] ~= nil then
                            error("Attempt to overwrite entity data change index " .. tostring(i))
                        else
                            entityDataChanges[i] = v
                        end
                    end
                end

                if woundChanges ~= nil then
                    for i, v in pairs(woundChanges) do
                        if entityWoundChanges[i] ~= nil then
                            error("Attempt to overwrite entity wound change index " .. tostring(i))
                        else
                            entityWoundChanges[i] = v
                        end
                    end
                end
            end

            return entityDataChanges, entityWoundChanges
        end


        return woundData
    end,

    ---Does Player own the entity on the network
    ---@param entity number
    ---@return boolean
    DoesPlayerOwnEntity = function(entity)
        if NetworkGetEntityOwner(entity) == PlayerId() then
            return true
        else
            return false
        end
    end,

    ---Get Entity Armor Data
    ---@param entity number
    ---@param requiresTable table
    ---@return boolean
    GetEntityArmorData = function(entity, requiresTable)
        local entityModel = GetEntityModel(entity)
        local eupSearch

        if entityModel == `mp_m_freemode_01` then
            eupSearch = requiresTable.EUP.Male
        elseif entityModel == `mp_f_freemode_01` then
            eupSearch = requiresTable.EUP.Female
        elseif Utils.TableContainsValue(requiresTable.PED, entityModel) then
            return true
        end

        if eupSearch ~= nil then
            for componentId, eupIds in pairs(eupSearch) do
                local equipedEupId = GetPedDrawableVariation(entity, componentId)

                if Utils.TableContainsValue(eupIds, equipedEupId) then
                    return true
                end
            end
        end

        return false
    end,

    ---Does a value within a table via key
    ---@param tabl table
    ---@param value string|number
    ---@return any
    GetTableValueAtIndex = function(tabl, value)
        for i, v in pairs(tabl) do
            if type(v) == "table" then
                local deepSearch = Utils.GetTableValueAtIndex(v, value)

                if deepSearch then return deepSearch end
            elseif i == value then
                return v
            end
        end

        return false
    end,

    ---Does Table Include Value key
    ---@param tabl table
    ---@param key string|number
    ---@return boolean
    TableIncludesValue = function(tabl, key)
        for i, v in pairs(tabl) do
            if type(v) == "table" then
                local deeperIncludes = Utils.TableIncludesValue(v, key)

                if deeperIncludes then return true end
            elseif i == key then
                return true
            end
        end

        return false
    end,

    --- Deep copy a table
    ---@param tabl table
    ---@return table
    TableDeepCopy = function(tabl)
        local dc_tabl = {}

        for i, v in pairs(tabl) do
            if type(v) == "table" then
                dc_tabl[i] = Utils.TableDeepCopy(v)
            else
                dc_tabl[i] = v
            end
        end

        return dc_tabl
    end,

    --- Normalizes a vector.
    ---@param vec vector3 The vector to normalize.
    ---@return vector3 The normalized vector.
    NormalizeVector = function(vec)
        local length = math.sqrt(vec.x ^ 2 + vec.y ^ 2 + vec.z ^ 2)
        if length == 0 then
            return vec
        else
            return vector3(vec.x / length, vec.y / length, vec.z / length)
        end
    end,

    --- Generates a string of random characters.
    ---@param AmountOfChars number The number of characters to generate.
    ---@return string The random string.
    GetRandomChars = function(AmountOfChars)
        local str = ""
        for i = 1, AmountOfChars do
            local randomCode = math.random(65, 90)

            str = str .. string.char(randomCode)
        end

        return str
    end,

    --- Generates a string of random integers.
    ---@param AmountOfInts number The number of integers to generate.
    ---@return string The random string of integers.
    GetRandomInts = function(AmountOfInts)
        local str = ""
        for i = 1, AmountOfInts do
            str = str .. math.random(0, 9)
        end

        return str
    end,

    ---Builds ammo data
    ---@param config_Damage table
    ---@param damagerEntity number
    ---@param damageHash number
    ---@return table?
    BuildAmmoData = function(config_Damage, damagerEntity, damageHash)
        if config_Damage.Flag:isSet(128) then
            local baseAmmoType = GetPedAmmoTypeFromWeapon_2(damagerEntity, damageHash)
            local mk2AmmoType = GetPedAmmoTypeFromWeapon(damagerEntity, damageHash)
            local config_BaseAmmo = AmmoDataset[baseAmmoType]

            if config_BaseAmmo ~= nil then
                local config_MK2AmmoType = config_BaseAmmo[mk2AmmoType]

                return config_MK2AmmoType
            end
        end

        return nil
    end,

    ---Build Armor Data for an entity
    ---@param entity number
    ---@return table
    BuildArmorData = function(entity)
        local entityModel = GetEntityModel(entity)
        local armorDatas = {}

        if ArmorDataset == nil then error("Armor Dataset is nil?") end

        for armorId, armorData in pairs(ArmorDataset) do
            if entityModel == `mp_m_freemode_01` then
                for componentId, clothingIds in pairs(armorData.Clothing.Male) do
                    local entityClothingId = GetPedDrawableVariation(entity, componentId)

                    if Utils.TableIncludesValue(clothingIds, entityClothingId) then
                        table.insert(armorDatas, { armorId, armorData })
                    end
                end
            elseif entityModel == `mp_f_freemode_01` then
                for componentId, clothingIds in pairs(armorData.Clothing.Female) do
                    local entityClothingId = GetPedDrawableVariation(entity, componentId)

                    if Utils.TableIncludesValue(clothingIds, entityClothingId) then
                        table.insert(armorDatas, { armorId, armorData })
                    end
                end
            elseif Utils.TableIncludesValue(armorData.Model, entityModel) then
                table.insert(armorDatas, { armorId, armorData })
            end
        end

        return armorDatas
    end,

    ---Disable controls from a controls table
    ---@param controlsTable table
    DisableControlsTable = function(controlsTable)
        if type(controlsTable) == "table" then
            for _, controlId in pairs(controlsTable) do
                DisableControlAction(0, controlId, true)
            end
        end
    end,

    IsEntityPlayer = function(entity)
        if IsPedAPlayer(entity) then return true else return false end
    end,

    GetPlayerOwnedPeds = function()
        local ret = {}

        for _, v in pairs(GetGamePool("CPed")) do
            if Utils.DoesPlayerOwnEntity(v) then
                ret[#ret + 1] = v
            end
        end

        return ret
    end
}
