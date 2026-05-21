--[[
    Config Loader
    Reads YAML config files and builds the global Config table.
    All config files live in config/ and are the only customer-facing files.
]]

Config = Config or {}

local RESOURCE_NAME = GetCurrentResourceName()

--- Load a YAML config file and return parsed table
---@param filename string The YAML file name (relative to config/)
---@return table|nil
local function LoadYAMLConfig(filename)
    local path = "config/" .. filename
    local raw = LoadResourceFile(RESOURCE_NAME, path)

    if not raw then
        print(string.format("^1[GSW] ERROR: Config file not found: %s^0", path))
        return nil
    end

    local ok, result = pcall(YAML.parse, raw)
    if not ok then
        print(string.format("^1[GSW] ERROR: Failed to parse %s: %s^0", path, tostring(result)))
        return nil
    end

    if result == nil then
        print(string.format("^3[GSW] WARNING: Config file is empty: %s^0", path))
        return {}
    end

    print(string.format("^2[GSW] Loaded config: %s^0", path))
    return result
end

--- Convert string keys that look like numbers to number keys
--- YAML always gives string keys, but our bone/armor systems use integer keys
---@param t table
---@return table
local function NormalizeNumericKeys(t)
    if type(t) ~= "table" then return t end

    local result = {}
    for k, v in pairs(t) do
        local numKey = tonumber(k)
        local newKey = numKey or k
        if type(v) == "table" then
            result[newKey] = NormalizeNumericKeys(v)
        else
            result[newKey] = v
        end
    end
    return result
end

--- Convert weapon hash strings (e.g., "0xABCDEF") to actual numbers
---@param t table
---@return table
local function NormalizeHashKeys(t)
    if type(t) ~= "table" then return t end

    local result = {}
    for k, v in pairs(t) do
        local newKey = k
        if type(k) == "string" then
            -- Handle hex hash format: "0x1B06D571" or joaat hashes
            if k:match("^0x%x+$") then
                newKey = tonumber(k)
            end
        end
        if type(v) == "table" then
            result[newKey] = NormalizeHashKeys(v)
        else
            result[newKey] = v
        end
    end
    return result
end

-- Load all config files
local settings = LoadYAMLConfig("settings.yaml") or {}
local effects = LoadYAMLConfig("effects.yaml") or {}
local medical = LoadYAMLConfig("medical.yaml") or {}
local wounds = LoadYAMLConfig("wounds.yaml") or {}
local weapons = LoadYAMLConfig("weapons.yaml") or {}
local armorGroups = LoadYAMLConfig("armor_groups.yaml") or {}
local armorMappings = LoadYAMLConfig("armor_mappings.yaml") or {}
local ammo = LoadYAMLConfig("ammo.yaml") or {}
local bones = LoadYAMLConfig("bones.yaml") or {}
local boneGroups = LoadYAMLConfig("bone_groups.yaml") or {}

-- Build global Config
Config = {
    Framework     = settings.framework or { enabled = false },
    System        = settings.system or {},
    BloodTrails   = settings.blood_trails or { enabled = true },
    Analytics     = settings.analytics or { enabled = false },
    Localization  = settings.localization or {},
    Effects       = effects,
    Medical       = medical,
}

-- Build global data tables (with numeric key normalization)
Wounds      = NormalizeNumericKeys(wounds)
Weapons     = NormalizeHashKeys(NormalizeNumericKeys(weapons))
ArmorGroups = NormalizeNumericKeys(armorGroups)
ArmorMap    = NormalizeHashKeys(NormalizeNumericKeys(armorMappings))
Ammos       = NormalizeHashKeys(ammo)
Bones       = NormalizeNumericKeys(bones)
BoneGroups  = NormalizeNumericKeys(boneGroups)

print("^2[GSW] All configurations loaded successfully.^0")
