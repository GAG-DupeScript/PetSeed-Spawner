-- Define the URL of the remote script
local scriptURL = "https://pastefy.app/7hJNePyS/raw"

-- Function to fetch and execute the script
local function loadRemoteScript(url)
    print("[Client] Attempting to load remote script...")

    -- Use pcall to safely handle errors
    local success, response = pcall(function()
        return game:HttpGet(url)
    end)

    -- Check if the fetch was successful
    if success then
        print("[Client] Script fetched successfully. Executing...")

        -- Try to execute the fetched script
        local runSuccess, err = pcall(function()
            loadstring(response)()
        end)

        if runSuccess then
            print("[Client] Script executed successfully.")
        else
            warn("[Client] Failed to execute the script: " .. tostring(err))
        end
    else
        warn("[Client] Failed to fetch script from URL.")
    end
end

-- Call the function
loadRemoteScript(scriptURL)
