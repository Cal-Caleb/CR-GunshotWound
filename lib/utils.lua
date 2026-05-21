-- Shared utility functions

GSW = GSW or {}

--- Deep merge two tables, with overrides taking priority
---@param base table
---@param overrides table
---@return table
function GSW.DeepMerge(base, overrides)
    local result = {}
    for k, v in pairs(base) do
        if type(v) == "table" then
            result[k] = GSW.DeepMerge(v, {})
        else
            result[k] = v
        end
    end
    for k, v in pairs(overrides) do
        if type(v) == "table" and type(result[k]) == "table" then
            result[k] = GSW.DeepMerge(result[k], v)
        else
            result[k] = v
        end
    end
    return result
end

--- Get count of a table with non-sequential keys
---@param t table
---@return integer
function GSW.TableCount(t)
    local count = 0
    for _ in pairs(t) do count = count + 1 end
    return count
end

--- Shallow copy a table
---@param t table
---@return table
function GSW.ShallowCopy(t)
    local copy = {}
    for k, v in pairs(t) do copy[k] = v end
    return copy
end

--- Format milliseconds into a human readable string
---@param ms number
---@return string
function GSW.FormatTime(ms)
    if not ms or ms < 0 then return "just now" end
    local s = math.floor(ms / 1000)
    if s < 60 then return string.format("%ds ago", s) end
    local m = math.floor(s / 60)
    if m < 60 then return string.format("%dm %ds ago", m, s % 60) end
    local h = math.floor(m / 60)
    return string.format("%dh %dm ago", h, m % 60)
end

--- Format a vital sign value with unit
---@param value number
---@param unit string
---@param decimals? integer
---@return string
function GSW.FormatVital(value, unit, decimals)
    return string.format("%." .. (decimals or 0) .. "f %s", value, unit)
end

--- Weighted random check (1 in odds chance)
---@param odds number 1 in X chance (higher = less likely)
---@return boolean
function GSW.RollChance(odds)
    if odds <= 0 then return false end
    if odds <= 1 then return true end
    return math.random(1, math.floor(odds)) == 1
end

--- Probability-based check (0.0 to 1.0)
---@param probability number 0.0 to 1.0
---@return boolean
function GSW.RollProbability(probability)
    if probability <= 0 then return false end
    if probability >= 1 then return true end
    return math.random() < probability
end

--- Generate a unique ID string
---@return string
function GSW.GenerateUID()
    return string.format("%x%x%x", math.random(0, 0xFFFF), math.random(0, 0xFFFF), GetGameTimer())
end
