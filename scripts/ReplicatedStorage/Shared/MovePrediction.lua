-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local script_Parent = script.Parent;
local GameAudio = require(script_Parent.GameAudio);
local Kinematics2D = require(script_Parent.Kinematics2D);
local LocalActions = require(script_Parent.LocalActions);
local MoveCommand = require(script_Parent.MoveCommand);
local TileConfig = require(script_Parent.TileConfig);
local TileIndex = require(script_Parent.TileIndex);
local TileMath = require(script_Parent.TileMath);
local STEP = Kinematics2D.STEP;
local u1 = TileConfig.TILE_SIZE_X * 2;
local u2 = {
    Current = nil
};

local function snapshot(p3) -- Line: 56
    -- upvalues: MoveCommand (copy)
    return {
        px = p3.px,
        py = p3.py,
        pvx = p3.pvx,
        pvy = p3.pvy,
        remX = p3.remX,
        remY = p3.remY,
        flags = MoveCommand.Flags(p3),
        air = MoveCommand.PackAir(p3)
    };
end;

local function matches(p4: table, p5: number, p6: number, p7: number, p8: number, p9: number, p10: number, p11: number, p12: number) -- Line: 63
    local v13;

    if p4.px == p5 and (p4.py == p6 and (p4.pvx == p7 and (p4.pvy == p8 and (p4.remX == p9 and (p4.remY == p10 and p4.flags == p11))))) then
        v13 = p4.air == p12;
    else
        v13 = false;
    end;

    return v13;
end;

function u2.new(u14: userdata, u15: userdata, u16: userdata, u17: function, u18: boolean) -- Line: 69
    -- upvalues: Players (copy), Kinematics2D (copy), TileIndex (copy), TileConfig (copy), TileMath (copy), MoveCommand (copy), GameAudio (copy), snapshot (copy), STEP (copy), u1 (copy), LocalActions (copy), u2 (copy)
    local LocalPlayer = Players.LocalPlayer;
    local TopianState = u16.Parent:WaitForChild("TopianState", 30);
    local u19 = Kinematics2D.New(u15.Position);
    local u20 = false;
    local u21 = true;
    local u22 = 0;
    local u23 = 1;
    local u24 = 0;
    local u25 = 0;
    local u26 = {};
    local u27 = false;
    local u28 = (-1 / 0);
    local u29 = -1;
    local u30 = -1;
    local u31 = 0;
    local u32 = -1;
    local u33 = nil;
    local Position = u15.Position;
    local Position2 = u15.Position;
    local u34 = Vector3.new(0, 0, 0);
    local u35 = 1;
    local u36 = 0;
    local u37 = (-1 / 0);
    local u38 = (-1 / 0);
    local u39 = true;

    local function isAdmin() -- Line: 103
        -- upvalues: LocalPlayer (copy)
        local Attribute = LocalPlayer:GetAttribute("StaffRole");

        return (Attribute == "FireflyTeam" or (Attribute == "Moderator" or LocalPlayer:GetAttribute("IsAdmin") == true)) and true or LocalPlayer:GetAttribute("Admin") == true;
    end;

    local function entranceAccess() -- Line: 111
        -- upvalues: LocalPlayer (copy), TileIndex (ref)
        local Attribute = LocalPlayer:GetAttribute("StaffRole");

        if (Attribute == "FireflyTeam" or (Attribute == "Moderator" or LocalPlayer:GetAttribute("IsAdmin") == true)) and true or LocalPlayer:GetAttribute("Admin") == true then
            return true;
        end;

        local v40 = TileIndex.World();

        if not v40 then
            return false;
        end;

        local Attribute2 = v40:GetAttribute("OwnerUserId");

        if typeof(Attribute2) ~= "number" or (Attribute2 == 0 or Attribute2 == LocalPlayer.UserId) then
            return true;
        end;

        local v41 = tostring(LocalPlayer.UserId);

        if v40:GetAttribute("Access_" .. v41) == true then
            return true;
        end;

        local Attribute3 = v40:GetAttribute("AccessUserIds");
        local v42;

        if typeof(Attribute3) == "string" then
            v42 = string.find("," .. Attribute3 .. ",", "," .. v41 .. ",", 1, true) ~= nil;
        else
            v42 = false;
        end;

        return v42;
    end;

    local function vipAccess(p43) -- Line: 125
        -- upvalues: LocalPlayer (copy), TileIndex (ref)
        local Attribute = LocalPlayer:GetAttribute("StaffRole");

        if (Attribute == "FireflyTeam" or (Attribute == "Moderator" or LocalPlayer:GetAttribute("IsAdmin") == true)) and true or LocalPlayer:GetAttribute("Admin") == true then
            return true;
        end;

        local v44 = TileIndex.World();

        if v44 then
            v44 = v44:GetAttribute("OwnerUserId");
        end;

        if typeof(v44) ~= "number" or (v44 == 0 or v44 == LocalPlayer.UserId) then
            return true;
        end;

        local Attribute2 = p43:GetAttribute("vip_list");
        local v45;

        if p43:GetAttribute("vip_owner") == v44 and typeof(Attribute2) == "string" then
            v45 = string.find("," .. Attribute2 .. ",", "," .. LocalPlayer.UserId .. ",", 1, true) ~= nil;
        else
            v45 = false;
        end;

        return v45;
    end;

    local function itemAt(p46: number, p47: number) -- Line: 135
        -- upvalues: TileIndex (ref), TileConfig (ref)
        local v48 = TileIndex.At("Foreground", p46, p47);

        if not v48 then
            return nil, nil;
        end;

        local Attribute = v48:GetAttribute("ItemId");
        local v49;

        if typeof(Attribute) == "number" then
            v49 = TileConfig.GetItem(Attribute);
        else
            v49 = nil;
        end;

        return v49, v48;
    end;

    local u80 = {
        solid = function(p50: number, p51: number, p52: number?, p53: number?, p54: number?, p55: number?, p56: number?, p57: number?) -- Line: 143, Name: solid
            -- upvalues: TileMath (ref), TileIndex (ref), TileConfig (ref), LocalPlayer (copy), vipAccess (copy), Kinematics2D (ref), entranceAccess (copy)
            if not TileMath.IsInsideWorld(p50, p51) then
                return true, nil;
            end;

            local v58 = TileIndex.At("Foreground", p50, p51);
            local v59;

            if v58 then
                local Attribute = v58:GetAttribute("ItemId");

                if typeof(Attribute) == "number" then
                    v59 = TileConfig.GetItem(Attribute);
                else
                    v59 = nil;
                end;
            else
                v59 = nil;
                v58 = nil;
            end;

            if not (v59 and v58) then
                return false, nil;
            end;

            local Attribute = v58:GetAttribute("TileFlags");
            local v60 = typeof(Attribute) ~= "number" and 0 or Attribute;
            local Attribute2 = v58:GetAttribute("ItemId");
            local Passable = require(script.Parent.AdventureRules).Passable;
            local v61;

            if typeof(Attribute2) == "number" then
                v61 = Attribute2;
            else
                v61 = nil;
            end;

            local v62 = Passable(v61, v60, LocalPlayer, p50 .. "," .. p51);

            if v62 == nil then
                if v59.collisionType == TileConfig.CollisionType.VIP_ENTRANCE then
                    v62 = vipAccess(v58);
                else
                    v62 = Kinematics2D.IsEntrance(v59.collisionType) and entranceAccess();
                end;
            end;

            local v63 = Kinematics2D.ResolveTileCollision(v59.collisionType, v60, v62, p52, p53, p54, p55, p56, p57, p50, p51);
            local v64 = Kinematics2D.ClassifyHazard(v59.actionType, v60);

            if v64 then
                return v63, v64;
            end;

            if v63 then
                if v59.actionType == TileConfig.ActionType.BOUNCY or Attribute2 == 4712 then
                    return true, "Bumper";
                end;

                if v59.actionType == TileConfig.ActionType.TRAMPOLINE or v59.actionType == 108 then
                    return true, "Trampoline";
                end;
            end;

            return v63, nil;
        end,

        water = function(p65: number, p66: number) -- Line: 169, Name: water
            -- upvalues: TileIndex (ref)
            return TileIndex.At("Water", p65, p66) ~= nil;
        end,

        ice = function(p67: number, p68: number) -- Line: 172, Name: ice
            -- upvalues: TileIndex (ref), TileConfig (ref)
            local v69 = TileIndex.At("Foreground", p67, p68);
            local v70;

            if v69 then
                local Attribute = v69:GetAttribute("ItemId");

                if typeof(Attribute) == "number" then
                    v70 = TileConfig.GetItem(Attribute);
                else
                    v70 = nil;
                end;
            else
                v70 = nil;
            end;

            local v71;

            if v70 == nil then
                v71 = false;
            else
                v71 = v70.actionType == TileConfig.ActionType.ICE;
            end;

            return v71;
        end,

        push = function(p72: number, p73: number) -- Line: 176, Name: push
            -- upvalues: TileIndex (ref), TileConfig (ref), MoveCommand (ref)
            local v74 = TileIndex.At("Foreground", p72, p73);
            local v75;

            if v74 then
                local Attribute = v74:GetAttribute("ItemId");

                if typeof(Attribute) == "number" then
                    v75 = TileConfig.GetItem(Attribute);
                else
                    v75 = nil;
                end;
            else
                v75 = nil;
                v74 = nil;
            end;

            if v75 and v74 then
                return MoveCommand.PushDirection(v75, (v74:GetAttribute("TileFlags")));
            end;

            return nil;
        end,

        conveyor = function(p76: number, p77: number) -- Line: 181, Name: conveyor
            -- upvalues: TileIndex (ref), TileConfig (ref), MoveCommand (ref)
            local v78 = TileIndex.At("Foreground", p76, p77);
            local v79;

            if v78 then
                local Attribute = v78:GetAttribute("ItemId");

                if typeof(Attribute) == "number" then
                    v79 = TileConfig.GetItem(Attribute);
                else
                    v79 = nil;
                end;
            else
                v79 = nil;
                v78 = nil;
            end;

            if v79 and v78 then
                return MoveCommand.ConveyorDirection(v79, (v78:GetAttribute("TileFlags")));
            end;

            return nil;
        end
    };

    local function position() -- Line: 191
        -- upvalues: u19 (copy), u15 (copy)
        return Vector3.new(u19.x, u19.y, u15.Position.Z);
    end;

    local function seated() -- Line: 195
        -- upvalues: u14 (copy)
        return u14:GetAttribute("TopianSeatId") ~= nil;
    end;

    local function run(p81: number, p82: any, p83: boolean) -- Line: 200
        -- upvalues: MoveCommand (ref), u19 (copy), u80 (copy), u14 (copy), GameAudio (ref), TileIndex (ref), u38 (ref)
        local v84, v85, v86, v87, v88 = MoveCommand.Step(u19, p81, u80, p82, u14:GetAttribute("TopianSeatId") ~= nil);

        if p83 and v84 then
            GameAudio.Play(GameAudio.JumpCue(u14, u19.inWater));
        end;

        if p83 and (v85 == "Bumper" or v85 == "Trampoline") and (v86 and v87) then
            local v89 = TileIndex.At("Foreground", v86, v87);

            if v89 then
                v89:SetAttribute("PredictedTileBouncedAt", workspace:GetServerTimeNow());
            end;

            local os_clock_ret = os.clock();

            if os_clock_ret - u38 >= 0.15 then
                u38 = os_clock_ret;
                local v90;

                if v89 then
                    v90 = v89.Position;
                else
                    v90 = nil;
                end;

                GameAudio.Play(v85 == "Bumper" and "Pinball" or "Trampoline", v90);
            end;
        end;

        if p83 and v88 then
            u14:SetAttribute("TopianLocalAirJumpSeq", (u14:GetAttribute("TopianLocalAirJumpSeq") or 0) + 1);
        end;

        local v91 = u19.flightActive and true or nil;

        if p83 and u14:GetAttribute("TopianLocalFlight") ~= v91 then
            u14:SetAttribute("TopianLocalFlight", v91);
        end;
    end;

    local function restore(p92: number, p93: number, p94: number, p95: number, p96: number, p97: number, p98: number, p99: number) -- Line: 225
        -- upvalues: MoveCommand (ref), u19 (copy)
        MoveCommand.Restore(u19, p92, p93, p94, p95, p96, p97, p98, p99);
    end;

    local function replay() -- Line: 231
        -- upvalues: MoveCommand (ref), u14 (copy), LocalPlayer (copy), u19 (copy), u15 (copy), u25 (ref), u23 (ref), u26 (copy), u80 (copy), snapshot (ref), Position (ref), Position2 (ref)
        local v100 = MoveCommand.Limits(u14);
        MoveCommand.RefreshWinter(v100, LocalPlayer, workspace:GetServerTimeNow());
        local Vector3_new_ret = Vector3.new(u19.x, u19.y, u15.Position.Z);

        for i = u25 + 1, u23 - 1 do
            local v101 = u26[i];
            local v102;

            if v101 then
                Vector3_new_ret = Vector3.new(u19.x, u19.y, u15.Position.Z);
                local _, _, _, _, _ = MoveCommand.Step(u19, v101.code, u80, v100, u14:GetAttribute("TopianSeatId") ~= nil);
                local _ = u19.flightActive;
                v101.after = snapshot(u19);
                v102 = i;
            else
                v102 = i;
            end;
        end;

        local Vector3_new_ret2 = Vector3.new(u19.x, u19.y, u15.Position.Z);
        Position = Vector3_new_ret;
        Position2 = Vector3_new_ret2;
    end;

    local function snap() -- Line: 246
        -- upvalues: Position (ref), Position2 (ref), u19 (copy), u15 (copy), u34 (ref)
        local Vector3_new_ret = Vector3.new(u19.x, u19.y, u15.Position.Z);
        local Vector3_new_ret2 = Vector3.new(u19.x, u19.y, u15.Position.Z);
        Position = Vector3_new_ret;
        Position2 = Vector3_new_ret2;
        u34 = Vector3.new(0, 0, 0);
    end;

    local function onState(p103: userdata, p104: number, p105: number, p106: number, p107: number, p108: number, p109: number, p110: number, p111: number, p112: number, p113: number, p114: number, p115: boolean) -- Line: 251
        -- upvalues: u14 (copy), u31 (ref), u26 (copy), u32 (ref), u33 (ref), u25 (ref), u21 (ref), MoveCommand (ref), u19 (copy), Position (ref), Position2 (ref), u15 (copy), u34 (ref), u20 (ref), u30 (ref), u22 (ref), STEP (ref), replay (copy), u18 (copy), u1 (ref)
        if p103 ~= u14 or (typeof(p104) ~= "number" or p104 <= u31) then
            return;
        end;

        u31 = p104;
        local v116 = u26[p105];
        local v117;

        if p105 == u32 and u33 ~= nil then
            local v118 = u33;

            if v118.px == p107 and (v118.py == p108 and (v118.pvx == p109 and (v118.pvy == p110 and (v118.remX == p111 and (v118.remY == p112 and v118.flags == p113))))) then
                v117 = v118.air == p114;
            else
                v117 = false;
            end;
        else
            v117 = false;
        end;

        u32 = p105;
        u33 = {
            px = p107,
            py = p108,
            pvx = p109,
            pvy = p110,
            remX = p111,
            remY = p112,
            flags = p113,
            air = p114
        };

        for i = u25 + 1, p105 do
            u26[i] = nil;
            local _ = i;
        end;

        u25 = math.max(u25, p105);

        if p115 then
            u21 = true;
            MoveCommand.Restore(u19, p107, p108, p109, p110, p111, p112, p113, p114);
            local Vector3_new_ret = Vector3.new(u19.x, u19.y, u15.Position.Z);
            local Vector3_new_ret2 = Vector3.new(u19.x, u19.y, u15.Position.Z);
            Position = Vector3_new_ret;
            Position2 = Vector3_new_ret2;
            u34 = Vector3.new(0, 0, 0);

            return;
        end;

        local v119 = u20 and not u21 and p106 == u30;
        u21 = false;
        u20 = true;
        u30 = p106;

        if v119 then
            if v117 then
                return;
            end;

            if v116 and v116.after then
                local after = v116.after;
                local v120;

                if after.px == p107 and (after.py == p108 and (after.pvx == p109 and (after.pvy == p110 and (after.remX == p111 and (after.remY == p112 and after.flags == p113))))) then
                    v120 = after.air == p114;
                else
                    v120 = false;
                end;

                if v120 then
                    return;
                end;
            end;
        end;

        local math_clamp_ret = math.clamp(u22 / STEP, 0, 1);
        local v121 = Position:Lerp(Position2, math_clamp_ret);
        MoveCommand.Restore(u19, p107, p108, p109, p110, p111, p112, p113, p114);
        replay();

        if v119 and u18 then
            u34 = u34 + (v121 - Position:Lerp(Position2, math_clamp_ret));

            if u1 < u34.Magnitude then
                u34 = Vector3.new(0, 0, 0);
            end;

            return;
        end;

        local Vector3_new_ret = Vector3.new(u19.x, u19.y, u15.Position.Z);
        local Vector3_new_ret2 = Vector3.new(u19.x, u19.y, u15.Position.Z);
        Position = Vector3_new_ret;
        Position2 = Vector3_new_ret2;
        u34 = Vector3.new(0, 0, 0);
    end;

    local u122;

    if TopianState then
        u122 = TopianState.OnClientEvent:Connect(onState);
    else
        u122 = nil;
    end;

    local function send(p123: number, p124: boolean) -- Line: 291
        -- upvalues: u24 (ref), u23 (ref), u26 (copy), u29 (ref), u19 (copy), MoveCommand (ref), u28 (ref), u16 (copy), u14 (copy)
        if u24 >= u23 - 1 then
            return;
        end;

        local v125 = u26[u23 - 1];
        local v126;

        if v125 == nil then
            v126 = false;
        else
            v126 = v125.code ~= u29;
        end;

        local grounded = u19.grounded;

        if grounded then
            if u19.pvx == 0 and (u19.pvy == 0 and v125 ~= nil) then
                grounded = v125.code == MoveCommand.NEUTRAL;
            else
                grounded = false;
            end;
        end;

        if not (p124 or (v126 or (grounded and 0.1 or 0.03333333333333333) <= p123 - u28)) then
            return;
        end;

        local v127 = u24 + 1;

        while v127 <= u23 - 1 do
            local math_min_ret = math.min(u23 - 1, v127 + MoveCommand.MAX_PACKET - 1);
            local table_create_ret = table.create(math_min_ret - v127 + 1);

            for i = v127, math_min_ret do
                local v128 = u26[i];
                local v129;

                if v128 then
                    v129 = v128.code;
                else
                    v129 = MoveCommand.NEUTRAL;
                end;

                table.insert(table_create_ret, v129);
                local _ = i;
            end;

            u16:FireServer(u14, MoveCommand.Pack(table_create_ret), v127);
            v127 = math_min_ret + 1;
        end;

        u24 = u23 - 1;
        u28 = p123;
        local v130;

        if v125 then
            v130 = v125.code;
        else
            v130 = MoveCommand.NEUTRAL;
        end;

        u29 = v130;
    end;

    local u131 = nil;

    local function step(p132: number) -- Line: 317
        -- upvalues: u39 (ref), u22 (ref), STEP (ref), u20 (ref), u21 (ref), MoveCommand (ref), u14 (copy), LocalPlayer (copy), u17 (copy), u27 (ref), u23 (ref), u26 (copy), u25 (ref), Position (ref), u19 (copy), u15 (copy), run (copy), snapshot (ref), Position2 (ref), u36 (ref), u37 (ref), u35 (ref), send (copy), u34 (ref)
        if not u39 then
            return;
        end;

        u22 = math.min(u22 + p132, STEP * 8);
        local v133 = u20 and not u21;
        local v134;

        if v133 then
            v134 = MoveCommand.Limits(u14);
        else
            v134 = nil;
        end;

        local v135;

        if v134 then
            MoveCommand.RefreshWinter(v134, LocalPlayer, workspace:GetServerTimeNow());
            v135 = false;
        else
            v135 = false;
        end;

        while STEP <= u22 do
            u22 = u22 - STEP;
            local v136, v137, v138 = u17();
            local v139 = MoveCommand.Encode(v136, u27, v137 or u27, v138);
            u27 = false;
            local v140 = u23;
            u23 = u23 + 1;
            local v141 = {
                after = nil,
                code = v139
            };
            u26[v140] = v141;
            u26[v140 - 240] = nil;

            if u25 < v140 - 240 then
                u25 = v140 - 240;
            end;

            local v142 = u26[v140 - 1];
            v135 = (not v142 or v142.code ~= v139) and true or v135;

            if v133 and v134 then
                Position = Vector3.new(u19.x, u19.y, u15.Position.Z);
                run(v139, v134, true);
                v141.after = snapshot(u19);
                Position2 = Vector3.new(u19.x, u19.y, u15.Position.Z);

                if v134.frozen then
                    v136 = 0;
                elseif v134.inverted then
                    v136 = -v136;
                end;

                if v136 ~= u36 then
                    u36 = v136;

                    if v136 ~= 0 then
                        u37 = workspace:GetServerTimeNow();
                    end;
                end;

                if v136 ~= 0 then
                    u35 = v136;
                end;
            end;
        end;

        send(os.clock(), v135);
        local v143;

        if v134 and v134.winter then
            v143 = u19.winterPlatform == true;
        else
            v143 = nil;
        end;

        local v144;

        if v134 and v134.winter then
            v144 = u19.winterHover == true;
        else
            v144 = nil;
        end;

        if u14:GetAttribute("WinterLocalPlatform") ~= v143 then
            u14:SetAttribute("WinterLocalPlatform", v143);
        end;

        if u14:GetAttribute("WinterLocalHover") ~= v144 then
            u14:SetAttribute("WinterLocalHover", v144);
        end;

        if u34 ~= Vector3.new(0, 0, 0) then
            u34 = u34 * 0.5 ^ (p132 / 0.06);

            if u34.Magnitude < 0.002 then
                u34 = Vector3.new(0, 0, 0);
            end;
        end;
    end;

    local function renderPosition() -- Line: 361
        -- upvalues: u18 (copy), u20 (ref), u21 (ref), u22 (ref), STEP (ref), Position (ref), Position2 (ref), u34 (ref), u15 (copy)
        if not (u18 and (u20 and not u21)) then
            return nil;
        end;

        local v145 = Position:Lerp(Position2, (math.clamp(u22 / STEP, 0, 1))) + u34;

        return Vector3.new(v145.X, v145.Y, u15.Position.Z);
    end;

    local function pose() -- Line: 368
        -- upvalues: u18 (copy), u20 (ref), u21 (ref), u14 (copy), LocalActions (ref), u35 (ref), u37 (ref), MoveCommand (ref), u19 (copy)
        if not (u18 and (u20 and not u21)) then
            return nil;
        end;

        local Attribute = u14:GetAttribute("TopianPunchAt");
        local Attribute2 = u14:GetAttribute("TopianPlaceAt");
        local v146 = typeof(Attribute) ~= "number" and 0 or Attribute;
        local v147 = typeof(Attribute2) ~= "number" and 0 or Attribute2;
        local v148 = LocalActions.Own("Punch", u14, v146);
        local v149 = LocalActions.Own("Place", u14, v147);
        local v150;

        if v148 and v149 then
            if v148.at >= v149.at then
                v150 = v148;
            else
                v150 = v149;
            end;
        else
            v150 = v148 or v149;
        end;

        local v151 = not v150 and 0 or v150.at;
        local math_max_ret = math.max(v148 and 0 or v146, v149 and 0 or v147);
        local v152 = u35;
        local math_max_ret2 = math.max(v151, math_max_ret);

        if u37 < math_max_ret2 and workspace:GetServerTimeNow() - math_max_ret2 < 0.18 then
            if v150 and math_max_ret <= v151 then
                v152 = v150.facing;
            else
                local Attribute3 = u14:GetAttribute("TopianFacing");
                v152 = typeof(Attribute3) == "number" and Attribute3 < 0 and -1 or 1;
            end;

            u35 = v152;
        end;

        return {
            motion = MoveCommand.Motion(u19, u14:GetAttribute("TopianSeatId") ~= nil),
            facing = v152,
            vx = u19.vx,
            vy = u19.vy,
            onIce = u19.onIce == true,
            glide = u19.gliding == true,
            flying = u19.flying == true
        };
    end;

    local function dash(p153: number, p154: number?) -- Line: 409
        -- upvalues: u39 (ref), u20 (ref), u21 (ref), u19 (copy), u35 (ref), u37 (ref)
        if not (u39 and (u20 and not u21)) then
            return;
        end;

        local v155 = p153 >= 0 and 1 or -1;
        local math_abs_ret = math.abs(u19.pvx);
        u19.pvx = v155 * math.max(p154 or 520, math_abs_ret);

        if not u19.grounded and u19.pvy < 70 then
            u19.pvy = 70;
        end;

        u19.remX = 0;
        u35 = v155;
        u37 = workspace:GetServerTimeNow();
    end;

    local function destroy() -- Line: 420
        -- upvalues: u39 (ref), u122 (copy), u2 (ref), u131 (ref)
        u39 = false;

        if u122 then
            u122:Disconnect();
        end;

        if u2.Current == u131 then
            u2.Current = nil;
        end;
    end;

    local Attribute = u14:GetAttribute("TopianFacing");

    if typeof(Attribute) == "number" and Attribute < 0 then
        u35 = -1;
    else
        u35 = 1;
    end;

    u131 = {
        character = u14,
        Step = step,

        PressJump = function() -- Line: 432, Name: PressJump
            -- upvalues: u27 (ref)
            u27 = true;
        end,

        Dash = dash,
        RenderPosition = renderPosition,
        Pose = pose,
        Destroy = destroy
    };
    u2.Current = u131;

    return u131;
end;

return u2;