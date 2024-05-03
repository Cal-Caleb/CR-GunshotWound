---Load a Yaml File into a Lua Table
---@param filePath string
---@return table
function LoadYamlFile(filePath)
    local file = LoadResourceFile(__RESOURCE_NAME__, filePath .. ".yaml")

    if file == nil then
        warn("File does not exist " .. filePath)
    end

    local tinyyaml = GetTinyYaml()

    if tinyyaml == nil then
        error("Error while loading tinyYaml module")
    end

    local tinytable = tinyyaml.parse(file)

    if tinytable == nil then
        error("Error converting yaml file to lua table")
    end

    return tinytable
end

---Load a Yaml File into a Global Lua Table
---@param globalName string
---@param filePath string
function LoadGlobalYamlFile(globalName, filePath)
    local tinytable = LoadYamlFile(filePath)

    if tinytable == nil then return end

    _G[globalName] = filePath
end