local RegisteredEffects = {}

CEffect = {
    Register = function(index, data)
        if RegisteredEffects[index] then
            error("Attempt to duplicate register effect,", index)
        else
            RegisteredEffects[index] = data
        end
    end,

    GetAll = function()
        return RegisteredEffects
    end,

    ForEach = function(forEachFunct)
        for index, data in pairs(RegisteredEffects) do
            forEachFunct(index, data)
        end
    end
}
