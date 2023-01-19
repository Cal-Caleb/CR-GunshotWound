local __config = Config.Systems.DeathSys
local _rgba = __config.DeathRGBA
local _active = false

---Trigger Player Death Effects
---@diagnostic disable-next-line: undefined-doc-name
---@param p1 Entity playerped
local function Effects(p1)
    if _active == true then return end

    _active = true

    Citizen.CreateThread(function()
        local ped = p1

        repeat
            Wait(0)
            DrawRect(0.0, 0.0, 2.0, 2.0, _rgba[1], _rgba[2], _rgba[3], _rgba[4])

            if __config.DisableControls then
                DisableAllControlActions(0)

                if __config.StillAllowMainMenu then
                    EnableControlAction(0, 200, true)
                end
            end

            if __config.AuditoryEffects == true then
                SetAudioSpecialEffectMode(2)
            end

        until(not IsEntityDead(ped) or not DoesEntityExist(ped))


        _active = false

        TerminateThisThread()
    end)
end

---Triggers an Entities Death, if the Loop didn't pick it up by itself.
---@diagnostic disable-next-line: undefined-doc-name
---@param Ent Entity
function TriggerEntityDeath(Ent)
    if(Config.Systems.DeathSys.Enabled == false) then return end

    exports.spawnmanager:setAutoSpawn(false)

    if Ent == PlayerPedId() then
        if IsEntityDead(Ent) and not _active then
            Effects(Ent)

            if Entity(Ent).state.dsIsDead == false or Entity(Ent).state.dsTOD == nil then
                UpdateState(Ent, 'dsIsDead', true)
                UpdateState(Ent, 'dsTOD', GetGameTimer())
                UpdateState(Ent, 'dsRTOD', GetLocalTimeString())
            end
        else
            return
        end
    end
end