---@diagnostic disable: err-nonstandard-symbol

Damages = {
    [`WEAPON_UNARMED`] = {
        -- Wound Type
        Wound = "MINOR-BLUNT",

        -- Damage Hash Flags
        Flags = {
            HasImpact = false
        }
    },
    [`WEAPON_PISTOL`] = {
        -- Wound Type
        Wound = "9MM-GSW",

        -- Damage Hash Flags
        Flags = {
            HasImpact = true
        }
    }
}