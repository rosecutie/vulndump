-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");

local function exclude(p1: userdata) -- Line: 12
    if p1:IsA("LayerCollector") then
        p1.AutoLocalize = false;
    end;
end;

local function watch(p2: userdata) -- Line: 16
    -- upvalues: exclude (copy)
    p2.DescendantAdded:Connect(exclude);

    for _, descendant in ipairs(p2:GetDescendants()) do
        if descendant:IsA("LayerCollector") then
            descendant.AutoLocalize = false;
        end;
    end;
end;

watch(workspace);
watch(Players.LocalPlayer:WaitForChild("PlayerGui"));