------------------- Temp
function Blackout_tick() end

function Bleedout_tick() end

function Bone_fracture_tick() end

function Concussion_tick() end

function Paralyze_tick() end

function Shock_tick() end

function Tbi_tick() end

function Tunnel_vision_tick() end

------------------- Temp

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

local function SetReferencesCustomCharacter(table1, table2, character)
    -- Helper function to recursively search and replace references
    local function searchAndReplace(tbl, refTable)
        for key, value in pairs(tbl) do
            if type(value) == "string" and value:sub(1, 1) == character then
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
                    error("Reference key '" .. refKey .. "' not found in global space.")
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

local function SetInternalReferences(tab)
    return SetReferencesCustomCharacter(tab, tab["__common__"], "*")
end

-- Load YAML files
local effects = SetFunctionReferences(LoadYamlFile("Configuration/Effects"))
local wounds = SetInternalReferences(SetReferences(LoadYamlFile("Configuration/Datasets/Wounds"), effects))
local armors = LoadYamlFile("Configuration/Datasets/Armors")
local boneGroups = SetReferences(LoadYamlFile("Configuration/Datasets/BoneGroups"), armors)
Config = LoadYamlFile("Configuration/Config")
Ammos = LoadYamlFile("Configuration/Datasets/Ammos")
Bones = SetReferences(LoadYamlFile("Configuration/Datasets/Bones"), boneGroups)
Damages = SetReferences(SetFlagReferences(LoadYamlFile("Configuration/Datasets/Damages"), "Flag"), wounds)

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

-- Link Bones to Armors
for boneId, boneData in pairs(Bones) do

end

local function nfjsonencode(tab)
    local function recfsearch(tab2)
        for i, v in pairs(tab2) do
            if type(v) == "function" then
                tab2[i] = "$function"
            elseif type(v) == "table" then
                -- Correctly recurse into the nested table
                tab2[i] = recfsearch(v)
            end
        end
        return tab2
    end

    -- Ensure to return the encoded JSON string
    return json.encode(recfsearch(tab))
end

print("\nBones\n")
print(nfjsonencode(Bones))
