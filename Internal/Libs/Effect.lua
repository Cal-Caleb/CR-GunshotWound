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
    end
}
