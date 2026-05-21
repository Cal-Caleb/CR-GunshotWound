--[[
    TinyYAML - Pure Lua YAML parser
    Lightweight YAML subset parser for FiveM/Lua 5.4
    Supports: mappings, sequences, scalars, comments, multiline strings, nested structures

    Based on common Lua YAML parsing patterns, MIT licensed.
]]

local yaml = {}

local function trim(s)
    return s:match("^%s*(.-)%s*$")
end

local function is_empty_or_comment(line)
    local trimmed = trim(line)
    return trimmed == "" or trimmed:sub(1, 1) == "#"
end

local function get_indent(line)
    local spaces = line:match("^(%s*)")
    return #spaces
end

local function parse_scalar(value)
    if value == nil or value == "" then return nil end

    value = trim(value)

    -- Remove inline comments (but not inside quotes)
    if value:sub(1, 1) ~= '"' and value:sub(1, 1) ~= "'" then
        value = value:match("^(.-)%s+#.*$") or value
        value = trim(value)
    end

    -- Null
    if value == "null" or value == "~" or value == "Null" or value == "NULL" then
        return nil
    end

    -- Boolean
    if value == "true" or value == "True" or value == "TRUE" or value == "yes" or value == "Yes" then
        return true
    end
    if value == "false" or value == "False" or value == "FALSE" or value == "no" or value == "No" then
        return false
    end

    -- Integer (including hex)
    if value:match("^-?%d+$") then
        return tonumber(value)
    end
    if value:match("^0x%x+$") then
        return tonumber(value)
    end

    -- Float
    if value:match("^-?%d*%.%d+$") or value:match("^-?%d+%.%d*$") then
        return tonumber(value)
    end
    if value:match("^-?%d+[eE][+-]?%d+$") or value:match("^-?%d*%.%d+[eE][+-]?%d+$") then
        return tonumber(value)
    end

    -- Infinity and NaN
    if value == ".inf" or value == ".Inf" or value == ".INF" then return math.huge end
    if value == "-.inf" or value == "-.Inf" or value == "-.INF" then return -math.huge end
    if value == ".nan" or value == ".NaN" or value == ".NAN" then return 0/0 end

    -- Quoted string
    if (value:sub(1, 1) == '"' and value:sub(-1) == '"') then
        local inner = value:sub(2, -2)
        inner = inner:gsub("\\n", "\n"):gsub("\\t", "\t"):gsub("\\\\", "\\"):gsub('\\"', '"')
        return inner
    end
    if (value:sub(1, 1) == "'" and value:sub(-1) == "'") then
        local inner = value:sub(2, -2)
        inner = inner:gsub("''", "'")
        return inner
    end

    -- Inline array [a, b, c]
    if value:sub(1, 1) == "[" and value:sub(-1) == "]" then
        local result = {}
        local inner = value:sub(2, -2)
        if trim(inner) == "" then return result end
        for item in inner:gmatch("[^,]+") do
            result[#result + 1] = parse_scalar(trim(item))
        end
        return result
    end

    -- Inline map {a: b, c: d}
    if value:sub(1, 1) == "{" and value:sub(-1) == "}" then
        local result = {}
        local inner = value:sub(2, -2)
        if trim(inner) == "" then return result end
        for pair in inner:gmatch("[^,]+") do
            local k, v = pair:match("^%s*(.-)%s*:%s*(.-)%s*$")
            if k then
                result[parse_scalar(k)] = parse_scalar(v)
            end
        end
        return result
    end

    -- Plain string
    return value
end

local function parse_lines(lines, start_idx, base_indent)
    local result = nil
    local result_is_sequence = false
    local i = start_idx

    while i <= #lines do
        local line = lines[i]

        if is_empty_or_comment(line) then
            i = i + 1
            goto continue
        end

        local indent = get_indent(line)
        local content = trim(line)

        -- If we've dedented past our base, we're done with this block
        if indent < base_indent then
            break
        end

        -- Skip lines that are deeper than expected (handled by recursive calls)
        if indent > base_indent then
            break
        end

        -- Sequence item: "- value" or "- key: value"
        if content:match("^- ") or content == "-" then
            if result == nil then
                result = {}
                result_is_sequence = true
            end

            local item_value = content:sub(3) -- after "- "
            if content == "-" then item_value = "" end
            item_value = trim(item_value)

            -- Check if the item itself is a mapping "- key: value"
            local seq_key, seq_val = item_value:match("^([%w_%.%-]+)%s*:%s*(.*)$")

            if item_value == "" then
                -- Empty sequence item, check next lines for nested content
                local next_indent = nil
                for j = i + 1, #lines do
                    if not is_empty_or_comment(lines[j]) then
                        next_indent = get_indent(lines[j])
                        break
                    end
                end
                if next_indent and next_indent > indent then
                    local nested, new_i = parse_lines(lines, i + 1, next_indent)
                    result[#result + 1] = nested
                    i = new_i
                else
                    result[#result + 1] = nil
                    i = i + 1
                end
            elseif seq_key and seq_val ~= nil then
                -- Sequence item is a mapping, collect all entries at this mapping level
                local map_item = {}

                if seq_val == "" then
                    -- Value on next lines
                    local next_indent = nil
                    for j = i + 1, #lines do
                        if not is_empty_or_comment(lines[j]) then
                            next_indent = get_indent(lines[j])
                            break
                        end
                    end
                    if next_indent and next_indent > indent then
                        local nested, new_i = parse_lines(lines, i + 1, next_indent)
                        map_item[parse_scalar(seq_key)] = nested
                        i = new_i
                    else
                        map_item[parse_scalar(seq_key)] = nil
                        i = i + 1
                    end
                else
                    map_item[parse_scalar(seq_key)] = parse_scalar(seq_val)
                    i = i + 1
                end

                -- Check for more mapping entries at the same indent + 2 (under the "- ")
                while i <= #lines do
                    if is_empty_or_comment(lines[i]) then
                        i = i + 1
                        goto continue_map
                    end
                    local next_line_indent = get_indent(lines[i])
                    local next_content = trim(lines[i])
                    if next_line_indent == indent + 2 and next_content:match("^[%w_%.%-]+%s*:") then
                        local mk, mv = next_content:match("^([%w_%.%-]+)%s*:%s*(.*)$")
                        if mk then
                            mv = trim(mv)
                            if mv == "" then
                                local ni = nil
                                for j = i + 1, #lines do
                                    if not is_empty_or_comment(lines[j]) then
                                        ni = get_indent(lines[j])
                                        break
                                    end
                                end
                                if ni and ni > next_line_indent then
                                    local nested, new_i = parse_lines(lines, i + 1, ni)
                                    map_item[parse_scalar(mk)] = nested
                                    i = new_i
                                else
                                    map_item[parse_scalar(mk)] = nil
                                    i = i + 1
                                end
                            else
                                map_item[parse_scalar(mk)] = parse_scalar(mv)
                                i = i + 1
                            end
                        else
                            break
                        end
                    else
                        break
                    end
                    ::continue_map::
                end

                result[#result + 1] = map_item
            else
                result[#result + 1] = parse_scalar(item_value)
                i = i + 1
            end
        -- Mapping: "key: value"
        elseif content:match("^[%w_%.%-\"']+%s*:") then
            if result == nil then
                result = {}
            end

            local key, value = content:match("^([%w_%.%-]+)%s*:%s*(.*)$")
            if not key then
                -- Try quoted key
                key, value = content:match("^[\"']([^\"']+)[\"']%s*:%s*(.*)$")
            end

            if key then
                value = trim(value or "")

                if value == "" then
                    -- Value is on the next lines (nested block)
                    local next_indent = nil
                    for j = i + 1, #lines do
                        if not is_empty_or_comment(lines[j]) then
                            next_indent = get_indent(lines[j])
                            break
                        end
                    end

                    if next_indent and next_indent > indent then
                        local nested, new_i = parse_lines(lines, i + 1, next_indent)
                        result[parse_scalar(key)] = nested
                        i = new_i
                    else
                        result[parse_scalar(key)] = nil
                        i = i + 1
                    end
                elseif value == "|" or value == ">" or value == "|-" or value == ">-" then
                    -- Multiline string (literal or folded)
                    local is_literal = value:sub(1, 1) == "|"
                    local strip_final = value:sub(-1) == "-"
                    local str_parts = {}
                    local str_indent = nil
                    i = i + 1

                    while i <= #lines do
                        if is_empty_or_comment(lines[i]) and trim(lines[i]) == "" then
                            str_parts[#str_parts + 1] = ""
                            i = i + 1
                        else
                            local li = get_indent(lines[i])
                            if str_indent == nil then str_indent = li end
                            if li < (str_indent or (indent + 1)) then
                                break
                            end
                            str_parts[#str_parts + 1] = lines[i]:sub((str_indent or 0) + 1)
                            i = i + 1
                        end
                    end

                    local str
                    if is_literal then
                        str = table.concat(str_parts, "\n")
                    else
                        str = table.concat(str_parts, " ")
                    end

                    if strip_final then
                        str = str:gsub("%s+$", "")
                    else
                        str = str .. "\n"
                    end

                    result[parse_scalar(key)] = str
                else
                    result[parse_scalar(key)] = parse_scalar(value)
                    i = i + 1
                end
            else
                i = i + 1
            end
        else
            i = i + 1
        end

        ::continue::
    end

    return result, i
end

function yaml.parse(str)
    if type(str) ~= "string" then
        return nil, "Expected string input"
    end

    local lines = {}
    for line in (str .. "\n"):gmatch("(.-)\n") do
        lines[#lines + 1] = line
    end

    -- Remove document markers
    local cleaned = {}
    for _, line in ipairs(lines) do
        local trimmed = trim(line)
        if trimmed ~= "---" and trimmed ~= "..." then
            cleaned[#cleaned + 1] = line
        end
    end

    if #cleaned == 0 then
        return {}
    end

    -- Find the base indent of the first meaningful line
    local base_indent = 0
    for _, line in ipairs(cleaned) do
        if not is_empty_or_comment(line) then
            base_indent = get_indent(line)
            break
        end
    end

    local result, _ = parse_lines(cleaned, 1, base_indent)
    return result or {}
end

-- Make it available globally for FiveM
YAML = yaml

return yaml
