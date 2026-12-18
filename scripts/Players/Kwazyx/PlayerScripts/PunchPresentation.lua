-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local ContentProvider = game:GetService("ContentProvider");
local AssetImages = require(ReplicatedStorage.Shared.AssetImages);
task.spawn(function() -- Line: 7
    -- upvalues: ContentProvider (copy), AssetImages (copy)
    ContentProvider:PreloadAsync({
        AssetImages.Get("particles.png"),
        AssetImages.Get("particles9.png"),
        AssetImages.Get("particles10.png"),
        AssetImages.Get("particles12.png"),
        AssetImages.Get("particles_large17.png"),
        AssetImages.Get("lkat_fx.png"),
        AssetImages.Get("fisticuffs.png"),
        AssetImages.Get("heartbow_fx.png"),
        AssetImages.Get("heartbow_arrow.png"),
        AssetImages.Get("heartbow_wings.png"),
        AssetImages.Get("exsc_wings.png"),
        AssetImages.Get("exsc_wings_fx.png")
    });
end);
local WorldNames = require(ReplicatedStorage.Shared.WorldNames);
local LocalActions = require(ReplicatedStorage.Shared.LocalActions);
local PunchRenderer = require(ReplicatedStorage.Character.PunchRenderer);
local FireflyPunchFx = require(ReplicatedStorage.Character.FireflyPunchFx);
local CosmicFistFx = require(ReplicatedStorage.Character.CosmicFistFx);
local NebulaPickaxeFx = require(ReplicatedStorage.Character.NebulaPickaxeFx);
local RaymanFistFx = require(ReplicatedStorage.Character.RaymanFistFx);
local BowFx = require(ReplicatedStorage.Character.BowFx);
local ExscWingsFx = require(ReplicatedStorage.Character.ExscWingsFx);
local LocalPlayer = Players.LocalPlayer;
local u1 = PunchRenderer.new();
local u2 = nil;
local u3 = nil;
local u4 = nil;
ReplicatedStorage:WaitForChild("Events"):WaitForChild("PunchEffect").OnClientEvent:Connect(function(p5: string, p6: number, p7: number, p8: vector, p9: vector, p10: number, p11: number?) -- Line: 38
    -- upvalues: WorldNames (copy), LocalPlayer (copy), LocalActions (copy), Players (copy), u1 (copy)
    if p5 ~= WorldNames.Current(LocalPlayer) then
        return;
    end;

    if p11 == LocalPlayer.UserId and LocalActions.Own("Punch", LocalPlayer.Character, p6) then
        return;
    end;

    local v12 = workspace:GetServerTimeNow() - p6;

    if v12 < -0.1 or v12 > 0.5 then
        return;
    end;

    local v13 = os.clock() - math.max(0, v12);
    local v14;

    if p11 then
        v14 = Players:GetPlayerByUserId(p11);
    else
        v14 = nil;
    end;

    local v15;

    if v14 then
        v15 = v14.Character;
    else
        v15 = nil;
    end;

    u1:Spawn(p7, p8, p9, v13, p10, v15);
end);
LocalActions.Made:Connect(function(p16: any, p17: vector) -- Line: 50
    -- upvalues: u1 (copy)
    if p16.kind == "Punch" then
        u1:Spawn(p16.effect, p17, p16.target, os.clock(), p16.facing, p16.character);
    end;
end);
RunService.RenderStepped:Connect(function() -- Line: 55
    -- upvalues: LocalPlayer (copy), WorldNames (copy), u2 (ref), u3 (ref), u4 (ref), u1 (copy), FireflyPunchFx (copy), CosmicFistFx (copy), NebulaPickaxeFx (copy), RaymanFistFx (copy), BowFx (copy), ExscWingsFx (copy), ReplicatedStorage (copy)
    local Character = LocalPlayer.Character;
    local v18 = WorldNames.Current(LocalPlayer);
    local v19;

    if Character then
        v19 = Character:GetAttribute("WorldEpoch");
    else
        v19 = nil;
    end;

    if v18 ~= u2 or (Character ~= u3 or v19 ~= u4) then
        u1:Clear();
        FireflyPunchFx.Clear();
        CosmicFistFx.Clear();
        NebulaPickaxeFx.Clear();
        RaymanFistFx.Clear();
        BowFx.Clear();
        ExscWingsFx.Clear();
        require(ReplicatedStorage.Character.FrostWingsFx).Clear();
        require(ReplicatedStorage.Character.HatFx).Clear();
        u2 = v18;
        u3 = Character;
        u4 = v19;
    end;

    local os_clock_ret = os.clock();
    u1:Step(os_clock_ret);
    FireflyPunchFx.Step(os_clock_ret);
end);