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


-- Parse Yaml Files
--[[
    Steps:
    Update Numericals
    Resolve Flags
    Resolve Metaflags

    Internal Reference
    Internal Injection
    External Reference
    External Injection

    Lua Global Reference
]]

---Extracts the inner string from the pattern g<{anyString}>
---@param input string
---@return string|nil
local function extractGlobalString(input)
    if type(input) ~= "string" then return input end

    local match = input:match("^g<{(.-)}>$")

    if match then
        return _G[input]
    else
        return match
    end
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

local flagIndexes = {
    ["flag"] = 1,
    ["flags"] = 1
}
local function flagResolveParse(index, input)
    if flagIndexes[index] == nil then return input end
    if type(input) ~= "number" then return input end

    return CFlags:new(input)
end

local metaflagIndexes = {
    ["metaflag"] = 1,
    ["metaflags"] = 1
}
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

local function findTableIndex(tabl, index)
    for i, v in pairs(tabl) do
        if i == index then
            return v
        elseif type(v) == "table" then
            local found = findTableIndex(v, index)
            if found then return found end
        end
    end
end

local function pathToTable(path)
    local pathTable = {}

    for part in string.gmatch(path, "[^/]+") do
        table.insert(pathTable, part)
    end

    return pathTable
end

local function referenceParse(input, rootYamlFiles, path)
    if type(input) ~= "string" then return input end

    local internalChar = input:sub(1, 1)
    local externalChar = input:sub(1, 2)

    if internalChar == "*" then
        local pathTable = pathToTable(path)
        local referenceKey = string.sub(input, 2)
        local searchTable = {}

        print("Internal reference detected, key: " .. referenceKey)

        if pathTable[1] == "datasets" then
            searchTable = rootYamlFiles.datasets[pathTable[2]]
        else
            searchTable = rootYamlFiles[pathTable[1]]
        end

        return findTableIndex(searchTable, referenceKey) -- could or input, but rather be nil for error validation
    elseif externalChar == "$*" then
        local pathTable = pathToTable(path)
        local referenceKey = string.sub(input, 3)
        local searchTable = rootYamlFiles

        print("External reference detected, key: " .. referenceKey)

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

    for i, v in pairs(yamlFiles) do
        if type(i) == "string" then
            if type(v) == "table" then
                yamlFiles[i] = parseYAMLTable(v, rootYamlFiles, path .. tostring(i) .. "/")
            else
                yamlFiles[i] = percentageParse(yamlFiles[i])
                yamlFiles[i] = timeParse(yamlFiles[i])
                yamlFiles[i] = flagResolveParse(i:lower(), yamlFiles[i])
                yamlFiles[i] = metaflagParse(i:lower(), yamlFiles[i])
                yamlFiles[i] = referenceParse(yamlFiles[i], rootYamlFiles, path)

                if i == "<<" then
                    print(v)
                end
            end
        end
    end

    return yamlFiles
end

local ParsedYAMLFiles = parseYAMLTable(YAMLFiles)
print("\n\n" .. json.encode(ParsedYAMLFiles))

-- Globalize Parsed Yaml Files
