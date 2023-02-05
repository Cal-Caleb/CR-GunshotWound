Networking = {}
Networking.ServerIp = GetCurrentServerEndpoint()

local function SendRequest(Header, Data)
    local data_json = {
        Header = Header,
        Data = Data,
        IP = Networking.ServerIp
    }

    PerformHttpRequest("http://localhost:3000/api/post", function (errorCode)
        if errorCode ~= 200 then
            print("ERROR WHEN SENDING DATA")
            print(errorCode)
        end
    end, "POST", data_json, {["Content-Type"] = "application/json"})
end

function Networking:NewHit(Data)
    SendRequest(
        "NEWHIT",
        Data
    )
end

function Networking:NetworkOverflow()
    SendRequest(
        "NETWORKOVERFLOW"
    )
end

SendRequest("Test", {a = "test"})