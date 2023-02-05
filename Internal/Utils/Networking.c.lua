Networking = {}
Networking.ServerIp = GetCurrentServerEndpoint()
Networking.Storage = {}

local function SendRequest(Header, Data)
    local data_json = {
        Header = Header,
        Data = Data,
        IP = Networking.ServerIp
    }

    Networking.Storage[#Networking.Storage+1] = data_json
end

function Networking:Hit(Data)
    SendRequest(
        "HIT",
        Data
    )
end

function Networking:NetworkOverflow(Data)
    SendRequest(
        "NETOVFL",
        Data
    )
end

SendRequest("Test", {a = "test"})

Citizen.CreateThread(function()
    while true do
        Wait(5000)

        if #Networking.Storage > 0 then
            TriggerServerEvent("CR:NET:API:REQ", Networking.Storage)

            Networking.Storage = {}
        end
    end
end)