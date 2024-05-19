local function SetReferences(table1, table2)
    -- Helper function to recursively search and replace references
    local function searchAndReplace(tbl, refTable)
        for key, value in pairs(tbl) do
            if type(value) == "string" and value:sub(1, 1) == "$" then
                local refKey = value:sub(2)
                if refTable[refKey] then
                    tbl[key] = refTable[refKey]
                else
                    warn("Reference key '" .. refKey .. "' not found in reference table.")
                end
            elseif type(value) == "table" then
                searchAndReplace(value, refTable)
            end
        end
    end

    -- Check if both tables are provided
    if not table1 or not table2 then
        error("Both tables must be provided for SetReferences function.")
    end

    -- Search and replace references in table1 using table2
    searchAndReplace(table1, table2)

    return table1
end

local function SetFunctionReferences(table1)
    -- Helper function to recursively search and replace references
    local function searchAndReplace(tbl)
        for key, value in pairs(tbl) do
            if type(value) == "string" and value:sub(1, 1) == "#" then
                local refKey = value:sub(2)
                if _G[refKey] and type(_G[refKey]) == "function" then
                    tbl[key] = _G[refKey]
                else
                    warn("Reference key '" .. refKey .. "' not found in global space.")
                end
            elseif type(value) == "table" then
                searchAndReplace(value)
            end
        end
    end

    -- Check if both tables are provided
    if not table1 then
        error("A table must be provided for SetFunctionReferences function.")
    end

    -- Search and replace references in table1 using table2
    searchAndReplace(table1)

    return table1
end

local function SetFlagReferences(table1, keyword)
    keyword = keyword:lower()

    -- Helper function to recursively search and replace references
    local function searchAndReplace(tbl)
        for key, value in pairs(tbl) do
            if type(key) == "string" and key:lower() == keyword then
                tbl[key] = CFlags:new(tonumber(value))
            elseif type(value) == "table" then
                searchAndReplace(value)
            end
        end
    end

    -- Check if both tables are provided
    if not table1 then
        error("A table must be provided for SetFunctionReferences function.")
    end

    -- Search and replace references in table1 using table2
    searchAndReplace(table1)

    return table1
end

-- Load YAML files
local Wounds = LoadYamlFile("Configuration/Datasets/Wounds")
local BoneGroups = LoadYamlFile("Configuration/Datasets/BoneGroups")
local ArmorGroups = LoadYamlFile("Configuration/Datasets/ArmorGroups")
Effects = LoadYamlFile("Configuration/Effects")
Config = LoadYamlFile("Configuration/Config")
Ammos = LoadYamlFile("Configuration/Datasets/Ammos")
Armors = LoadYamlFile("Configuration/Datasets/Armors")
Bones = LoadYamlFile("Configuration/Datasets/Bones")
Damages = LoadYamlFile("Configuration/Datasets/Damages")

-- Set references for functions in Effects
Effects = SetFunctionReferences(Effects)

-- Set references for Wounds in Damages
Wounds = SetReferences(Wounds, Effects)

-- Set references for ArmorGroups in Armors
Armors = SetReferences(Armors, ArmorGroups)

-- Set references for BoneGroups in Bones
Bones = SetReferences(Bones, BoneGroups)

-- Set flag references in Damages
Damages = SetFlagReferences(Damages, "Flag")

-- Set references for Wounds in Damages
Damages = SetReferences(Damages, Wounds)

-- Hash weapon names in Damages table
for weaponName, weaponData in pairs(Damages) do
    Damages[GetHashKey(weaponName)] = weaponData
    Damages[weaponName] = nil
end

-- Hash ammo names in Ammos table
for ammoName, ammoData in pairs(Ammos) do
    Ammos[GetHashKey(ammoName)] = ammoData
    Ammos[ammoName] = nil
end

-- Armor hash names in Armor Peds table
for armoredPed, armoredPedData in pairs(Armors.Ped) do
    Armors.Ped[GetHashKey(armoredPed)] = armoredPedData
    Armors.Ped[armoredPed] = nil
end