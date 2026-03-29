-- Math extensions for wound/medical calculations

function math.clamp(val, min, max)
    if val < min then return min end
    if val > max then return max end
    return val
end

function math.lerp(a, b, t)
    return a + (b - a) * math.clamp(t, 0.0, 1.0)
end

function math.inverseLerp(a, b, value)
    if a == b then return 0.0 end
    return math.clamp((value - a) / (b - a), 0.0, 1.0)
end

function math.roundTo(val, decimals)
    local mult = 10 ^ (decimals or 0)
    return math.floor(val * mult + 0.5) / mult
end

function math.mapRange(value, inMin, inMax, outMin, outMax)
    local t = math.inverseLerp(inMin, inMax, value)
    return math.lerp(outMin, outMax, t)
end
