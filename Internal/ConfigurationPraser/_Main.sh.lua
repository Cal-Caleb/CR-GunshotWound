Config = {}
ConfigurationPraser = {}
ConfigurationPraser.Defaults = {
    Main = ""
}
ConfigurationPraser.FileList = {
    "Configuration/Main.crconf"
}

---@function Prase
---@description Prases the configuration file text into a Lua table and assigns the values to the Config global table. If a value is equal to "__DEFAULT__", the function will try to retrieve the default value from the ConfigurationPraser.Defaults.Main table.
---@param FileText string Raw Text of the File
function ConfigurationPraser.Prase(FileText)
    -- Strict Argument Type Check
    if type(FileText) ~= "string" then
        error("FileText is of invalid type.")
    end

    local currentSection

    -- Loop through each line of the file text
    for line in string.gmatch(FileText, "[^\r\n]+") do
        -- Trim the line from any leading or trailing whitespaces
        local trimmedLine = line:match("^%s*(.*)%s*$")

        -- Check if the line starts with a square bracket
        if trimmedLine:match("^%[.*%].*$") then
            -- Extract the section name and create a new table in the `Config` global table
            currentSection = trimmedLine:match("^%[(.*)%]")
            Config[currentSection] = {}
        -- Check if the line contains a colon
        elseif trimmedLine:match("^.*:.*$") then
            -- Split the line into key and value, trim any whitespaces and assign the values to local variables
            local key, value = trimmedLine:match("^(.*):(.*)$")
            key = key:match("^%s*(.*)%s*$")
            value = value:match("^%s*(.*)%s*$")

            -- Check if the value is equal to `"__DEFAULT__"`
            if value == "__DEFAULT__" then
                -- Try to retrieve the default value for the current section and key
                local defaultValue = ConfigurationPraser.GetDefaultValue(currentSection, key)
                if defaultValue then
                    value = defaultValue
                end
            -- Check if the value can be converted to a number
            elseif tonumber(value) then
                value = tonumber(value)
            -- Check if the value is a string surrounded by double quotes
            elseif value:match("^\".*\"$") then
                -- Remove the double quotes from the string
                value = value:sub(2, -2)
            -- Check if the value is equal to `"true"`
            elseif value == "true" then
                value = true
            -- Check if the value is equal to `"false"`
            elseif value == "false" then
                value = false
            end

            -- Assign the value to the current section and key in the `Config` global table
            Config[currentSection][key] = value
        end
    end
end

--- @function GetDefaultValue
--- @description Parses the default configuration file to get the default value of a key in a given section.
--- @param section string The name of the section in which the key is located.
--- @param key string The name of the key whose default value is being sought.
--- @return string|number|boolean|nil defaultValue The default value of the given key in the given section, or nil if the key does not exist in the section.
function ConfigurationPraser.GetDefaultValue(section, key)
    -- Store the default configuration as a string.
    local defaultConfig = ConfigurationPraser.Defaults.Main
    -- The default value to be returned.
    local defaultValue

    -- Loop through each line in the default configuration.
    for line in string.gmatch(defaultConfig, "[^\r\n]+") do
        -- Trim any leading and trailing whitespaces from the line.
        local trimmedLine = line:match("^%s*(.*)%s*$")

        -- Check if the line represents a section.
        if trimmedLine:match("^%[.*%].*$") then
            -- Get the name of the current default section.
            local currentDefaultSection = trimmedLine:match("^%[(.*)%]")
            -- Check if the current default section is the section we are looking for.
            if currentDefaultSection == section then
                -- If yes, set `defaultSectionFound` to true.
                defaultSectionFound = true
            else
                -- If not, set `defaultSectionFound` to false.
                defaultSectionFound = false
            end
        -- Check if the line represents a key-value pair and the default section has been found.
        elseif trimmedLine:match("^.*:.*$") and defaultSectionFound then
            -- Get the default key and default value from the line.
            local defaultKey, defaultValue = trimmedLine:match("^(.*):(.*)$")
            -- Trim any leading and trailing whitespaces from the default key.
            defaultKey = defaultKey:match("^%s*(.*)%s*$")

            -- Check if the default key is the key we are looking for.
            if defaultKey == key then
                -- If yes, get the default value and store it in the `defaultValue` variable.
                defaultValue = defaultValue:match("^%s*(.*)%s*$")
                -- Check the type of the default value and convert it if necessary.
                if tonumber(defaultValue) then
                    defaultValue = tonumber(defaultValue)
                elseif defaultValue:match("^\".*\"$") then
                    defaultValue = defaultValue:sub(2, -2)
                elseif defaultValue == "true" then
                    defaultValue = true
                elseif defaultValue == "false" then
                    defaultValue = false
                end
                -- Break the loop since we have found the default value we were looking for.
                break
            end
        end
    end

    -- Return the default value.
    return defaultValue
end