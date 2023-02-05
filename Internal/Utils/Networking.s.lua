local FailedAttempts = {}

local function Request(data_json)
    PerformHttpRequest("http://localhost:3000/gsw_analytics", function (returnCode, response)
        if returnCode ~= 200 then
            error(
                "CR-GSW was unable to communicate with CR Servers. Error Code: "
                    .. returnCode ..
                "\nYou can fix this issue by contacting CR Support on the Official Discord, or by turning off Analytics in the main config."
            )

            FailedAttempts[#FailedAttempts+1] = data_json
        end
        if response == "INTERNAL::ILLEGAL" then
            error(
                "You submitted a illegal request to CR Servers."
            )
        end
    end, "POST", json.encode(data_json), {["Content-Type"] = "application/json"})
end

RegisterNetEvent("CR:NET:API:REQ", function(data_json)
    Request(data_json)
end)

if not Config.Analytics.Enabled then return end
Citizen.CreateThread(function()
    local TBR = Config.Analytics.TimeBetweenRequests
    if TBR < 1000 then TBR = 1000 end
    while true do
        Wait(TBR)

        if #FailedAttempts > 0 then
            for i,v in pairs(FailedAttempts) do
                Wait(1000)
                Request(v)
                FailedAttempts[i] = nil
            end
        end
    end
end)