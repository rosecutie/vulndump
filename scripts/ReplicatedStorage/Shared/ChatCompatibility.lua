-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local u13 = {
    REMOTE_NAME = "ChatCompatibility",
    ICON_IMAGE = "chat_muted_icon.png",

    NewState = function() -- Line: 27, Name: NewState
        return {
            selfCanChat = true,
            blocked = {}
        };
    end,

    ApplyPacket = function(p1: table, p2: any, p3: any, p4: any) -- Line: 34, Name: ApplyPacket
        if p2 == "Snapshot" and typeof(p3) == "table" then
            p1.selfCanChat = p3.selfCanChat ~= false;
            table.clear(p1.blocked);
            local blocked = p3.blocked;

            if typeof(blocked) == "table" then
                for i, v in pairs(blocked) do
                    if typeof(i) == "number" and typeof(v) == "number" then
                        p1.blocked[math.floor(v)] = true;
                    elseif typeof(i) == "string" and v == true then
                        local v5 = tonumber(i);

                        if v5 then
                            p1.blocked[math.floor(v5)] = true;
                        end;
                    elseif typeof(i) == "number" and v == true then
                        p1.blocked[math.floor(i)] = true;
                    end;
                end;
            end;

            return true, nil;
        end;

        if p2 == "Peer" and (typeof(p3) == "number" and typeof(p4) == "boolean") then
            local math_floor_ret = math.floor(p3);
            local v6 = not p4;

            if p1.blocked[math_floor_ret] == true == v6 then
                return false, nil;
            end;

            p1.blocked[math_floor_ret] = v6 and true or nil;

            return true, math_floor_ret;
        end;

        if p2 ~= "Remove" or typeof(p3) ~= "number" then
            return false, nil;
        end;

        local math_floor_ret = math.floor(p3);

        if p1.blocked[math_floor_ret] == nil then
            return false, nil;
        end;

        p1.blocked[math_floor_ret] = nil;

        return true, math_floor_ret;
    end,

    CanChat = function(p7: table, p8: number, p9: number) -- Line: 74, Name: CanChat
        if p9 == p8 then
            return true;
        end;

        if p7.selfCanChat then
            return p7.blocked[p9] ~= true;
        end;

        return false;
    end,

    ShowNameplateIcon = function(p10: table, p11: number, p12: number) -- Line: 88, Name: ShowNameplateIcon
        if p12 == p11 then
            return false;
        end;

        if p10.selfCanChat then
            return p10.blocked[p12] == true;
        end;

        return false;
    end
};
local u14 = u13.NewState();
local u15 = {};
local u16 = false;

local function notify(p17: number?) -- Line: 102
    -- upvalues: u15 (copy)
    for _, v in ipairs(table.clone(u15)) do
        local success, result = pcall(v, p17);

        if not success then
            warn("[ChatCompatibility] listener error:", result);
        end;
    end;
end;

function u13.Start() -- Line: 111
    -- upvalues: u16 (ref), RunService (copy), Players (copy), u13 (copy), u14 (copy), notify (copy), ReplicatedStorage (copy)
    if u16 or not RunService:IsClient() then
        return;
    end;

    u16 = true;
    Players.PlayerRemoving:Connect(function(p18: userdata) -- Line: 117
        -- upvalues: u13 (ref), u14 (ref), notify (ref)
        local v19, v20 = u13.ApplyPacket(u14, "Remove", p18.UserId, nil);

        if v19 then
            notify(v20);
        end;
    end);
    task.spawn(function() -- Line: 124
        -- upvalues: ReplicatedStorage (ref), u13 (ref), u14 (ref), notify (ref)
        local Events = ReplicatedStorage:WaitForChild("Events", 60);

        if not Events then
            return;
        end;

        local v21 = Events:WaitForChild(u13.REMOTE_NAME, 60);

        if not (v21 and v21:IsA("RemoteEvent")) then
            return;
        end;

        v21.OnClientEvent:Connect(function(p22, p23, p24) -- Line: 133
            -- upvalues: u13 (ref), u14 (ref), notify (ref)
            local v25, v26 = u13.ApplyPacket(u14, p22, p23, p24);

            if v25 then
                notify(v26);
            end;
        end);
        v21:FireServer("Request");
    end);
end;

function u13.SelfCanChat() -- Line: 143
    -- upvalues: u14 (copy)
    return u14.selfCanChat;
end;

function u13.CanChatWith(p27: number) -- Line: 147
    -- upvalues: Players (copy), u13 (copy), u14 (copy)
    local LocalPlayer = Players.LocalPlayer;

    return u13.CanChat(u14, not LocalPlayer and 0 or LocalPlayer.UserId, p27);
end;

function u13.ShouldShowBadge(p28: number) -- Line: 153
    -- upvalues: Players (copy), u13 (copy), u14 (copy)
    local LocalPlayer = Players.LocalPlayer;

    return u13.ShowNameplateIcon(u14, not LocalPlayer and 0 or LocalPlayer.UserId, p28);
end;

function u13.OnChanged(u29: function) -- Line: 159
    -- upvalues: u15 (copy)
    table.insert(u15, u29);
    local u30 = true;

    return function() -- Line: 162
        -- upvalues: u30 (ref), u15 (ref), u29 (copy)
        if not u30 then
            return;
        end;

        u30 = false;
        local table_find_ret = table.find(u15, u29);

        if table_find_ret then
            table.remove(u15, table_find_ret);
        end;
    end;
end;

return u13;