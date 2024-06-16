ResourceName = ResourceName or GetCurrentResourceName()
local tinyyaml = GetTinyYaml()

if tinyyaml == nil then
    error("TinyYAML module does not exist")
end


---Turns a percentage string into a float
---@param input string
---@return number|string
local function percentageParse(input)
    if type(input) ~= "string" then return input end

    local match = input:match("^(%d+)%%$")

    if match then
        return tonumber(match) / 100
    else
        return input
    end
end

---Turns a time string into milliseconds
---@param input string
---@return number|string
local function timeParse(input)
    if type(input) ~= "string" then return input end

    local number, unit = input:match("^(%d+)(ms)$")
    if not number then
        number, unit = input:match("^(%d+)([smh])$")
    end

    if number and unit then
        number = tonumber(number)
        if unit == "ms" then
            return number * 1
        elseif unit == "s" then
            return number * 1000
        elseif unit == "m" then
            return number * 1000 * 60
        elseif unit == "h" then
            return number * 1000 * 60 * 60
        end
    end

    return input
end

-- Define flag indexes
local flagIndexes = {
    ["Flag"] = 1,
    ["flag"] = 1
}

---Resolve the flags functionality
---@param index any
---@param input any
---@return any
local function flagResolveParse(index, input)
    if flagIndexes[index] == nil then return input end
    if type(input) ~= "number" then return input end

    return CFlags:new(input)
end

---Find the value for a index in a table
---@param tabl table
---@param index string|number
---@return any
local function findTableIndex(tabl, index)
    if tabl == nil then error("findTableIndex called without a table") end

    for i, v in pairs(tabl) do
        if i == index then
            return v
        elseif type(v) == "table" then
            local found = findTableIndex(v, index)
            if found then return found end
        end
    end
end

---Turns a path string into a table
---@param path string
---@return table
local function pathToTable(path)
    local pathTable = {}

    for part in string.gmatch(path, "[^/]+") do
        table.insert(pathTable, part)
    end

    return pathTable
end

local function buildIncludesTable(includesTable, referenceKey)
    for _, filePath in pairs(includesTable) do
        local fileTable = LoadYamlFile(filePath)

        if Utils.TableIncludesIndex(referenceKey) then
            local parsedFileTable = CustomYamlParse(fileTable, fileTable, referenceKey)

            if parsedFileTable == nil then error("Unable to parse yaml file while building includes table") end

            return Utils.GetTableValueAtIndex(parsedFileTable, referenceKey)
        end
    end
end

---Parse references
---@param input any
---@param rootTable table
---@return any
local function referenceParse(input, rootTable)
    if type(input) ~= "string" then return input end

    local internalChar = input:sub(1, 1)
    local externalChar = input:sub(1, 2)

    if internalChar == "*" then
        local referenceKey = string.sub(input, 2)

        return Utils.GetTableValueAtIndex(rootTable, referenceKey) -- could or input, but rather be nil for error validation
    elseif externalChar == "$*" then
        if rootTable["__INCLUDES__"] then
            local referenceKey = string.sub(input, 3)
            local includesTableReturn = buildIncludesTable(rootTable["__INCLUDES__"], referenceKey)

            return includesTableReturn
        else
            error("Yaml file includes external references but does not have a __INCLUDES__ index")
        end
    else
        return input
    end
end

---Parse the global tag
---@param input any
---@return any
local function parseGlobalTag(input)
    if type(input) ~= "string" then return input end

    local match = input:match("[gG]?%s*<([^>]*)>")

    if match then
        match = match:upper()

        if match:find("%.") then
            local path = {}

            for token in match:gmatch("[^%.]+") do
                table.insert(path, token)
            end

            local value = _G

            for _, token in ipairs(path) do
                value = value[token]

                if not value then break end
            end

            return value
        else
            return _G[match]
        end
    else
        return input
    end
end

---Load a YAML File into a LUA table
---@param filePath any
---@return table|unknown
function LoadYamlFile(filePath)
    filePath = "Configuration/" .. filePath

    local fileText = LoadResourceFile(ResourceName, filePath)

    if fileText == nil or fileText == "" then
        error("File does not exist: " .. filePath)
    else
        fileText = fileText:lower() -- Gotta keep an eye on this // and maybe make it upper instead??
    end

    local fileParsed = tinyyaml.parse(fileText)

    if fileParsed == nil then
        error("Error converting YAML file to lua table: " .. filePath)
    end

    return fileParsed
end

---Custom parse a yaml file
---@param targetFilePath any
---@param rootTable any
---@param startIndex any
function CustomYamlParse(targetFilePath, rootTable, startIndex)
    local yamlTable
    if type(targetFilePath) == "string" then
        yamlTable = LoadYamlFile(targetFilePath)

        if startIndex ~= nil and yamlTable[startIndex] ~= nil then
            yamlTable = yamlTable[startIndex]
        end
    elseif type(targetFilePath) == "table" then
        yamlTable = targetFilePath
    else
        error("Known targetFilePath type " .. type(targetFilePath))
    end

    rootTable = rootTable or yamlTable

    -- Parse
    for i, v in pairs(yamlTable) do
        if type(v) == "table" then
            yamlTable[i] = CustomYamlParse(v, rootTable)
        else
            -- Custom Functionalities
            yamlTable[i] = percentageParse(yamlTable[i])
            yamlTable[i] = timeParse(yamlTable[i])
            yamlTable[i] = flagResolveParse(tostring(i):lower(), yamlTable[i])
            yamlTable[i] = referenceParse(yamlTable[i], rootTable)
        end
    end
end

---Parse Global for Parsed YAML file
---@param tabl any
---@return any
function GlobalYamlParse(tabl)
    for i, v in pairs(tabl) do
        if type(v) == "table" then
            tabl[i] = GlobalYamlParse(v)
        else
            tabl[i] = parseGlobalTag(v)
        end
    end

    return tabl
end

Config             = CustomYamlParse("Config.yaml")
Effects            = CustomYamlParse("Effects.yaml")
Localization       = CustomYamlParse("Localization.yaml")
AIDataset          = CustomYamlParse("Datasets/AI.yaml")
AmmoDataset        = CustomYamlParse("Datasets/Ammos.yaml")
ArmorDataset       = CustomYamlParse("Datasets/Armors.yaml")
BoneDataset        = CustomYamlParse("Datasets/Bones.yaml")
DamageDataset      = CustomYamlParse("Datasets/Damages.yaml")
MedicalItemDataset = CustomYamlParse("Datasets/MedicalItems.yaml")
WoundDataset       = CustomYamlParse("Datasets/Wounds.yaml")

Config             = GlobalYamlParse(Config)
Effects            = GlobalYamlParse(Effects)
Localization       = GlobalYamlParse(Localization)
AIDataset          = GlobalYamlParse(AIDataset)
AmmoDataset        = GlobalYamlParse(AmmoDataset)
ArmorDataset       = GlobalYamlParse(ArmorDataset)
BoneDataset        = GlobalYamlParse(BoneDataset)
DamageDataset      = GlobalYamlParse(DamageDataset)
MedicalItemDataset = GlobalYamlParse(MedicalItemDataset)
WoundDataset       = GlobalYamlParse(WoundDataset)

print(json.encode(Config))
print(json.encode(Effects))
print(json.encode(Localization))
print(json.encode(AIDataset))
print(json.encode(AmmoDataset))
print(json.encode(ArmorDataset))
print(json.encode(BoneDataset))
print(json.encode(DamageDataset))
print(json.encode(MedicalItemDataset))
print(json.encode(WoundDataset))
