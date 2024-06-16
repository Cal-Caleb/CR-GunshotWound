ResourceName = ResourceName or GetCurrentResourceName()
local tinyyaml = GetTinyYaml()

if tinyyaml == nil then
    error("TinyYAML module does not exist")
end

---Returns a YAML file from the Configuration Folder in the form of a LUA table
---@version 5.4
---@protected
---@author Caleb Brodock
---@param fileName string
---@param datasetFilePathOverride boolean|nil
---@return table file
function LoadConfigFile(fileName, datasetFilePathOverride)
    local filePath = (datasetFilePathOverride and "Configuration/Datasets/" or "Configuration/") .. fileName .. ".yaml"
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

---Returns a YAML file form the Configuration Dataset Folder in the form of a LUA table
---@version 5.4
---@protected
---@see LoadConfigFile
---@author Caleb Brodock
---@param fileName string
---@return table file
function LoadDatasetFile(fileName)
    return LoadConfigFile(fileName, true)
end

-- Load YAML Files
local YAMLFiles = {
    config       = LoadConfigFile("Config"),
    effects      = LoadConfigFile("Effects"),
    localization = LoadConfigFile("Localization"),
    datasets     = {
        AI           = LoadDatasetFile("AI"),
        Ammos        = LoadDatasetFile("Ammos"),
        Armors       = LoadDatasetFile("Armors"),
        Bones        = LoadDatasetFile("Bones"),
        Damages      = LoadDatasetFile("Damages"),
        MedicalItems = LoadDatasetFile("MedicalItems"),
        Wounds       = LoadDatasetFile("Wounds")
    }
}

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
    ["flag"] = 1,
    ["flags"] = 1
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

-- Define metaflag indexes
local metaflagIndexes = {
    ["metaflag"] = 1,
    ["metaflags"] = 1
}

---Resolve the metaflags functionality
---@param index any
---@param input any
---@return any
local function metaflagParse(index, input)
    if metaflagIndexes[index] == nil then return input end
    if type(input) ~= "string" then return input end

    if not string.find(input, "|") then
        return input
    end

    local result = {}

    for value in string.gmatch(input, "([^|]+)") do
        ---@diagnostic disable-next-line: cast-local-type
        value = percentageParse(value)
        ---@diagnostic disable-next-line: cast-local-type, param-type-mismatch
        value = timeParse(value)
        table.insert(result, value)
    end

    return result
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

---Parse references
---@param input any
---@param rootYamlFiles any
---@param path any
---@return any
local function referenceParse(input, rootYamlFiles, path)
    if type(input) ~= "string" then return input end

    local internalChar = input:sub(1, 1)
    local externalChar = input:sub(1, 2)

    if internalChar == "*" then
        local pathTable = pathToTable(path)
        local referenceKey = string.sub(input, 2)
        local searchTable = {}

        if pathTable[1] == "datasets" then
            searchTable = Utils.TableDeepCopy(rootYamlFiles).datasets[pathTable[2]]
        else
            searchTable = Utils.TableDeepCopy(rootYamlFiles)[pathTable[1]]
        end

        return findTableIndex(searchTable, referenceKey) -- could or input, but rather be nil for error validation
    elseif externalChar == "$*" then
        local pathTable = pathToTable(path)
        local referenceKey = string.sub(input, 3)
        local searchTable = Utils.TableDeepCopy(rootYamlFiles)

        -- Remove origin from search table
        if pathTable[1] == "datasets" then
            searchTable.datasets[pathTable[2]] = nil
        else
            searchTable[pathTable[1]] = nil
        end

        return findTableIndex(searchTable, referenceKey) -- could or input, but rather be nil for error validation
    else
        return input
    end
end

---Parses the YAMLFiles table
---@param yamlFiles table
---@return table
local function parseYAMLTable(yamlFiles, rootYamlFiles, path)
    path = path or "/"
    rootYamlFiles = rootYamlFiles or yamlFiles

    -- Parse
    for i, v in pairs(yamlFiles) do
        if type(v) == "table" then
            yamlFiles[i] = parseYAMLTable(v, rootYamlFiles, path .. tostring(i) .. "/")
        else
            -- Custom Functionalities
            yamlFiles[i] = percentageParse(yamlFiles[i])
            yamlFiles[i] = timeParse(yamlFiles[i])
            yamlFiles[i] = flagResolveParse(tostring(i):lower(), yamlFiles[i])
            yamlFiles[i] = metaflagParse(tostring(i):lower(), yamlFiles[i])
            yamlFiles[i] = referenceParse(yamlFiles[i], rootYamlFiles, path)

            -- Injection Functionality
            if i == "<<" then
                print(v)
            end
        end
    end

    -- Capitalize Indexes
    local capitalizedIndexes = {}

    for i, v in pairs(yamlFiles) do
        if type(i) == "string" then
            capitalizedIndexes[i:upper()] = v
        end
    end

    return capitalizedIndexes
end

local ParsedYAMLFiles = parseYAMLTable(YAMLFiles)

-- Globalize Parsed Yaml Files
local function datasetCleanup(datasetTable)
    datasetTable.Wounds = nil
    return datasetTable
end

CONFIG = ParsedYAMLFiles["CONFIG"]
LOCALIZATION = ParsedYAMLFiles["LOCALIZATION"]["ACTIVE"]
DATASET = datasetCleanup(ParsedYAMLFiles["DATASETS"])

-- Parse Globalization Tags
local function globalParse(input)
    if type(input) ~= "string" then return input end

    local match = input:match("[gG]?%s*<([^>]*)>")

    if match then
        match = match:upper()
        print(match)

        if match:find("%.") then
            local path = {}

            for token in match:gmatch("[^%.]+") do
                table.insert(path, token)
            end

            local value = _G

            for _, token in ipairs(path) do
                value = value[token]

                print(" ", token, json.encode(value))

                if not value then break end
            end

            print(value)

            return value
        else
            print(_G[match])
            return _G[match]
        end
    else
        return input
    end
end

local function parseGlobalizationTag(tabl)
    for i, v in pairs(tabl) do
        if type(v) == "table" then
            tabl[i] = parseGlobalizationTag(v)
        else
            tabl[i] = globalParse(v)
        end
    end

    return tabl
end

local globalParsedConfig = parseGlobalizationTag(CONFIG)
local globalParsedLocal = parseGlobalizationTag(LOCALIZATION)
local globalParsedDataset = parseGlobalizationTag(DATASET)

CONFIG = globalParsedConfig
LOCALIZATION = globalParsedLocal
DATASET = globalParsedDataset

-- Add bone id indexes
for boneGroup, boneData in pairs(Utils.TableDeepCopy(DATASET.Bones)) do
    for _, boneId in pairs(boneData.Bones) do
        DATASET.Bones[boneId] = boneData
    end
end

-- Set Global __IS_READY__
__IS__READY = true

--[[
   TODO

   Values inside of Localization need to be "Normal Capitalized"
   Test Index Hashing
]]

local _debug = {
    CONFIG = CONFIG,
    LOCALIZATION = LOCALIZATION,
    DATASET = DATASET
}

print(json.encode(_debug))
