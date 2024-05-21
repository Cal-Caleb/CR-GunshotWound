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
    local filePath = (datasetFilePathOverride and "Configuration/Datasets" or "Configuration/") .. fileName .. ".yaml"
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

print(json.encode(YAMLFiles))
