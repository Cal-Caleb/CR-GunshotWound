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

local function FindTableIndex(tabl, index)
    for i, v in pairs(tabl) do
        if i == index then
            return v
        elseif type(v) == "table" then
            return FindTableIndex(tabl, index)
        end
    end
end

local function InternalReferenceInjectionResolve(file, rootFile)
    rootFile = rootFile or file

    for i, v in pairs(file) do
        if type(v) == "table" then
            file[i] = InternalReferenceInjectionResolve(v, rootFile)
        else
            -- Reference
            if type(v) == "string" and v:sub(1, 1) == "*" then
                local referneceKey = string.sub(v, 2)

                file[i] = FindTableIndex(rootFile, referneceKey)
            end
        end
    end

    return file
end

---Parses the YAMLFiles table
---@param yamlFiles table
---@return table
local function ParseYAMLTable(yamlFiles, rootYamlFiles, path)
    path = path or "/"
    rootYamlFiles = rootYamlFiles or yamlFiles

    print(path)

    for i, v in pairs(yamlFiles) do
        if type(i) == "string" then
            if type(v) == "table" then
                yamlFiles[i] = ParseYAMLTable(v, rootYamlFiles, path .. tostring(i) .. "/")
            else
                yamlFiles[i] = percentageParse(yamlFiles[i])
                yamlFiles[i] = timeParse(yamlFiles[i])
                yamlFiles[i] = flagResolveParse(i:lower(), yamlFiles[i])
                yamlFiles[i] = metaflagParse(i:lower(), yamlFiles[i])
                yamlFiles[i] = internalReferenceParse(yamlFiles[i], rootYamlFiles, path)
            end
        end
    end

    return yamlFiles
end

local ParsedYAMLFiles1 = ParseYAMLTable(YAMLFiles)
local ParsedYAMLFiles2 = {
    config       = InternalReferenceInjectionResolve(ParsedYAMLFiles1.config),
    effects      = InternalReferenceInjectionResolve(ParsedYAMLFiles1.effects),
    localization = InternalReferenceInjectionResolve(ParsedYAMLFiles1.localization),
    datasets     = {
        AI           = InternalReferenceInjectionResolve(ParsedYAMLFiles1.datasets.AI),
        Ammos        = InternalReferenceInjectionResolve(ParsedYAMLFiles1.datasets.Ammos),
        Armors       = InternalReferenceInjectionResolve(ParsedYAMLFiles1.datasets.Armors),
        Bones        = InternalReferenceInjectionResolve(ParsedYAMLFiles1.datasets.Bones),
        Damages      = InternalReferenceInjectionResolve(ParsedYAMLFiles1.datasets.Damages),
        MedicalItems = InternalReferenceInjectionResolve(ParsedYAMLFiles1.datasets.MedicalItems),
        Wounds       = InternalReferenceInjectionResolve(ParsedYAMLFiles1.datasets.Wounds),
    }
}

print("\n\n" .. json.encode(ParsedYAMLFiles1))
print("\n\n" .. json.encode(ParsedYAMLFiles2))

-- Globalize Parsed Yaml Files
