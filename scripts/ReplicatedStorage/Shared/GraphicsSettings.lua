-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local ClientSettings = require(script.Parent.ClientSettings);
local u1 = {};
local LocalPlayer = Players.LocalPlayer;
local u2 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
local u3 = {
    detail = "d",
    boost = "b",
    fps = "f",
    shaders = "sh"
};
local BindableEvent = Instance.new("BindableEvent");
u1.Changed = BindableEvent.Event;

function u1.Detail() -- Line: 25
    -- upvalues: ClientSettings (copy)
    return ClientSettings.Get("d");
end;

function u1.Boost() -- Line: 26
    -- upvalues: ClientSettings (copy)
    return ClientSettings.Get("b") == true;
end;

function u1.ShowFps() -- Line: 27
    -- upvalues: ClientSettings (copy)
    return ClientSettings.Get("f") == true;
end;

function u1.ShadersWanted() -- Line: 28
    -- upvalues: ClientSettings (copy)
    return ClientSettings.Get("sh") == true;
end;

function u1.Shaders() -- Line: 31
    -- upvalues: ClientSettings (copy), u1 (copy)
    local v4;

    if ClientSettings.Get("sh") == true then
        v4 = not u1.Boost();
    else
        v4 = false;
    end;

    return v4;
end;

function u1.HasChoice() -- Line: 35
    -- upvalues: ClientSettings (copy)
    return ClientSettings.HasChoice();
end;

function u1.LowEnd() -- Line: 38
    -- upvalues: u1 (copy)
    return u1.Boost() or u1.Detail() < 0.35;
end;

function u1.HideDamageNumbers() -- Line: 41
    -- upvalues: ClientSettings (copy), u1 (copy)
    local v5 = ClientSettings.Get("hdn");

    if v5 == "1" or v5 == true then
        return true;
    end;

    if v5 == "0" or v5 == false then
        return false;
    end;

    return u1.LowEnd();
end;

function u1.Tier() -- Line: 48
    -- upvalues: u1 (copy)
    local v6 = u1.Detail();

    return v6 < 0.35 and "Low" or (v6 < 0.7 and "Medium" or "High");
end;

function u1.TileShadows() -- Line: 55
    -- upvalues: u1 (copy), u2 (copy)
    return u1.Shaders() or (u2 and 0.7 or 0.35) <= u1.Detail();
end;

function u1.AvatarShadows() -- Line: 61
    -- upvalues: u1 (copy), u2 (copy)
    return u1.Shaders() or (u2 and 0.7 or 0.35) <= u1.Detail();
end;

function u1.FireShimmer() -- Line: 64
    -- upvalues: u1 (copy)
    local v7;

    if u1.Detail() >= 0.35 then
        v7 = not u1.Boost();
    else
        v7 = false;
    end;

    return v7;
end;

function u1.ParticleRate() -- Line: 68
    -- upvalues: u1 (copy)
    local v8 = u1.Detail();

    if u1.Boost() then
        return math.min(v8, 0.5);
    end;

    return v8;
end;

function u1.WeatherParticles() -- Line: 73
    -- upvalues: u1 (copy)
    return u1.Boost() and 0.3 or 0.3 + 0.7 * u1.Detail();
end;

local function shortView() -- Line: 78
    -- upvalues: u1 (copy)
    return u1.Boost() or u1.Tier() == "Low";
end;

function u1.MaxZoomTiles() -- Line: 83
    -- upvalues: u2 (copy), u1 (copy)
    return u2 and ((u1.Boost() or u1.Tier() == "Low") and 15 or 18) or ((u1.Boost() or u1.Tier() == "Low") and 16 or 24);
end;

function u1.CullMargin() -- Line: 88
    -- upvalues: u1 (copy)
    return (u1.Boost() or u1.Tier() == "Low") and 1 or 2;
end;

function u1.AnimationInterval() -- Line: 93
    -- upvalues: u1 (copy)
    return u1.Boost() and 0.05 or 0.03333333333333333;
end;

function u1.WeatherInterval() -- Line: 98
    -- upvalues: u1 (copy)
    return u1.Boost() and 0.05 or 0.03333333333333333;
end;

function u1.PlainSky() -- Line: 104
    -- upvalues: u1 (copy)
    return u1.Boost() or u1.Tier() == "Low";
end;

function u1.DropBob() -- Line: 105
    -- upvalues: u1 (copy)
    return not u1.Boost();
end;

function u1.ParticleBudget() -- Line: 109
    -- upvalues: u1 (copy), u2 (copy)
    local v9 = u1.Detail();
    local v10;

    if u2 then
        v10 = 30 + 90 * v9;
    else
        v10 = 60 + 160 * v9;
    end;

    if u1.Boost() then
        v10 = v10 / 2;
    end;

    return math.floor(v10);
end;

function u1.ParticleInterval() -- Line: 117
    -- upvalues: u2 (copy), u1 (copy)
    return u2 and (u1.Boost() and 0.05 or 0.03333333333333333) or (u1.Boost() and 0.03333333333333333 or 0.016666666666666666);
end;

function u1.CrowdMode() -- Line: 128
    -- upvalues: ClientSettings (copy)
    local v11 = ClientSettings.Get("crd");

    return v11 == "on" and "on" or (v11 == "off" and "off" or "auto");
end;

function u1.CrowdFullDetail() -- Line: 133
    -- upvalues: u1 (copy), u2 (copy)
    return u1.CrowdMode() == "on" and 4 or ((u1.Boost() or u1.Tier() == "Low") and 6 or (u2 and 8 or 12));
end;

function u1.CrowdStep() -- Line: 139
    -- upvalues: u1 (copy)
    return (u1.Boost() or u1.Tier() == "Low") and 4 or 3;
end;

local u12 = setmetatable({}, {
    __mode = "k"
});

function u1.SetCrowdLite(p13: userdata, p14: boolean) -- Line: 145
    -- upvalues: u12 (copy)
    u12[p13] = p14 and true or nil;
end;

function u1.CrowdLite(p15: userdata?) -- Line: 148
    -- upvalues: u12 (copy)
    local v16;

    if p15 == nil then
        v16 = false;
    else
        v16 = u12[p15] == true;
    end;

    return v16;
end;

local function publish() -- Line: 152
    -- upvalues: LocalPlayer (copy), u1 (copy), BindableEvent (copy)
    local v17 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v17 then
        v17:SetAttribute("GraphicDetail", u1.Detail());
        v17:SetAttribute("PerformanceBoost", u1.Boost());
        v17:SetAttribute("ShadersEnabled", u1.Shaders());
    end;

    BindableEvent:Fire();
end;

function u1.Set(p18: string, p19: any) -- Line: 163
    -- upvalues: u3 (copy), ClientSettings (copy)
    local v20 = u3[p18];

    if v20 then
        ClientSettings.Set(v20, p19);
    end;
end;

ClientSettings.Changed:Connect(function(p21: string?) -- Line: 168
    -- upvalues: publish (copy)
    if p21 == nil or (p21 == "d" or (p21 == "b" or (p21 == "f" or p21 == "sh"))) then
        publish();
    end;
end);
task.defer(publish);

return u1;