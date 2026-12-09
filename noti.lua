local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ClientUI = require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("UI"))
local Defs = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Defs"))

local OrigHasPass = OrigHasPass or Defs.HasPass

local function UnlockAllGamepasses(enabled)
    pcall(function()
        local d = ClientUI.Data()
        if type(d) ~= "table" then return end

        d.passes = d.passes or {}
        for k, p in pairs(Defs.PassByKey or {}) do
            d.passes[k] = enabled and true or nil
            if p and p.id then
                d.passes[tostring(p.id)] = enabled and true or nil
            end
        end

        if enabled then
            Defs.HasPass = function() return true end
        elseif OrigHasPass then
            Defs.HasPass = OrigHasPass
        end

        if ClientUI.RefreshAutoSkip then
            ClientUI.RefreshAutoSkip()
        end
    end)
end
UnlockAllGamepasses(true)
