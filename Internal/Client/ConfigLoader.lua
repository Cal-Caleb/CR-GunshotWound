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

print("\n\n" .. json.encode(YAMLFiles)) -- So far so correct


-- Parse Yaml Files
--[[
    Steps:
    Update Numericals
    Internal Reference
    Internal Injection
    External Reference
    External Injection
    Lua Global Reference
    Hashify
    Resolve Flags
    Resolve Metaflags
]]

---Extracts the inner string from the pattern g<{anyString}>
---@param input string
---@return string|nil
local function extractGlobalString(input)
    return input:match("^g<{(.-)}>$")
end

---Turns a percentage string into a float
---@param input string
---@return number|nil
local function percentageToDecimal(input)
    local match = input:match("^(%d+)%%$")

    if match then
        return tonumber(match) / 100
    else
        return nil
    end
end

---Turns a time string into milliseconds
---@param input string
---@return number|nil
local function timeToMilliseconds(input)
    local number, unit = input:match("^(%d+)([ms])$")
    if not number then
        number, unit = input:match("^(%d+)([smh])$")
    end

    if number and unit then
        number = tonumber(number)
        if unit == "ms" then
            return number
        elseif unit == "s" then
            return number * 1000
        elseif unit == "m" then
            return number * 1000 * 60
        elseif unit == "h" then
            return number * 1000 * 60 * 60
        end
    end

    return nil
end

---Placeholder function for internal reference parsing
---@param input any
---@return any
local function internalReference(input)
    -- Add logic for internal reference parsing
    return input
end

---Placeholder function for external reference parsing
---@param input any
---@return any
local function externalReference(input)
    -- Add logic for external reference parsing
    return input
end

---Placeholder function for internal injection
---@param input any
---@return any
local function internalInjection(input)
    -- Add logic for internal injection
    return input
end

---Placeholder function for external injection
---@param input any
---@return any
local function externalInjection(input)
    -- Add logic for external injection
    return input
end

---Placeholder function for hashification
---@param input any
---@return any
local function hashification(input)
    -- Add logic for hashification
    return input
end

---Recursively parses a table and applies multiple transformations
---@param tbl table
---@param steps table
---@return table
local function parseTable(tbl, steps)
    for k, v in pairs(tbl) do
        if type(v) == "table" then
            tbl[k] = parseTable(v, steps)
        elseif type(v) == "string" then
            for _, step in ipairs(steps) do
                local result = step(v)
                if result then
                    tbl[k] = result
                    break
                end
            end
        end
    end
    return tbl
end

---Parses a Lua table from a YAML file, applying multiple steps
---@param yamlFile table
---@return table
function ParseYAMLFile(yamlFile)
    local steps = {
        extractGlobalString,
        percentageToDecimal,
        timeToMilliseconds,
        internalReference,
        externalReference,
        internalInjection,
        externalInjection,
        hashification
    }

    return parseTable(yamlFile, steps)
end

local ParsedYAMLFiles = {
    config       = ParseYAMLFile(YAMLFiles.config),
    effects      = ParseYAMLFile(YAMLFiles.effects),
    localization = ParseYAMLFile(YAMLFiles.localization),
    datasets     = {
        AI           = ParseYAMLFile(YAMLFiles.datasets.AI),
        Ammos        = ParseYAMLFile(YAMLFiles.datasets.Ammos),
        Armors       = ParseYAMLFile(YAMLFiles.datasets.Armors),
        Bones        = ParseYAMLFile(YAMLFiles.datasets.Bones),
        Damages      = ParseYAMLFile(YAMLFiles.datasets.Damages),
        MedicalItems = ParseYAMLFile(YAMLFiles.datasets.MedicalItems),
        Wounds       = ParseYAMLFile(YAMLFiles.datasets.Wounds)
    }
}

print("\n\n" .. json.encode(ParsedYAMLFiles))

-- Globalize Parsed Yaml Files
Config = ParsedYAMLFiles.config
