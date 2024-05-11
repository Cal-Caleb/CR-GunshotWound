local ResourceName = GetCurrentResourceName()

--- Load a YAML File into a Lua Table.
---@param filePath string
---@return table
function LoadYamlFile(filePath)
    local fullFilePath = filePath .. ".yaml"
    local file = LoadResourceFile(ResourceName, fullFilePath)

    if file == nil then
        error("File does not exist: " .. fullFilePath)
    end

    local tinyyaml = GetTinyYaml()

    if tinyyaml == nil then
        error("Error while loading TinyYaml module")
    end

    local parsedTable = tinyyaml.parse(file)

    if parsedTable == nil then
        error("Error converting YAML file to Lua table")
    end

    return parsedTable
end

--- Load a YAML File into a Global Lua Table.
---@param globalName string
---@param filePath string
function LoadGlobalYamlFile(globalName, filePath)
    local tableFromFile = LoadYamlFile(filePath)

    if tableFromFile then
        _G[globalName] = tableFromFile
    else
        error("Failed to load YAML file into global table: " .. filePath)
    end
end
