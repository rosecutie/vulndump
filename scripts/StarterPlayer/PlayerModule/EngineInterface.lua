-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
require(script.Parent.Types);

return {
    update = function(p1) -- Line: 18, Name: update
        -- upvalues: Players (copy)
        local engineInterface = p1.engineInterface;
        local LocalPlayer = Players.LocalPlayer;
        local v2;

        if LocalPlayer then
            v2 = LocalPlayer.Character;
        else
            v2 = nil;
        end;

        local v3;

        if v2 then
            v3 = v2:FindFirstChildOfClass("Humanoid");
        else
            v3 = nil;
        end;

        if LocalPlayer ~= engineInterface.player or (v2 ~= engineInterface.character or v3 ~= engineInterface.humanoid) then
            engineInterface.player = LocalPlayer;
            engineInterface.character = v2;
            engineInterface.humanoid = v3;
            engineInterface.characterChanged = true;
        end;
    end,

    cleanDirty = function(p4) -- Line: 37, Name: cleanDirty
        p4.engineInterface.characterChanged = false;
    end
};