-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local ChefLevels = require(script_Parent.ChefLevels);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local DinerConfig = require(script_Parent.DinerConfig);
local Cooking = require(script_Parent.Cooking);
local GameConsole = require(script_Parent.GameConsole);
local OvenCookbook = require(script_Parent.OvenCookbook);
local GameAudio = require(script_Parent.GameAudio);
local InventoryConfig = require(script_Parent.InventoryConfig);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local ItemTint = require(script_Parent.ItemTint);
local TileConfig = require(script_Parent.TileConfig);
local TileIndex = require(script_Parent.TileIndex);
local TileMath = require(script_Parent.TileMath);
local TilePuffs = require(script_Parent.TilePuffs);
local WorldSprites = require(script_Parent.WorldSprites);
local v1 = {};
local LocalPlayer = Players.LocalPlayer;
local FOREGROUND = TileConfig.Layers.FOREGROUND;
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local u2 = TILE_SIZE_X * 9;
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(15, 59, 78);
local Color3_fromRGB_ret2 = Color3.fromRGB(118, 248, 200);
local Color3_fromRGB_ret3 = Color3.fromRGB(16, 84, 72);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 221, 130);
local Color3_fromRGB_ret5 = Color3.fromRGB(195, 228, 241);
local Color3_fromRGB_ret6 = Color3.fromRGB(10, 39, 54);
local Color3_fromRGB_ret7 = Color3.fromRGB(22, 83, 108);
local Color3_fromRGB_ret8 = Color3.fromRGB(70, 62, 60);
local u3 = AssetImages.Get("particles.png");
local Vector2_new_ret = Vector2.new(32, 32);
local Vector2_new_ret2 = Vector2.new(416, 64);
local Vector2_new_ret3 = Vector2.new(480, 64);
local Vector2_new_ret4 = Vector2.new(384, 64);
local u4 = { Vector2.new(64, 0), Vector2.new(96, 0), Vector2.new(128, 0) };
local u5 = { Cooking.SUGAR, Cooking.SALT, Cooking.PEPPER };

local function nameOf(p6: number) -- Line: 93
    -- upvalues: ItemAtlas (copy)
    local v7 = ItemAtlas[p6];

    if v7 then
        return v7.name;
    end;

    return "Item " .. p6;
end;

local function escape(p8: string) -- Line: 98
    return p8:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

local function hex(p9) -- Line: 102
    return string.format("#%02x%02x%02x", math.round(p9.R * 255), math.round(p9.G * 255), (math.round(p9.B * 255)));
end;

local function now() -- Line: 106
    return workspace:GetServerTimeNow();
end;

local function epoch() -- Line: 110
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldEpoch");
    end;

    return Character;
end;

local function rootPosition() -- Line: 115
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if Character then
        Character = Character.Position;
    end;

    return Character;
end;

local function dinerPantry() -- Line: 122
    -- upvalues: LocalPlayer (copy), DinerConfig (copy)
    local Attribute = LocalPlayer:GetAttribute(DinerConfig.PANTRY_ATTRIBUTE);

    if typeof(Attribute) == "string" then
        return DinerConfig.DecodePantry(Attribute);
    end;

    return nil;
end;

local function usable(p10: number) -- Line: 129
    -- upvalues: LocalPlayer (copy), DinerConfig (copy), InventoryConfig (copy)
    local Attribute = LocalPlayer:GetAttribute(DinerConfig.PANTRY_ATTRIBUTE);
    local v11;

    if typeof(Attribute) == "string" then
        v11 = DinerConfig.DecodePantry(Attribute);
    else
        v11 = nil;
    end;

    return v11 and (v11[p10] or 0) or InventoryConfig.Movable(LocalPlayer, p10);
end;

local function clock(p12: number) -- Line: 135
    local math_floor_ret = math.floor(p12);
    local math_max_ret = math.max(0, math_floor_ret);

    return string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
end;

local function make(p13: string, p14: table, p15: userdata?) -- Line: 142
    local Instance_new_ret = Instance.new(p13);

    for i, v in pairs(p14) do
        Instance_new_ret[i] = v;
    end;

    if p15 then
        Instance_new_ret.Parent = p15;
    end;

    return Instance_new_ret;
end;

local function text(p16: userdata, p17: table) -- Line: 149
    -- upvalues: InventoryChrome (copy), Color3_new_ret (copy)
    local v18 = {
        BackgroundTransparency = 1,
        TextSize = 13,
        TextStrokeTransparency = 1,
        TextWrapped = false,
        FontFace = InventoryChrome.FONT_BODY,
        TextColor3 = Color3_new_ret,
        TextXAlignment = Enum.TextXAlignment.Left
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in pairs(v18) do
        TextLabel[i] = v;
    end;

    if p16 then
        TextLabel.Parent = p16;
    end;

    for i, v in pairs(p17) do
        TextLabel[i] = v;
    end;

    return TextLabel;
end;

local function key(p19: userdata, p20: string, p21: string, p22: number) -- Line: 159
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret7 (copy)
    local v23, v24 = GameConsole.PixelButton(p19, p20, Color3_fromRGB_ret7);
    v24.Text = p21;
    v24.TextSize = p22;
    v23.AutoButtonColor = true;

    return v23, v24;
end;

local function icon(p25: userdata, p26: number, p27: number, p28: table?) -- Line: 167
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local v29 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(p27, p27)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v29) do
        Frame[i] = v;
    end;

    if p25 then
        Frame.Parent = p25;
    end;

    if p28 then
        for i, v in pairs(p28) do
            Frame[i] = v;
        end;
    end;

    local v30 = ItemAtlas[p26];

    if v30 then
        ItemIcon.Draw(Frame, v30, UDim2.fromScale(1, 1));
    end;

    return Frame;
end;

local function fadeIcon(p31: userdata, p32: number) -- Line: 177
    for _, descendant in ipairs(p31:GetDescendants()) do
        if descendant:IsA("ImageLabel") then
            descendant.ImageTransparency = p32;
        end;
    end;
end;

local function flameImage(p33: userdata, p34: number) -- Line: 184
    -- upvalues: u3 (copy), Vector2_new_ret2 (copy), Vector2_new_ret (copy)
    local v35 = {
        BackgroundTransparency = 1,
        Image = u3,
        ImageRectOffset = Vector2_new_ret2 + Vector2.new(0.1, 0.1),
        ImageRectSize = Vector2_new_ret - Vector2.new(0.2, 0.2),
        ResampleMode = Enum.ResamplerMode.Pixelated,
        Size = UDim2.fromOffset(p34, p34)
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in pairs(v35) do
        ImageLabel[i] = v;
    end;

    if p33 then
        ImageLabel.Parent = p33;
    end;

    return ImageLabel;
end;

local function analyse(p36: any, p37: number) -- Line: 216
    -- upvalues: Cooking (copy), Color3_fromRGB_ret4 (copy), ItemAtlas (copy), Color3_fromRGB_ret5 (copy)
    local v38 = Cooking.HeatOf(p36);
    local rate = Cooking.HEATS[v38].rate;
    local v39 = Cooking.Elapsed(p36, p37);
    local v40 = Cooking.Exact(p36, function() -- Line: 220
        return true;
    end);
    local v41 = Cooking.Candidates(p36);
    local v42 = nil;

    if p36.guide then
        for _, v in ipairs(v41) do
            if v.result == p36.guide then
                v42 = v;
            end;
        end;
    end;

    if v40 then
        v42 = v40;
    elseif not v42 then
        if #v41 == 1 then
            v42 = v41[1];
        else
            v42 = nil;
        end;
    end;

    local v43 = {
        title = "",
        titleIcon = nil,
        ready = false,
        smoking = false,
        heat = v38,
        elapsed = p37 - p36.items[1].t,
        titleColor = Color3_fromRGB_ret4,
        rows = {}
    };

    if v40 then
        local result = v40.result;
        local v44 = ItemAtlas[result];
        local v45;

        if v44 then
            v45 = v44.name;
        else
            v45 = "Item " .. result;
        end;

        local result2 = v40.result;
        v43.title = v45;
        v43.titleIcon = result2;
    elseif v42 then
        local result = v42.result;
        local v46 = ItemAtlas[result];
        local v47;

        if v46 then
            v47 = v46.name;
        else
            v47 = "Item " .. result;
        end;

        local result2 = v42.result;
        v43.title = v47 .. "?";
        v43.titleIcon = result2;
    elseif #v41 > 1 then
        v43.title = string.format("%d dishes possible...", #v41);
        v43.titleColor = Color3_fromRGB_ret5;
    else
        local Color3_fromRGB_ret9 = Color3.fromRGB(255, 150, 120);
        local BLAND_MUSH = Cooking.BLAND_MUSH;
        v43.title = "Mystery Mush!";
        v43.titleColor = Color3_fromRGB_ret9;
        v43.titleIcon = BLAND_MUSH;
    end;

    local v48, v49;

    if v42 then
        v48, v49 = Cooking.Assign(v42, p36, p37);
    else
        v48 = {};
        v49 = {};
    end;

    local v50 = {
        [Cooking.SUGAR] = 0,
        [Cooking.SALT] = 0,
        [Cooking.PEPPER] = 0
    };
    local v51 = true;

    for i, v in ipairs(p36.items) do
        if Cooking.IsSpice(v.id) then
            local id = v.id;
            v50[id] = v50[id] + 1;
        else
            local v52;

            if v42 and v48[i] then
                v52 = v42.steps[v48[i]];
            else
                v52 = nil;
            end;

            local v53 = Cooking.Progress(p36, v.t, p37);

            if v52 and v52.anytime then
                local rows = v43.rows;
                local v54 = {
                    kind = "item",
                    id = v.id
                };
                local id = v.id;
                local v55 = ItemAtlas[id];
                local v56;

                if v55 then
                    v56 = v55.name;
                else
                    v56 = "Item " .. id;
                end;

                v54.label = "<font color=\"#ffe08a\">Mixed</font> " .. v56:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
                table.insert(rows, v54);
            else
                local v57;

                if v42 and v52 then
                    v57 = v42.punch - v52.at;
                else
                    v57 = Cooking.Typical(v.id) or 30;
                end;

                local v58 = Cooking.Doneness(v53, v57);

                if v58.key ~= "Perfect" then
                    v51 = false;
                end;

                if v58.score >= 7 then
                    v43.smoking = true;
                end;

                local rows = v43.rows;
                local v59 = {
                    kind = "item",
                    id = v.id,
                    cooked = v53,
                    ideal = v57,
                    doneness = v58
                };
                local string_format = string.format;
                local color = v58.color;
                local string_format_ret = string.format("#%02x%02x%02x", math.round(color.R * 255), math.round(color.G * 255), (math.round(color.B * 255)));
                local id = v.id;
                local v60 = ItemAtlas[id];
                local v61;

                if v60 then
                    v61 = v60.name;
                else
                    v61 = "Item " .. id;
                end;

                v59.label = string_format("<font color=\"%s\">%s</font> %s", string_format_ret, v58.label, (v61:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
                table.insert(rows, v59);
            end;
        end;
    end;

    local v62 = 0;

    if v42 then
        for i, v in ipairs(v42.steps) do
            if not v49[i] then
                v62 = v62 + 1;
                local v63 = (v.at - v39) / rate;
                local v64 = nil;
                local v65, v66;

                if v.anytime then
                    v65 = Color3_fromRGB_ret5;
                    v66 = "add any time";
                elseif v63 > 0.75 then
                    v66 = string.format("add in %ds", (math.ceil(v63)));
                    v65 = Color3_fromRGB_ret5;
                elseif v63 > -2 then
                    v65 = Color3_fromRGB_ret4;
                    v66 = "ADD NOW!";
                    v64 = true;
                else
                    v65 = Color3.fromRGB(255, 150, 90);
                    v66 = "add now! (late)";
                    v64 = true;
                end;

                local rows = v43.rows;
                local v67 = {
                    kind = "ghost",
                    id = v.id
                };
                local id = v.id;
                local v68 = ItemAtlas[id];
                local v69;

                if v68 then
                    v69 = v68.name;
                else
                    v69 = "Item " .. id;
                end;

                v67.label = v69:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. " · " .. v66;
                v67.color = v65;
                v67.pulse = v64;
                v67.addable = v.anytime or v63 <= 0.75;
                table.insert(rows, v67);
            end;
        end;
    end;

    local v70;

    if v42 == nil then
        v70 = false;
    else
        v70 = v42.sugar + v42.salt + v42.pepper > 0;
    end;

    if v70 or v50[Cooking.SUGAR] + v50[Cooking.SALT] + v50[Cooking.PEPPER] > 0 then
        table.insert(v43.rows, {
            kind = "spices",
            id = 0,
            label = ""
        });
    end;

    if v40 == nil then
        v51 = false;
    elseif v62 ~= 0 then
        v51 = false;
    end;

    v43.ready = v51;

    if v43.ready then
        table.insert(v43.rows, 1, {
            kind = "ready",
            id = 0,
            label = "PUNCH TO SERVE!"
        });
    end;

    v43.spices = v50;
    v43.recipe = v42;

    return v43;
end;

local function cardScale() -- Line: 318
    local workspace_CurrentCamera = workspace.CurrentCamera;

    return math.clamp((not workspace_CurrentCamera and 480 or workspace_CurrentCamera.ViewportSize.Y) / 480, 0.72, 1);
end;

local function fitCard(p71: table) -- Line: 325
    local gui = p71.gui;
    local panel = p71.panel;
    local fit = p71.fit;

    if not (gui and (panel and fit)) then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local math_clamp_ret = math.clamp((not workspace_CurrentCamera and 480 or workspace_CurrentCamera.ViewportSize.Y) / 480, 0.72, 1);
    fit.Scale = math_clamp_ret;
    panel.Size = UDim2.fromOffset(250, p71.height);
    panel.Position = UDim2.new(0.5, 0, 1, -math.round(math_clamp_ret * 3));
    gui.Size = UDim2.fromOffset(math.ceil(math_clamp_ret * 256), (math.ceil((p71.height + 6) * math_clamp_ret)));
end;

local u72 = {};
local u73 = nil;
local u74 = nil;
local u75 = nil;
local u76 = WorldSprites.Layer("Ovens");

local function anchorPart() -- Line: 341
    -- upvalues: u74 (ref)
    if u74 and u74.Parent then
        return u74;
    end;

    local v77 = {
        Name = "OvenAnchors",
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        CastShadow = false,
        Transparency = 1,
        Size = Vector3.new(0.1, 0.1, 0.1),
        CFrame = CFrame.new()
    };
    local l_workspace = workspace;
    local Part = Instance.new("Part");

    for i, v in pairs(v77) do
        Part[i] = v;
    end;

    if l_workspace then
        Part.Parent = l_workspace;
    end;

    u74 = Part;

    return Part;
end;

local function folder() -- Line: 351
    -- upvalues: u75 (ref), LocalPlayer (copy)
    if u75 and u75.Parent then
        return u75;
    end;

    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local Folder = Instance.new("Folder");

    for i, v in pairs({
        Name = "OvenCards"
    }) do
        Folder[i] = v;
    end;

    if PlayerGui then
        Folder.Parent = PlayerGui;
    end;

    u75 = Folder;

    return Folder;
end;

local function releaseFlames(p78: table) -- Line: 359
    -- upvalues: WorldSprites (copy)
    for _, v in ipairs(p78.flames) do
        WorldSprites.Release(v);
    end;

    table.clear(p78.flames);
end;

local function dropGui(p79: table) -- Line: 364
    -- upvalues: WorldSprites (copy)
    if p79.gui then
        p79.gui:Destroy();
    end;

    p79.gui = nil;
    p79.panel = nil;
    p79.fill = nil;
    p79.fit = nil;
    p79.shape = "";
    table.clear(p79.parts);

    for _, v in ipairs(p79.flames) do
        WorldSprites.Release(v);
    end;

    table.clear(p79.flames);
end;

local function shapeOf(p80: table, p81: boolean) -- Line: 371
    if p81 then
        return "far";
    end;

    local v82 = {};

    for i, v in ipairs(p80.rows) do
        if i > 8 then
            table.insert(v82, "more");
            break;
        end;

        table.insert(v82, v.kind .. ":" .. v.id .. (v.addable and "+" or ""));
    end;

    return table.concat(v82, ",");
end;

local function build(u83: table, p84: table, p85: boolean) -- Line: 385
    -- upvalues: TILE_SIZE_X (copy), u75 (ref), LocalPlayer (copy), GameConsole (copy), Color3_fromRGB_ret (copy), flameImage (copy), text (copy), Color3_fromRGB_ret5 (copy), FONT (copy), Color3_fromRGB_ret2 (copy), u5 (copy), icon (copy), fadeIcon (copy), Color3_fromRGB_ret7 (copy), ReplicatedStorage (copy), GameAudio (copy), Color3_fromRGB_ret6 (copy), Color3_new_ret (copy), fitCard (copy), shapeOf (copy)
    if not u83.gui then
        local v86 = {
            Name = "OvenCard",
            AlwaysOnTop = false,
            LightInfluence = 0,
            ResetOnSpawn = false,
            MaxDistance = 400,
            Size = UDim2.fromOffset(256, 40),
            SizeOffset = Vector2.new(0, 0.5),
            StudsOffsetWorldSpace = Vector3.new(0, TILE_SIZE_X * 0.55, 0.3),
            Adornee = u83.attachment
        };
        local v87;

        if u75 and u75.Parent then
            v87 = u75;
        else
            local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
            v87 = Instance.new("Folder");

            for i, v in pairs({
                Name = "OvenCards"
            }) do
                v87[i] = v;
            end;

            if PlayerGui then
                v87.Parent = PlayerGui;
            end;

            u75 = v87;
        end;

        local BillboardGui = Instance.new("BillboardGui");

        for i, v in pairs(v86) do
            BillboardGui[i] = v;
        end;

        if v87 then
            BillboardGui.Parent = v87;
        end;

        local v88 = {
            Name = "Panel",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 1)
        };
        local Frame = Instance.new("Frame");

        for i, v in pairs(v88) do
            Frame[i] = v;
        end;

        if BillboardGui then
            Frame.Parent = BillboardGui;
        end;

        local v89 = GameConsole.Box("ImageLabel", Frame, "Rim", Color3_fromRGB_ret, 0.03);
        v89.Size = UDim2.fromScale(1, 1);
        u83.fill = v89.ChatFill;
        local v90 = {
            Name = "Rows",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(12, 10),
            Size = UDim2.new(1, -27, 1, -23)
        };
        local Frame2 = Instance.new("Frame");

        for i, v in pairs(v90) do
            Frame2[i] = v;
        end;

        if Frame then
            Frame2.Parent = Frame;
        end;

        local v91 = {
            Padding = UDim.new(0, 2),
            SortOrder = Enum.SortOrder.LayoutOrder
        };
        local UIListLayout = Instance.new("UIListLayout");

        for i, v in pairs(v91) do
            UIListLayout[i] = v;
        end;

        if Frame2 then
            UIListLayout.Parent = Frame2;
        end;

        local UIScale = Instance.new("UIScale");

        for i, v in pairs({
            Name = "Fit"
        }) do
            UIScale[i] = v;
        end;

        if Frame then
            UIScale.Parent = Frame;
        end;

        u83.fit = UIScale;
        u83.gui = BillboardGui;
        u83.panel = Frame;
    end;

    local Rows = u83.panel:FindFirstChild("Rows");

    for _, child in ipairs(Rows:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    table.clear(u83.parts);
    local u92 = 0;

    local function row(p93: number) -- Line: 411
        -- upvalues: u92 (ref), Rows (copy)
        u92 = u92 + 1;
        local v94 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, p93),
            LayoutOrder = u92
        };
        local v95 = Rows;
        local Frame = Instance.new("Frame");

        for i, v in pairs(v94) do
            Frame[i] = v;
        end;

        if v95 then
            Frame.Parent = v95;
        end;

        return Frame;
    end;

    local v96 = row(18);
    local v97 = {};

    for i = 1, 3 do
        local v98 = flameImage(v96, 16);
        v98.Position = UDim2.fromOffset((i - 1) * 11 - 2, 0);
        v97[i] = v98;
        local _ = i;
    end;

    u83.parts.flames = v97;
    u83.parts.heat = text(v96, {
        TextSize = 14,
        Position = UDim2.fromOffset(36, 0),
        Size = UDim2.new(1, -80, 1, 0)
    });
    u83.parts.timer = text(v96, {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, 44, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Right,
        TextColor3 = Color3_fromRGB_ret5
    });
    local v99 = row(18);
    local parts = u83.parts;
    local v100 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(18, 18)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v100) do
        Frame[i] = v;
    end;

    if v99 then
        Frame.Parent = v99;
    end;

    parts.titleIcon = Frame;
    u83.parts.title = text(v99, {
        TextSize = 14,
        Position = UDim2.fromOffset(22, 0),
        Size = UDim2.new(1, -22, 1, 0),
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    u83.parts.titleId = -1;
    local v101 = 61;

    if not p85 then
        u83.parts.rows = {};

        for i, v in ipairs(p84.rows) do
            if i > 8 then
                local v102 = row(14);
                u83.parts.more = text(v102, {
                    TextSize = 11,
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = Color3_fromRGB_ret5
                });
                v101 = v101 + 16;
                break;
            end;

            local v103 = {
                kind = v.kind
            };

            if v.kind == "ready" then
                v103.banner = text(row(20), {
                    TextSize = 15,
                    Size = UDim2.fromScale(1, 1),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    FontFace = FONT,
                    TextColor3 = Color3_fromRGB_ret2,
                    Text = v.label
                });
                v101 = v101 + 22;
            elseif v.kind == "spices" then
                local v104 = row(18);
                v103.chips = {};

                for i2, v2 in ipairs(u5) do
                    local v105 = {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0.3333333333333333, 0, 1, 0),
                        Position = UDim2.fromScale((i2 - 1) / 3, 0)
                    };
                    local Frame2 = Instance.new("Frame");
                    local v106 = v2;

                    for i3, v3 in pairs(v105) do
                        Frame2[i3] = v3;
                    end;

                    if v104 then
                        Frame2.Parent = v104;
                    end;

                    icon(Frame2, v106, 16);
                    v103.chips[v106] = text(Frame2, {
                        TextSize = 12,
                        Position = UDim2.fromOffset(19, 0),
                        Size = UDim2.new(1, -19, 1, 0)
                    });
                end;

                v101 = v101 + 20;
            else
                local v107 = v.addable and 62 or (v.kind == "item" and 20 or 18);
                local v108 = row(v107);
                local v109 = icon(v108, v.id, v.kind == "item" and 18 or 16);
                v109.Position = UDim2.fromOffset(0, (math.floor((v107 - v109.Size.Y.Offset) / 2)));

                if v.kind == "ghost" then
                    fadeIcon(v109, 0.55);
                end;

                local v110 = v.kind == "item" and v.ideal and 52 or (v.addable and 72 or 0);
                v103.label = text(v108, {
                    RichText = true,
                    TextSize = 13,
                    Position = UDim2.fromOffset(22, 0),
                    Size = UDim2.new(1, -22 - v110, 1, 0),
                    TextWrapped = v.addable == true,
                    TextTruncate = Enum.TextTruncate.AtEnd
                });

                if v.addable then
                    local v111, v112 = GameConsole.PixelButton(v108, "Add", Color3_fromRGB_ret7);
                    v112.Text = "Add";
                    v112.TextSize = 16;
                    v111.AutoButtonColor = true;
                    v111.AnchorPoint = Vector2.new(1, 0.5);
                    v111.Position = UDim2.fromScale(1, 0.5);
                    v111.Size = UDim2.fromOffset(68, v107);
                    v111.Visible = false;
                    local id = v.id;
                    v111.Activated:Connect(function() -- Line: 478
                        -- upvalues: ReplicatedStorage (ref), u83 (copy), GameAudio (ref), id (copy), LocalPlayer (ref)
                        local v113 = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Cooking");

                        if v113 and (v113:IsA("RemoteEvent") and u83.tile.alive) then
                            GameAudio.Play("InventorySelect");
                            local x = u83.tile.x;
                            local y = u83.tile.y;
                            local Character = LocalPlayer.Character;

                            if Character then
                                Character = Character:GetAttribute("WorldEpoch");
                            end;

                            v113:FireServer("Add", x, y, id, nil, Character);
                        end;
                    end);
                    v103.add = v111;
                elseif v110 > 0 then
                    local v114 = {
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3_fromRGB_ret6,
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.fromScale(1, 0.5),
                        Size = UDim2.fromOffset(48, 7)
                    };
                    local Frame2 = Instance.new("Frame");

                    for i2, v2 in pairs(v114) do
                        Frame2[i2] = v2;
                    end;

                    if v108 then
                        Frame2.Parent = v108;
                    end;

                    local v115 = {
                        BackgroundTransparency = 0.35,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3_fromRGB_ret2,
                        Size = UDim2.fromScale(0, 1)
                    };
                    local Frame3 = Instance.new("Frame");

                    for i2, v2 in pairs(v115) do
                        Frame3[i2] = v2;
                    end;

                    if Frame2 then
                        Frame3.Parent = Frame2;
                    end;

                    v103.band = Frame3;
                    local v116 = {
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3_new_ret,
                        Size = UDim2.fromScale(0, 1)
                    };
                    local Frame4 = Instance.new("Frame");

                    for i2, v2 in pairs(v116) do
                        Frame4[i2] = v2;
                    end;

                    if Frame2 then
                        Frame4.Parent = Frame2;
                    end;

                    v103.fill = Frame4;
                    local v117 = {
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3_new_ret,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromOffset(2, 11),
                        Position = UDim2.fromScale(0, 0.5)
                    };
                    local Frame5 = Instance.new("Frame");

                    for i2, v2 in pairs(v117) do
                        Frame5[i2] = v2;
                    end;

                    if Frame2 then
                        Frame5.Parent = Frame2;
                    end;

                    v103.tick = Frame5;
                end;

                v101 = v101 + (v107 + 2);
            end;

            table.insert(u83.parts.rows, v103);
        end;
    end;

    u83.height = v101;
    fitCard(u83);
    u83.shape = shapeOf(p84, p85);
end;

local function update(p118: table, p119: table, p120: boolean, p121: number) -- Line: 505
    -- upvalues: shapeOf (copy), build (copy), Cooking (copy), GuiService (copy), Color3_new_ret (copy), ItemAtlas (copy), ItemIcon (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u5 (copy), Color3_fromRGB_ret5 (copy), LocalPlayer (copy), DinerConfig (copy), InventoryConfig (copy), InventoryChrome (copy)
    if p118.shape ~= shapeOf(p119, p120) or not p118.gui then
        build(p118, p119, p120);
    end;

    local v122 = Cooking.HEATS[p119.heat];

    for i, v in ipairs(p118.parts.flames) do
        local v123 = i <= p119.heat;
        local v124;

        if v123 then
            v124 = v122.color;
        else
            v124 = Color3.fromRGB(113, 157, 173);
        end;

        v.ImageColor3 = v124;
        v.ImageTransparency = v123 and 0 or 0.55;
        v.Rotation = (not v123 or GuiService.ReducedMotionEnabled) and 0 or math.sin(p121 * 9 + i * 1.7) * 8;
    end;

    p118.parts.heat.Text = "Cooking on " .. v122.name;
    p118.parts.heat.TextColor3 = v122.color:Lerp(Color3_new_ret, 0.35);
    local timer = p118.parts.timer;
    local math_floor_ret = math.floor(p119.elapsed);
    local math_max_ret = math.max(0, math_floor_ret);
    timer.Text = string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
    local v125 = p119.titleIcon or 0;

    if p118.parts.titleId ~= v125 then
        p118.parts.titleId = v125;
        local titleIcon = p118.parts.titleIcon;
        titleIcon:ClearAllChildren();
        local v126 = p119.titleIcon and ItemAtlas[p119.titleIcon];

        if v126 then
            ItemIcon.Draw(titleIcon, v126, UDim2.fromScale(1, 1));
        end;
    end;

    p118.parts.title.Text = p119.title;
    p118.parts.title.TextColor3 = p119.titleColor;
    local v127 = GuiService.ReducedMotionEnabled and 1 or math.sin(p121 * 8) * 0.5 + 0.5;

    if p118.fill then
        local v128;

        if p119.ready then
            v128 = Color3_fromRGB_ret3;
        else
            v128 = Color3_fromRGB_ret;
        end;

        p118.fill.BackgroundColor3 = v128;
    end;

    if p120 then
        if p118.gui then
            p118.gui.Active = false;
        end;

        return;
    end;

    local v129 = false;

    for i, v in ipairs(p118.parts.rows or {}) do
        local v130 = p119.rows[i];

        if not v130 then
            break;
        end;

        if v.kind == "ready" then
            v.banner.TextColor3 = Color3_fromRGB_ret2:Lerp(Color3_new_ret, v127 * 0.35);
        elseif v.kind == "spices" then
            local spices = p119.spices;
            local recipe = p119.recipe;
            local v131 = v;

            for _, v2 in ipairs(u5) do
                local v132 = spices[v2];
                local v133;

                if recipe then
                    if v2 == Cooking.SUGAR then
                        v133 = recipe.sugar;
                    elseif v2 == Cooking.SALT then
                        v133 = recipe.salt;
                    else
                        v133 = recipe.pepper;
                    end;
                else
                    v133 = nil;
                end;

                local v134 = v131.chips[v2];
                local v135;

                if v133 then
                    v135 = string.format("%d/%d", v132, v133);
                else
                    v135 = tostring(v132);
                end;

                v134.Text = v135;
                local v136;

                if v133 == nil then
                    v136 = Color3_new_ret;
                elseif v132 == v133 then
                    v136 = Color3_fromRGB_ret2;
                elseif v133 < v132 then
                    v136 = Color3.fromRGB(255, 140, 90);
                else
                    v136 = Color3_fromRGB_ret5;
                end;

                v134.TextColor3 = v136;
            end;
        else
            v.label.Text = v130.label;

            if v130.color then
                v.label.TextColor3 = v130.color;
            end;

            if v130.kind == "ghost" and v130.pulse then
                v.label.TextTransparency = (1 - v127) * 0.3;
            end;

            if v.add then
                local v137;

                if v130.addable == true then
                    local id = v130.id;
                    local Attribute = LocalPlayer:GetAttribute(DinerConfig.PANTRY_ATTRIBUTE);
                    local v138;

                    if typeof(Attribute) == "string" then
                        v138 = DinerConfig.DecodePantry(Attribute);
                    else
                        v138 = nil;
                    end;

                    local v139;

                    if v138 then
                        v139 = v138[id] or 0;
                    else
                        v139 = InventoryConfig.Movable(LocalPlayer, id);
                    end;

                    v137 = v139 > 0;
                else
                    v137 = false;
                end;

                v.add.Visible = v137;
                v129 = v137 and true or v129;
                local add = v.add;
                local v140;

                if v130.pulse then
                    v140 = InventoryChrome.ButtonColors.Primary:Lerp(InventoryChrome.ButtonColors.Hover, v127);
                else
                    v140 = InventoryChrome.ButtonColors.Primary;
                end;

                add.ImageColor3 = v140;
            end;

            if v.fill and (v130.cooked and (v130.ideal and v130.doneness)) then
                local v141 = v130.ideal + 24;
                local math_clamp_ret = math.clamp(v130.cooked / v141, 0, 1);
                v.fill.Size = UDim2.fromScale(math_clamp_ret, 1);
                v.fill.BackgroundColor3 = v130.doneness.color;
                local math_clamp_ret2 = math.clamp((v130.ideal - Cooking.PERFECT) / v141, 0, 1);
                local math_clamp_ret3 = math.clamp((v130.ideal + Cooking.PERFECT) / v141, 0, 1);
                v.band.Position = UDim2.fromScale(math_clamp_ret2, 0);
                v.band.Size = UDim2.fromScale(math_clamp_ret3 - math_clamp_ret2, 1);
                v.tick.Position = UDim2.fromScale(math_clamp_ret, 0.5);
            end;
        end;
    end;

    if p118.parts.more then
        p118.parts.more.Text = string.format("+%d more...", #p119.rows - 8);
    end;

    if p118.gui then
        p118.gui.Active = v129;
    end;
end;

local u142 = {};
local Random_new_ret = Random.new();

local function spawn(p143: table) -- Line: 595
    -- upvalues: u142 (copy)
    if #u142 >= 90 then
        return;
    end;

    table.insert(u142, p143);
end;

local function steam(p144: table, p145: number, p146: boolean) -- Line: 600
    -- upvalues: u3 (copy), u4 (copy), Random_new_ret (copy), Color3_fromRGB_ret8 (copy), TILE_SIZE_X (copy), TileMath (copy), u142 (copy)
    local Position = p144.tile.Position;
    local v147 = {
        image = u3,
        cell = u4[Random_new_ret:NextInteger(1, #u4)]
    };
    local v148;

    if p146 then
        v148 = Color3_fromRGB_ret8;
    else
        v148 = Color3.fromRGB(250, 250, 255);
    end;

    v147.color = v148;
    v147.x = Position.X + Random_new_ret:NextNumber(-0.35, 0.35) * TILE_SIZE_X;
    v147.y = Position.Y + TILE_SIZE_X * 0.35;
    v147.z = TileMath.PlaneZ() + 1.1;
    v147.dx = Random_new_ret:NextNumber(-0.25, 0.25) * TILE_SIZE_X;
    v147.dy = TILE_SIZE_X * (p146 and 1.4 or 1.1);
    v147.from = TILE_SIZE_X * 0.3;
    v147.to = TILE_SIZE_X * (p146 and 1 or 0.75);
    v147.born = p145;
    v147.life = p146 and 1.6 or 1.2;
    v147.alpha = p146 and 0.25 or 0.45;
    v147.spin = Random_new_ret:NextNumber(-60, 60);

    if #u142 >= 90 then
        return;
    end;

    table.insert(u142, v147);
end;

local function sparkle(p149: number, p150: number, p151: number, p152: number?) -- Line: 612
    -- upvalues: u3 (copy), Vector2_new_ret3 (copy), Color3_new_ret (copy), TileMath (copy), TILE_SIZE_X (copy), u142 (copy)
    local v153 = {
        dx = 0,
        life = 0.6,
        alpha = 0,
        spin = 180,
        image = u3,
        cell = Vector2_new_ret3,
        color = Color3_new_ret,
        x = p149,
        y = p150,
        z = TileMath.PlaneZ() + 1.15,
        dy = TILE_SIZE_X * 0.2,
        from = TILE_SIZE_X * 0.1,
        to = TILE_SIZE_X * 0.35 * (p152 or 1),
        born = p151
    };

    if #u142 >= 90 then
        return;
    end;

    table.insert(u142, v153);
end;

local function itemLook(p154: number) -- Line: 621
    -- upvalues: ItemAtlas (copy), AssetImages (copy), ItemTint (copy)
    local v155 = ItemAtlas[p154];

    if v155 and not v155.seed then
        return AssetImages.Get(v155.iconSheet or v155.sheet), Vector2.new(v155.x, v155.y) + (v155.iconOffset or Vector2.zero), ItemTint.Resolve(v155, "icon");
    end;

    return nil, nil, nil;
end;

local function fly(p156: number, p157: vector, p158: vector, p159: number, p160: number, p161: number, p162: function?) -- Line: 630
    -- upvalues: itemLook (copy), ItemTint (copy), Color3_new_ret (copy), TileMath (copy), u142 (copy)
    local v163, v164, v165 = itemLook(p156);

    if not (v163 and v164) then
        if p162 then
            p162();
        end;

        return;
    end;

    local os_clock_ret = os.clock();
    local v166;

    if v165 and v165.rainbow then
        v166 = ItemTint.RainbowColor(os_clock_ret, v165.rainbowRate);
    elseif v165 and v165.base then
        v166 = v165.base;
    else
        v166 = Color3_new_ret;
    end;

    local v167 = {
        dx = 0,
        dy = 0,
        alpha = 0,
        spin = 0,
        image = v163,
        cell = v164,
        color = v166,
        x = p157.X,
        y = p157.Y,
        z = TileMath.PlaneZ() + 1.2,
        from = p161,
        to = p161,
        born = os_clock_ret,
        life = p159,
        tx = p158.X,
        ty = p158.Y,
        hop = p160,
        onLand = p162,
        rainbowRate = v165 and v165.rainbow and (v165.rainbowRate or 1) or nil
    };
    local v168;

    if v165 and v165.hasOverlay then
        v168 = v164 + Vector2.new(32, 0);
    else
        v168 = nil;
    end;

    v167.overlayCell = v168;
    local v169;

    if v165 and v165.hasOverlay then
        v169 = v165.overlay or Color3_new_ret;
    else
        v169 = nil;
    end;

    v167.overlayColor = v169;

    if #u142 >= 90 then
        return;
    end;

    table.insert(u142, v167);
end;

local u170 = WorldSprites.Clock();

local function stepEffects() -- Line: 651
    -- upvalues: WorldSprites (copy), u170 (copy), u76 (copy), TileMath (copy), u72 (copy), Cooking (copy), u3 (copy), Vector2_new_ret2 (copy), Vector2_new_ret (copy), TILE_SIZE_X (copy), Color3_new_ret (copy), Random_new_ret (copy), steam (copy), sparkle (copy), u142 (copy), ItemTint (copy)
    local os_clock_ret = os.clock();

    if not WorldSprites.Due(u170, os_clock_ret, WorldSprites.Interval()) then
        return;
    end;

    WorldSprites.Fit(u76);
    local v171 = TileMath.PlaneZ() + 1.05;

    for _, v in pairs(u72) do
        local look = v.look;

        if v.state and look then
            local v172 = Cooking.HEATS[look.heat];
            local v173 = v;

            while #v173.flames < look.heat do
                local v174 = WorldSprites.Acquire(u76, v171, 0.5);

                if not v174 then
                    break;
                end;

                WorldSprites.Look(v174, u3, Vector2_new_ret2, Vector2_new_ret);
                table.insert(v173.flames, v174);
            end;

            while #v173.flames > look.heat do
                WorldSprites.Release((table.remove(v173.flames)));
            end;

            local Position = v173.tile.Position;
            local v175 = #v173.flames;

            for i, v2 in ipairs(v173.flames) do
                local v176 = math.sin(os_clock_ret * 14 + i * 2.1) * 0.14 + 1 + math.sin(os_clock_ret * 31 + i) * 0.06;
                local v177 = TILE_SIZE_X * (0.26 + 0.05 * look.heat) * v176;
                WorldSprites.Place(v2, Position.X + (i - (v175 + 1) / 2) * TILE_SIZE_X * 0.28, Position.Y - TILE_SIZE_X * 0.5 + v177 * 0.55, v177, v177 * 1.2);
                WorldSprites.Tint(v2, v172.color:Lerp(Color3_new_ret, math.sin(os_clock_ret * 7 + i) * 0.15 + 0.15));
                WorldSprites.Style(v2, math.sin(os_clock_ret * 9 + i) * 6, 0.05);
            end;

            local v178 = look.smoking and 0.22 or 1 / look.heat;

            if v173.steamAt <= os_clock_ret then
                v173.steamAt = os_clock_ret + v178 * Random_new_ret:NextNumber(0.7, 1.3);
                steam(v173, os_clock_ret, look.smoking);
            end;

            if look.ready and v173.sparkAt <= os_clock_ret then
                v173.sparkAt = os_clock_ret + 0.18;
                sparkle(Position.X + Random_new_ret:NextNumber(-0.6, 0.6) * TILE_SIZE_X, Position.Y + Random_new_ret:NextNumber(-0.5, 0.6) * TILE_SIZE_X, os_clock_ret);
            end;
        elseif #v.flames > 0 then
            for _, v2 in ipairs(v.flames) do
                WorldSprites.Release(v2);
            end;

            table.clear(v.flames);
        end;
    end;

    local v179 = 1;

    while true do
        while true do
            if not u142[v179] then
                return;
            end;

            local v180 = u142[v179];
            local v181 = os_clock_ret - v180.born;

            if v181 < 0 then
                break;
            end;

            if v180.life <= v181 then
                if v180.sprite then
                    WorldSprites.Release(v180.sprite);
                end;

                if v180.overlaySprite then
                    WorldSprites.Release(v180.overlaySprite);
                end;

                table.remove(u142, v179);

                if v180.onLand then
                    task.spawn(v180.onLand);
                end;
            else
                local v182;
                local v182, v179;
                local v183 = 0;

                while true do
                    if v183 == 0 then
                        v183 = -1;
                        v182 = v180.sprite;

                        if v182 then
                            v183 = 1;
                            continue;
                        end;

                        v182 = WorldSprites.Acquire(u76, v180.z, 0.6);

                        if v182 then
                            v180.sprite = v182;
                            WorldSprites.Look(v182, v180.image, v180.cell, Vector2_new_ret);
                            WorldSprites.Tint(v182, v180.color);
                            v183 = 1;
                            continue;
                        end;

                        table.remove(u142, v179);

                        if v180.onLand then
                            task.spawn(v180.onLand);
                        end;

                        v183 = 2;
                        continue;
                    elseif v183 == 1 then
                        v183 = -1;

                        if v180.rainbowRate then
                            WorldSprites.Tint(v182, ItemTint.RainbowColor(os_clock_ret, v180.rainbowRate));
                        end;

                        local overlaySprite = v180.overlaySprite;

                        if v180.overlayCell and not overlaySprite then
                            overlaySprite = WorldSprites.Acquire(u76, v180.z + 0.01, 0.6);

                            if overlaySprite then
                                v180.overlaySprite = overlaySprite;
                                WorldSprites.Look(overlaySprite, v180.image, v180.overlayCell, Vector2_new_ret);
                                WorldSprites.Tint(overlaySprite, v180.overlayColor or Color3_new_ret);
                            end;
                        end;

                        local v184 = v181 / v180.life;

                        if v180.tx and v180.ty then
                            local v185 = v180.x + (v180.tx - v180.x) * v184;
                            local v186 = v180.y + (v180.ty - v180.y) * v184 + (v180.hop or 0) * 4 * v184 * (1 - v184);
                            WorldSprites.Place(v182, v185, v186, v180.from, v180.from);
                            WorldSprites.Style(v182, 0, 0);

                            if overlaySprite then
                                WorldSprites.Place(overlaySprite, v185, v186, v180.from, v180.from);
                                WorldSprites.Style(overlaySprite, 0, 0);
                            end;
                        else
                            local v187 = 1 - (1 - v184) * (1 - v184);
                            local v188 = v180.from + (v180.to - v180.from) * v187;
                            local v189 = v180.x + v180.dx * v187;
                            local v190 = v180.y + v180.dy * v187;
                            local v191 = v180.spin * v184;
                            local v192 = v180.alpha + (1 - v180.alpha) * v184 * v184;
                            WorldSprites.Place(v182, v189, v190, v188, v188);
                            WorldSprites.Style(v182, v191, v192);

                            if overlaySprite then
                                WorldSprites.Place(overlaySprite, v189, v190, v188, v188);
                                WorldSprites.Style(overlaySprite, v191, v192);
                            end;
                        end;

                        v179 = v179 + 1;
                        v183 = 2;
                        continue;
                    elseif v183 == 2 then
                        v183 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            end;
        end;

        v179 = v179 + 1;
    end;
end;

local u193 = {
    [0] = "Ruined...",
    [1] = "Tasty!",
    [2] = "Delicious!",
    [3] = "PERFECT!"
};

local function popup(p194: vector, p195: number, p196: number, p197: boolean, p198: boolean, p199: boolean) -- Line: 764
    -- upvalues: TILE_SIZE_X (copy), u75 (ref), LocalPlayer (copy), anchorPart (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), u193 (copy), text (copy), FONT (copy), InventoryChrome (copy), u3 (copy), Vector2_new_ret3 (copy), Vector2_new_ret (copy), Color3_new_ret (copy), TweenService (copy)
    local v200 = {
        Name = "OvenServed",
        AlwaysOnTop = false,
        LightInfluence = 0,
        ResetOnSpawn = false,
        Size = UDim2.fromOffset(170, 70),
        StudsOffsetWorldSpace = Vector3.new(0, TILE_SIZE_X * 0.9, 0.3)
    };
    local v201;

    if u75 and u75.Parent then
        v201 = u75;
    else
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
        v201 = Instance.new("Folder");

        for i, v in pairs({
            Name = "OvenCards"
        }) do
            v201[i] = v;
        end;

        if PlayerGui then
            v201.Parent = PlayerGui;
        end;

        u75 = v201;
    end;

    local BillboardGui = Instance.new("BillboardGui");

    for i, v in pairs(v200) do
        BillboardGui[i] = v;
    end;

    if v201 then
        BillboardGui.Parent = v201;
    end;

    local v202 = anchorPart();
    local Attachment = Instance.new("Attachment");

    for i, v in pairs({
        Position = p194
    }) do
        Attachment[i] = v;
    end;

    if v202 then
        Attachment.Parent = v202;
    end;

    BillboardGui.Adornee = Attachment;
    local v203 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v203) do
        Frame[i] = v;
    end;

    if BillboardGui then
        Frame.Parent = BillboardGui;
    end;

    local v204;

    if p197 then
        v204 = Color3.fromRGB(255, 120, 100);
    elseif p196 == 3 then
        v204 = Color3_fromRGB_ret4;
    else
        v204 = Color3_fromRGB_ret2;
    end;

    local v205 = p199 and not p197 and "Bland..." or (not p198 and "Inedible!" or u193[p196]);
    local v206 = text(Frame, {
        TextSize = 22,
        Size = UDim2.new(1, 0, 0, 26),
        TextXAlignment = Enum.TextXAlignment.Center,
        Text = v205,
        TextColor3 = v204,
        FontFace = FONT
    });
    InventoryChrome.Shadow(v206);
    local UIScale = Instance.new("UIScale");

    for i, v in pairs({
        Scale = 0.3
    }) do
        UIScale[i] = v;
    end;

    if v206 then
        UIScale.Parent = v206;
    end;

    InventoryChrome.Shadow((text(Frame, {
        TextSize = 16,
        Position = UDim2.fromOffset(0, 26),
        Size = UDim2.new(1, 0, 0, 20),
        TextXAlignment = Enum.TextXAlignment.Center,
        Text = not p198 and "" or p195 .. "%"
    })));

    for i = 1, 3 do
        local v207 = {
            BackgroundTransparency = 1,
            Image = u3,
            ImageRectOffset = Vector2_new_ret3 + Vector2.new(0.1, 0.1),
            ImageRectSize = Vector2_new_ret - Vector2.new(0.2, 0.2),
            ResampleMode = Enum.ResamplerMode.Pixelated,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, (i - 2) * 22, 0, 46),
            Size = UDim2.fromOffset(20, 20)
        };
        local v208;

        if i <= p196 then
            v208 = Color3_new_ret;
        else
            v208 = Color3.fromRGB(60, 50, 50);
        end;

        v207.ImageColor3 = v208;
        v207.ImageTransparency = i <= p196 and 0 or 0.4;
        local ImageLabel = Instance.new("ImageLabel");

        for i2, v in pairs(v207) do
            ImageLabel[i2] = v;
        end;

        if Frame then
            ImageLabel.Parent = Frame;
        end;

        local UIScale2 = Instance.new("UIScale");

        for i2, v in pairs({
            Scale = 0
        }) do
            UIScale2[i2] = v;
        end;

        if ImageLabel then
            UIScale2.Parent = ImageLabel;
        end;

        task.delay(i * 0.12 + 0.15, function() -- Line: 789
            -- upvalues: TweenService (ref), UIScale2 (copy)
            TweenService:Create(UIScale2, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end);
    end;

    TweenService:Create(UIScale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    TweenService:Create(BillboardGui, TweenInfo.new(2.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffsetWorldSpace = Vector3.new(0, TILE_SIZE_X * 1.6, 0.3)
    }):Play();
    task.delay(1.9, function() -- Line: 796
        -- upvalues: Frame (copy), TweenService (ref)
        for _, child in ipairs(Frame:GetChildren()) do
            if child:IsA("TextLabel") then
                TweenService:Create(child, TweenInfo.new(0.7), {
                    TextTransparency = 1,
                    TextStrokeTransparency = 1
                }):Play();
            elseif child:IsA("ImageLabel") then
                TweenService:Create(child, TweenInfo.new(0.7), {
                    ImageTransparency = 1
                }):Play();
            end;
        end;
    end);
    task.delay(2.7, function() -- Line: 805
        -- upvalues: BillboardGui (copy), Attachment (copy)
        BillboardGui:Destroy();
        Attachment:Destroy();
    end);
end;

local function served(p209: number, p210: number, p211: number, p212: number, p213: number, p214: number, p215: boolean, p216: boolean, p217: boolean, p218: number) -- Line: 811
    -- upvalues: TileIndex (copy), FOREGROUND (copy), TileMath (copy), TilePuffs (copy), LocalPlayer (copy), Players (copy), TILE_SIZE_X (copy), fly (copy), popup (copy), Random_new_ret (copy), u3 (copy), Vector2_new_ret3 (copy), Vector2_new_ret4 (copy), u142 (copy), u2 (copy), GameAudio (copy)
    local v219 = TileIndex.At(FOREGROUND, p209, p210);
    local v220;

    if v219 then
        v220 = v219.Position;
    else
        v220 = TileMath.GridToWorld(p209, p210);
    end;

    TilePuffs.Break(v220, p218 == LocalPlayer.UserId);
    local PlayerByUserId = Players:GetPlayerByUserId(p218);
    local v221 = PlayerByUserId and PlayerByUserId.Character and PlayerByUserId.Character.PrimaryPart;
    local v222;

    if v221 then
        v222 = v221.Position;
    else
        v222 = v220 + Vector3.new(0, TILE_SIZE_X, 0);
    end;

    for i = 1, math.max(1, p212) do
        fly(p211, v220, v222, 0.7, TILE_SIZE_X * 2.2, TILE_SIZE_X * 0.8, nil);
        local _ = i;
    end;

    popup(v220, p213, p214, p215, p217, p216);
    local os_clock_ret = os.clock();

    if p214 >= 2 then
        for i = 1, p214 * 4 + 6 do
            local v223 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v224 = Random_new_ret:NextNumber(0.6, 1.6) * TILE_SIZE_X;
            local v225 = {
                life = 0.9,
                alpha = 0,
                spin = 360,
                image = u3
            };
            local v226;

            if Random_new_ret:NextNumber() < 0.5 then
                v226 = Vector2_new_ret3;
            else
                v226 = Vector2_new_ret4;
            end;

            v225.cell = v226;
            v225.color = Color3.fromHSV(Random_new_ret:NextNumber(), 0.45, 1);
            v225.x = v220.X;
            v225.y = v220.Y;
            v225.z = TileMath.PlaneZ() + 1.2;
            v225.dx = math.cos(v223) * v224;
            v225.dy = math.sin(v223) * v224 + TILE_SIZE_X * 0.4;
            v225.from = TILE_SIZE_X * 0.35;
            v225.to = TILE_SIZE_X * 0.15;
            v225.born = os_clock_ret + Random_new_ret:NextNumber(0, 0.15);
            local v227;

            if #u142 >= 90 then
                v227 = i;
            else
                table.insert(u142, v225);
                v227 = i;
            end;
        end;
    end;

    if p218 == LocalPlayer.UserId or v221 and (v221.Position - v220).Magnitude < u2 then
        GameAudio.Play(p215 and "Trash" or (p214 == 3 and "Achievement" or "SpliceSuccess"), v220);
    end;
end;

local u228 = nil;
local u229 = {};
local u230 = false;

local function showToasts() -- Line: 848
    -- upvalues: u230 (ref), u229 (copy), u228 (ref), LocalPlayer (copy), GameConsole (copy), Color3_fromRGB_ret (copy), icon (copy), text (copy), Color3_new_ret (copy), TweenService (copy)
    if u230 then
        return;
    end;

    u230 = true;
    task.spawn(function() -- Line: 851
        -- upvalues: u229 (ref), u228 (ref), LocalPlayer (ref), GameConsole (ref), Color3_fromRGB_ret (ref), icon (ref), text (ref), Color3_new_ret (ref), TweenService (ref), u230 (ref)
        while #u229 > 0 do
            local table_remove_ret = table.remove(u229, 1);
            local v231 = u228;

            if not (v231 and v231.Parent) then
                local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
                v231 = Instance.new("ScreenGui");

                for i, v in pairs({
                    Name = "OvenToasts",
                    ResetOnSpawn = false,
                    DisplayOrder = 28,
                    IgnoreGuiInset = false
                }) do
                    v231[i] = v;
                end;

                if PlayerGui then
                    v231.Parent = PlayerGui;
                end;

                u228 = v231;
            end;

            local v232 = GameConsole.Box("ImageLabel", v231, "Notice", Color3_fromRGB_ret, 0.03);
            v232.AnchorPoint = Vector2.new(0.5, 0);
            v232.Position = UDim2.new(0.5, 0, 0, -80);
            v232.Size = UDim2.new(1, -20, 0, 74);
            local v233 = {
                MaxSize = Vector2.new(480, 74)
            };
            local UISizeConstraint = Instance.new("UISizeConstraint");

            for i, v in pairs(v233) do
                UISizeConstraint[i] = v;
            end;

            if v232 then
                UISizeConstraint.Parent = v232;
            end;

            icon(v232, table_remove_ret.id, 32, {
                Position = UDim2.fromOffset(15, 20)
            });
            text(v232, {
                TextWrapped = true,
                TextSize = 15,
                Position = UDim2.fromOffset(56, 8),
                Size = UDim2.new(1, -72, 1, -18),
                Text = table_remove_ret.text,
                TextColor3 = table_remove_ret.color:Lerp(Color3_new_ret, 0.35)
            });
            TweenService:Create(v232, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, 0, 0, 64)
            }):Play();
            task.wait(2.6);
            TweenService:Create(v232, TweenInfo.new(0.25), {
                Position = UDim2.new(0.5, 0, 0, -80)
            }):Play();
            task.wait(0.3);
            v232:Destroy();
        end;

        u230 = false;
    end);
end;

local function toast(p234: number, p235: string, p236, p237: string?) -- Line: 879
    -- upvalues: u229 (copy), GameAudio (copy), u230 (ref), u228 (ref), LocalPlayer (copy), GameConsole (copy), Color3_fromRGB_ret (copy), icon (copy), text (copy), Color3_new_ret (copy), TweenService (copy)
    if #u229 >= 3 then
        table.remove(u229, 1);
    end;

    table.insert(u229, {
        id = p234,
        text = p235,
        color = p236
    });

    if p237 then
        GameAudio.Play(p237);
    end;

    if u230 then
        return;
    end;

    u230 = true;
    task.spawn(function() -- Line: 851
        -- upvalues: u229 (ref), u228 (ref), LocalPlayer (ref), GameConsole (ref), Color3_fromRGB_ret (ref), icon (ref), text (ref), Color3_new_ret (ref), TweenService (ref), u230 (ref)
        while #u229 > 0 do
            local table_remove_ret = table.remove(u229, 1);
            local v238 = u228;

            if not (v238 and v238.Parent) then
                local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
                v238 = Instance.new("ScreenGui");

                for i, v in pairs({
                    Name = "OvenToasts",
                    ResetOnSpawn = false,
                    DisplayOrder = 28,
                    IgnoreGuiInset = false
                }) do
                    v238[i] = v;
                end;

                if PlayerGui then
                    v238.Parent = PlayerGui;
                end;

                u228 = v238;
            end;

            local v239 = GameConsole.Box("ImageLabel", v238, "Notice", Color3_fromRGB_ret, 0.03);
            v239.AnchorPoint = Vector2.new(0.5, 0);
            v239.Position = UDim2.new(0.5, 0, 0, -80);
            v239.Size = UDim2.new(1, -20, 0, 74);
            local v240 = {
                MaxSize = Vector2.new(480, 74)
            };
            local UISizeConstraint = Instance.new("UISizeConstraint");

            for i, v in pairs(v240) do
                UISizeConstraint[i] = v;
            end;

            if v239 then
                UISizeConstraint.Parent = v239;
            end;

            icon(v239, table_remove_ret.id, 32, {
                Position = UDim2.fromOffset(15, 20)
            });
            text(v239, {
                TextWrapped = true,
                TextSize = 15,
                Position = UDim2.fromOffset(56, 8),
                Size = UDim2.new(1, -72, 1, -18),
                Text = table_remove_ret.text,
                TextColor3 = table_remove_ret.color:Lerp(Color3_new_ret, 0.35)
            });
            TweenService:Create(v239, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, 0, 0, 64)
            }):Play();
            task.wait(2.6);
            TweenService:Create(v239, TweenInfo.new(0.25), {
                Position = UDim2.new(0.5, 0, 0, -80)
            }):Play();
            task.wait(0.3);
            v239:Destroy();
        end;

        u230 = false;
    end);
end;

local function alerts(p241: table, p242: table) -- Line: 887
    -- upvalues: LocalPlayer (copy), toast (copy), Cooking (copy), ItemAtlas (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy)
    local state = p241.state;

    if not state or state.cook ~= LocalPlayer.UserId then
        return;
    end;

    local alerted = p241.alerted;
    local recipe = p242.recipe;

    if p242.ready and not alerted.ready then
        alerted.ready = true;
        local v243;

        if recipe then
            v243 = recipe.result;
        else
            v243 = Cooking.BLAND_MUSH;
        end;

        local v244;

        if recipe then
            local result = recipe.result;
            local v245 = ItemAtlas[result];

            if v245 then
                v244 = v245.name;
            else
                v244 = "Item " .. result;
            end;
        else
            v244 = "Your dish";
        end;

        toast(v243, v244 .. " is ready! Punch the oven to serve.", Color3_fromRGB_ret2, "SpliceSuccess");
    end;

    if p242.smoking and not alerted.smoke then
        alerted.smoke = true;
        toast(Cooking.BLAND_MUSH, "Something\'s burning in your oven!", Color3.fromRGB(255, 120, 80), "HubOpen");
    end;

    for _, v in ipairs(p242.rows) do
        if v.kind == "ghost" and v.pulse then
            local v246 = "due:" .. v.id;

            if not alerted[v246] then
                alerted[v246] = true;
                local id = v.id;
                local v247 = ItemAtlas[id];
                local v248;

                if v247 then
                    v248 = v247.name;
                else
                    v248 = "Item " .. id;
                end;

                toast(v.id, "Time to add the " .. v248 .. "!", Color3_fromRGB_ret4, "Beep");
            end;
        end;
    end;
end;

local u249 = nil;
local u250 = nil;
local u251 = 0;
local u252 = nil;
local u253 = nil;
local u254 = nil;
local u255 = nil;
local u256 = nil;
local u257 = nil;
local u258 = nil;
local u259 = nil;
local u260 = false;

local function screenGui() -- Line: 927
    -- upvalues: u249 (ref), LocalPlayer (copy), UserInputService (copy), u254 (ref), u255 (ref), GameAudio (copy), u252 (ref), DialogMotion (copy), u253 (ref), u250 (ref)
    if u249 and u249.Parent then
        return u249;
    end;

    local v261 = {
        Name = "OvenUI",
        ResetOnSpawn = false,
        DisplayOrder = 30,
        ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    };
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local ScreenGui = Instance.new("ScreenGui");

    for i, v in pairs(v261) do
        ScreenGui[i] = v;
    end;

    if PlayerGui then
        ScreenGui.Parent = PlayerGui;
    end;

    local v262 = {
        Name = "Shade",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        Active = true,
        Visible = false,
        BackgroundColor3 = Color3.fromRGB(5, 25, 38),
        Size = UDim2.fromScale(1, 1)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v262) do
        Frame[i] = v;
    end;

    if ScreenGui then
        Frame.Parent = ScreenGui;
    end;

    local u265 = UserInputService.InputBegan:Connect(function(p263) -- Line: 933
        -- upvalues: UserInputService (ref), u254 (ref), u255 (ref), GameAudio (ref)
        if UserInputService:GetFocusedTextBox() then
            return;
        end;

        if p263.KeyCode ~= Enum.KeyCode.Escape and p263.KeyCode ~= Enum.KeyCode.ButtonB then
            return;
        end;

        local v264 = u254 or u255;

        if v264 then
            GameAudio.Play("DialogClose");
            v264(false);
        end;
    end);
    ScreenGui.Destroying:Once(function() -- Line: 942
        -- upvalues: u265 (copy), u252 (ref), DialogMotion (ref), u253 (ref), u249 (ref), ScreenGui (copy), u250 (ref)
        u265:Disconnect();

        if u252 then
            DialogMotion.Stop(u252);
        end;

        if u253 then
            DialogMotion.Stop(u253);
        end;

        if u249 == ScreenGui then
            u249 = nil;
            u250 = nil;
        end;
    end);
    u249 = ScreenGui;
    u250 = Frame;

    return ScreenGui;
end;

local function block(p266: boolean) -- Line: 956
    -- upvalues: LocalPlayer (copy), u260 (ref), u252 (ref), u253 (ref)
    local v267 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v267 then
        return;
    end;

    if not p266 or u260 then
        if not (p266 or (not u260 or (u252 or u253))) then
            u260 = false;
            v267:SetAttribute("DialogOpen", false);
        end;

        return;
    end;

    u260 = true;
    v267:SetAttribute("DialogOpen", true);
end;

local function presentWindow(p268: userdata) -- Line: 968
    -- upvalues: u251 (ref), u250 (ref), DialogMotion (copy)
    u251 = u251 + 1;

    if u250 then
        u250.Visible = true;
    end;

    p268.Visible = true;
    local Rim = p268:FindFirstChild("Rim");
    DialogMotion.Open(p268, {
        shadeAlpha = 0.42,
        rim = Rim,
        fill = Rim:FindFirstChild("ChatFill"),
        shade = u250
    });
end;

local function window(p269: string, p270: number, p271: number, p272: string, p273: number?) -- Line: 976
    -- upvalues: screenGui (copy), GameConsole (copy), Color3_fromRGB_ret (copy), icon (copy), text (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret7 (copy), u252 (ref), u254 (ref), u253 (ref), u256 (ref), u257 (ref), u258 (ref), u255 (ref), LocalPlayer (copy), u260 (ref), DialogMotion (copy), u250 (ref), u251 (ref), GameAudio (copy)
    local v274 = screenGui();
    local v275 = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        Visible = false,
        Name = p269,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, -12, 1, -12)
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v275) do
        Frame[i] = v;
    end;

    if v274 then
        Frame.Parent = v274;
    end;

    local v276 = {
        MaxSize = Vector2.new(p270, p271)
    };
    local UISizeConstraint = Instance.new("UISizeConstraint");

    for i, v in pairs(v276) do
        UISizeConstraint[i] = v;
    end;

    if Frame then
        UISizeConstraint.Parent = Frame;
    end;

    local u277 = GameConsole.Box("ImageLabel", Frame, "Rim", Color3_fromRGB_ret, 0.04);
    u277.Size = UDim2.fromScale(1, 1);
    local v278 = {
        Name = "Header",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(15, 10),
        Size = UDim2.new(1, -33, 0, 44)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v278) do
        Frame2[i] = v;
    end;

    if Frame then
        Frame2.Parent = Frame;
    end;

    local v279;

    if p273 then
        icon(Frame2, p273, 36, {
            Position = UDim2.fromOffset(0, 4)
        });
        v279 = 44;
    else
        v279 = 0;
    end;

    local v280 = text(Frame2, {
        Name = "Title",
        TextSize = 20,
        ZIndex = 2,
        Position = UDim2.fromOffset(v279, 0),
        Size = UDim2.new(1, -v279 - 50, 1, 0),
        FontFace = FONT,
        Text = p272,
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    InventoryChrome.Shadow(v280);
    local v281, v282 = GameConsole.PixelButton(Frame2, "Close", Color3_fromRGB_ret7);
    v282.Text = "X";
    v282.TextSize = 19;
    v281.AutoButtonColor = true;
    local v283 = v281;
    v283.Size = UDim2.fromOffset(44, 44);
    v283.Position = UDim2.new(1, -44, 0, 0);
    local v284 = {
        Name = "Body",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(16, 60),
        Size = UDim2.new(1, -35, 1, -76)
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v284) do
        Frame3[i] = v;
    end;

    if Frame then
        Frame3.Parent = Frame;
    end;

    local u285 = false;

    local function detachRef() -- Line: 1001
        -- upvalues: u252 (ref), Frame (copy), u254 (ref), u253 (ref), u256 (ref), u257 (ref), u258 (ref), u255 (ref), LocalPlayer (ref), u260 (ref)
        if u252 == Frame then
            u252 = nil;
            u254 = nil;
        end;

        if u253 == Frame then
            u253 = nil;
            u256 = nil;
            u257 = nil;
            u258 = nil;
            u255 = nil;
        end;

        local v286 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if not v286 then
            return;
        end;

        if u260 and not (u252 or u253) then
            u260 = false;
            v286:SetAttribute("DialogOpen", false);
        end;
    end;

    local function shut(p287: boolean?) -- Line: 1011
        -- upvalues: u285 (ref), u252 (ref), Frame (copy), u254 (ref), u253 (ref), u256 (ref), u257 (ref), u258 (ref), u255 (ref), LocalPlayer (ref), u260 (ref), DialogMotion (ref), u250 (ref), u251 (ref), u277 (copy)
        if u285 then
            return;
        end;

        u285 = true;

        if u252 == Frame then
            u252 = nil;
            u254 = nil;
        end;

        if u253 == Frame then
            u253 = nil;
            u256 = nil;
            u257 = nil;
            u258 = nil;
            u255 = nil;
        end;

        local v288 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v288 and (u260 and not (u252 or u253)) then
            u260 = false;
            v288:SetAttribute("DialogOpen", false);
        end;

        local v289;

        if u252 == nil then
            v289 = u253 == nil;
        else
            v289 = false;
        end;

        if p287 == true then
            DialogMotion.Stop(Frame);

            if Frame.Parent then
                Frame:Destroy();
            end;

            if v289 and u250 then
                u250.Visible = false;
                u250.BackgroundTransparency = 1;
            end;

            return;
        end;

        u251 = u251 + 1;
        local u290 = u251;
        local Close = DialogMotion.Close;
        local v291 = {
            rim = u277,
            fill = u277.ChatFill
        };
        local v292;

        if v289 then
            v292 = u250;
        else
            v292 = nil;
        end;

        v291.shade = v292;
        Close(Frame, v291, function() -- Line: 1027
            -- upvalues: Frame (ref), u290 (copy), u251 (ref), u252 (ref), u253 (ref), u250 (ref)
            if Frame.Parent then
                Frame:Destroy();
            end;

            if u290 == u251 and (u252 == nil and (u253 == nil and u250)) then
                u250.Visible = false;
            end;
        end);
    end;

    v283.Activated:Connect(function() -- Line: 1034
        -- upvalues: GameAudio (ref), shut (copy)
        GameAudio.Play("DialogClose");
        shut(false);
    end);

    return Frame, Frame3, shut;
end;

local function closePicker(p293: boolean?) -- Line: 1041
    -- upvalues: u254 (ref), u252 (ref), DialogMotion (copy), LocalPlayer (copy), u260 (ref), u253 (ref)
    local v294 = u254;

    if v294 then
        v294(p293 == nil and true or p293);

        return;
    end;

    if u252 then
        DialogMotion.Stop(u252);
        u252:Destroy();
    end;

    u252 = nil;
    local v295 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v295 then
        return;
    end;

    if u260 and not (u252 or u253) then
        u260 = false;
        v295:SetAttribute("DialogOpen", false);
    end;
end;

local function openPicker(u296: number, u297: number, u298: number, u299: any) -- Line: 1056
    -- upvalues: u254 (ref), u252 (ref), DialogMotion (copy), LocalPlayer (copy), u260 (ref), u253 (ref), TileIndex (copy), FOREGROUND (copy), window (copy), icon (copy), text (copy), FONT (copy), Color3_fromRGB_ret4 (copy), ItemAtlas (copy), Color3_fromRGB_ret5 (copy), Cooking (copy), GameConsole (copy), Color3_fromRGB_ret7 (copy), flameImage (copy), OvenCookbook (copy), Color3_fromRGB_ret2 (copy), GameAudio (copy), ReplicatedStorage (copy), presentWindow (copy)
    local v300 = u254;

    if v300 then
        v300(true);
    else
        if u252 then
            DialogMotion.Stop(u252);
            u252:Destroy();
        end;

        u252 = nil;
        local v301 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v301 and (u260 and not (u252 or u253)) then
            u260 = false;
            v301:SetAttribute("DialogOpen", false);
        end;
    end;

    local v302 = TileIndex.At(FOREGROUND, u296, u297);
    local u303, u304, u305 = window("HeatPicker", 510, 268, "Choose heat", v302 and v302.id or nil);
    u252 = u303;
    u254 = u305;
    local v306 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v306 and not u260 then
        u260 = true;
        v306:SetAttribute("DialogOpen", true);
    end;

    u303.Destroying:Connect(function() -- Line: 1063
        -- upvalues: DialogMotion (ref), u303 (copy), u252 (ref), u254 (ref), LocalPlayer (ref), u260 (ref), u253 (ref)
        DialogMotion.Stop(u303);

        if u252 == u303 then
            u252 = nil;
            u254 = nil;
            local v307 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

            if not v307 then
                return;
            end;

            if u260 and not (u252 or u253) then
                u260 = false;
                v307:SetAttribute("DialogOpen", false);
            end;
        end;
    end);
    icon(u304, u298, 36, {
        Position = UDim2.fromOffset(0, 2)
    });
    local v308 = {
        TextSize = 16,
        TextWrapped = true,
        Position = UDim2.fromOffset(44, 0),
        Size = UDim2.new(1, -44, 0, 41),
        FontFace = FONT,
        TextColor3 = Color3_fromRGB_ret4
    };
    local v309 = ItemAtlas[u298];
    local v310;

    if v309 then
        v310 = v309.name;
    else
        v310 = "Item " .. u298;
    end;

    v308.Text = v310;
    text(u304, v308);
    local u311 = text(u304, {
        TextSize = 14,
        Text = "Higher heat leaves less time to react.",
        Position = UDim2.fromOffset(0, 42),
        Size = UDim2.new(1, 0, 0, 22),
        TextColor3 = Color3_fromRGB_ret5
    });
    local Frame = Instance.new("Frame");

    for i, v in pairs({
        BackgroundTransparency = 1
    }) do
        Frame[i] = v;
    end;

    if u304 then
        Frame.Parent = u304;
    end;

    u304:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1077, Name: layout
        -- upvalues: u311 (copy), u304 (copy), Frame (copy)
        u311.Visible = u304.AbsoluteSize.Y >= 166;
        local v312 = u311.Visible and 69 or 44;
        Frame.Position = UDim2.fromOffset(0, v312);
        Frame.Size = UDim2.new(1, 0, 1, -v312);
    end);
    u311.Visible = u304.AbsoluteSize.Y >= 166;
    local v313 = u311.Visible and 69 or 44;
    Frame.Position = UDim2.fromOffset(0, v313);
    Frame.Size = UDim2.new(1, 0, 1, -v313);

    for i, v in ipairs(Cooking.HEATS) do
        local name = v.name;
        local v314, v315 = GameConsole.PixelButton(Frame, "Heat" .. i, Color3_fromRGB_ret7);
        v315.Text = name;
        v315.TextSize = 17;
        v314.AutoButtonColor = true;
        v314.SelectionOrder = i;
        v314.Position = UDim2.new((i - 1) / 3, (i - 1) * 2, 0, 0);
        v314.Size = UDim2.new(0.3333333333333333, -4, 1, 0);
        v315.Position = UDim2.new(0, -1, 0.5, -11);
        v315.Size = UDim2.new(1, 0, 0, 24);
        local v316 = v;
        local u317 = i;

        for i2 = 1, i do
            local v318 = flameImage(v314, 26);
            v318.AnchorPoint = Vector2.new(0.5, 0.5);
            v318.Position = UDim2.new(0.5, (i2 - (u317 + 1) / 2) * 18, 0.5, -26);
            v318.ImageColor3 = v316.color;
            local _ = i2;
        end;

        local v319;

        if u299 then
            v319 = "Serve " .. OvenCookbook.Seconds(u299.punch / v316.rate);
        else
            v319 = v316.rate .. "x speed";
        end;

        text(v314, {
            TextSize = 13,
            Position = UDim2.new(0, 0, 0.5, 12),
            Size = UDim2.new(1, -2, 0, 22),
            Text = v319,
            TextColor3 = Color3_fromRGB_ret2,
            TextXAlignment = Enum.TextXAlignment.Center
        });
        v314.Activated:Connect(function() -- Line: 1101
            -- upvalues: u252 (ref), u303 (copy), GameAudio (ref), ReplicatedStorage (ref), u299 (copy), u296 (copy), u297 (copy), u317 (copy), LocalPlayer (ref), u298 (copy), u305 (copy)
            if u252 ~= u303 then
                return;
            end;

            GameAudio.Play("DialogConfirm");
            local v320 = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Cooking");

            if v320 and v320:IsA("RemoteEvent") then
                if u299 then
                    local result = u299.result;
                    local Character = LocalPlayer.Character;

                    if Character then
                        Character = Character:GetAttribute("WorldEpoch");
                    end;

                    v320:FireServer("Start", u296, u297, result, u317, Character);
                else
                    local Character = LocalPlayer.Character;

                    if Character then
                        Character = Character:GetAttribute("WorldEpoch");
                    end;

                    v320:FireServer("Add", u296, u297, u298, u317, Character);
                end;
            end;

            u305(false);
        end);
    end;

    presentWindow(u303);
    GameAudio.Play("DialogOpen");
end;

local function closePanel(p321: boolean?) -- Line: 1121
    -- upvalues: u255 (ref), u253 (ref), DialogMotion (copy), u256 (ref), u257 (ref), u258 (ref), LocalPlayer (copy), u260 (ref), u252 (ref)
    local v322 = u255;

    if v322 then
        v322(p321 == nil and true or p321);

        return;
    end;

    if u253 then
        DialogMotion.Stop(u253);
        u253:Destroy();
    end;

    u253 = nil;
    u256 = nil;
    u257 = nil;
    u258 = nil;
    local v323 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v323 then
        return;
    end;

    if u260 and not (u252 or u253) then
        u260 = false;
        v323:SetAttribute("DialogOpen", false);
    end;
end;

local u324 = 0;
local u325 = {};

local function cookingRemote() -- Line: 1139
    -- upvalues: ReplicatedStorage (copy)
    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("Cooking");
    end;

    if Events and Events:IsA("RemoteEvent") then
        return Events;
    end;

    return nil;
end;

local function openPanel(u326) -- Line: 1145
    -- upvalues: u255 (ref), u253 (ref), DialogMotion (copy), u256 (ref), u257 (ref), u258 (ref), LocalPlayer (copy), u260 (ref), u252 (ref), u254 (ref), window (copy), Cooking (copy), ItemAtlas (copy), text (copy), Color3_fromRGB_ret5 (copy), GameConsole (copy), Color3_fromRGB_ret7 (copy), ReplicatedStorage (copy), GameAudio (copy), DinerConfig (copy), TileConfig (copy), Color3_fromRGB_ret4 (copy), OvenCookbook (copy), openPicker (copy), u324 (ref), u325 (ref), u259 (ref), analyse (copy), now (copy), InventoryChrome (copy), presentWindow (copy)
    local v327 = u255;

    if v327 then
        v327(true);
    else
        if u253 then
            DialogMotion.Stop(u253);
            u253:Destroy();
        end;

        u253 = nil;
        u256 = nil;
        u257 = nil;
        u258 = nil;
        local v328 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v328 and (u260 and not (u252 or u253)) then
            u260 = false;
            v328:SetAttribute("DialogOpen", false);
        end;
    end;

    local v329 = u254;

    if v329 then
        v329(true);
    else
        if u252 then
            DialogMotion.Stop(u252);
            u252:Destroy();
        end;

        u252 = nil;
        local v330 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v330 and (u260 and not (u252 or u253)) then
            u260 = false;
            v330:SetAttribute("DialogOpen", false);
        end;
    end;

    local u331, u332, u333 = window("OvenPanel", 940, 640, "Cookbook", u326.id);
    u253 = u331;
    u256 = u326;
    u255 = u333;
    local v334 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v334 and not u260 then
        u260 = true;
        v334:SetAttribute("DialogOpen", true);
    end;

    u331.Destroying:Connect(function() -- Line: 1152
        -- upvalues: DialogMotion (ref), u331 (copy), u253 (ref), u256 (ref), u257 (ref), u258 (ref), u255 (ref), LocalPlayer (ref), u260 (ref), u252 (ref)
        DialogMotion.Stop(u331);

        if u253 == u331 then
            u253 = nil;
            u256 = nil;
            u257 = nil;
            u258 = nil;
            u255 = nil;
            local v335 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

            if not v335 then
                return;
            end;

            if u260 and not (u252 or u253) then
                u260 = false;
                v335:SetAttribute("DialogOpen", false);
            end;
        end;
    end);
    local Header = u331:FindFirstChild("Header");
    local Title = Header:FindFirstChild("Title");
    local u336 = u326.id or 0;
    local v337 = Cooking.OVENS[u336];
    local v338 = ItemAtlas[u336];
    local u339;

    if v338 then
        u339 = v338.name;
    else
        u339 = "Item " .. u336;
    end;

    if v337 and v337.failBelow then
        u339 = u339 .. "  ·  " .. v337.failBelow .. "% minimum quality";
    elseif v337 and v337.double then
        u339 = u339 .. "  ·  " .. math.round(v337.double * 100) .. "% double yield";
    end;

    local u340 = text(Header, {
        TextSize = 13,
        Position = UDim2.fromOffset(44, 24),
        Text = u339,
        TextColor3 = Color3_fromRGB_ret5,
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    local Frame = Instance.new("Frame");

    for i, v in pairs({
        Name = "OvenControls",
        BackgroundTransparency = 1
    }) do
        Frame[i] = v;
    end;

    if Header then
        Frame.Parent = Header;
    end;

    local v341, u342 = GameConsole.PixelButton(Frame, "Chef", Color3_fromRGB_ret7);
    u342.Text = "Chef";
    u342.TextSize = 14;
    v341.AutoButtonColor = true;
    v341.Size = UDim2.fromOffset(106, 44);
    v341.Activated:Connect(function() -- Line: 1175
        -- upvalues: u253 (ref), u331 (copy), ReplicatedStorage (ref), GameAudio (ref), u333 (copy)
        if u253 ~= u331 then
            return;
        end;

        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Cooking");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        if Events then
            Events:FireServer("ChefTrack", "open");
        end;

        GameAudio.Play("DialogConfirm");
        u333();
    end);
    local u343, u344 = GameConsole.PixelButton(Frame, "Public", Color3_fromRGB_ret7);
    u344.Text = "";
    u344.TextSize = 14;
    u343.AutoButtonColor = true;
    u343.Position = UDim2.fromOffset(112, 0);
    u343.Size = UDim2.fromOffset(108, 44);
    u343.Visible = LocalPlayer:GetAttribute(DinerConfig.MENU_ATTRIBUTE) == nil;

    local function isPublic() -- Line: 1186
        -- upvalues: u326 (copy), TileConfig (ref)
        local v345 = tonumber(u326:GetAttribute("TileFlags")) or 0;

        return bit32.band(v345, TileConfig.TileFlag.PUBLIC) ~= 0;
    end;

    u343.Activated:Connect(function() -- Line: 1189
        -- upvalues: ReplicatedStorage (ref), u326 (copy), u253 (ref), u331 (copy), GameAudio (ref), TileConfig (ref), LocalPlayer (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("Cooking");
        end;

        if not (Events and Events:IsA("RemoteEvent")) then
            Events = nil;
        end;

        if Events and (u326.alive and u253 == u331) then
            GameAudio.Play("InventorySelect");
            local x = u326.x;
            local y = u326.y;
            local v346 = tonumber(u326:GetAttribute("TileFlags")) or 0;
            local v347 = bit32.band(v346, TileConfig.TileFlag.PUBLIC) == 0;
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:GetAttribute("WorldEpoch");
            end;

            Events:FireServer("Public", x, y, v347, Character);
        end;
    end);
    local u348 = text(u332, {
        Name = "Cooking",
        TextSize = 14,
        TextColor3 = Color3_fromRGB_ret4,
        TextTruncate = Enum.TextTruncate.AtEnd
    });
    local Frame2 = Instance.new("Frame");

    for i, v in pairs({
        Name = "Heat",
        BackgroundTransparency = 1,
        Visible = false
    }) do
        Frame2[i] = v;
    end;

    if u332 then
        Frame2.Parent = u332;
    end;

    local u349 = {};

    for i, v in ipairs(Cooking.HEATS) do
        local name = v.name;
        local v350, v351 = GameConsole.PixelButton(Frame2, "Dial" .. i, Color3_fromRGB_ret7);
        v351.Text = name;
        v351.TextSize = 14;
        v350.AutoButtonColor = true;
        local v352 = v350;
        v352.Position = UDim2.new((i - 1) / 3, 2, 0, 0);
        v352.Size = UDim2.new(0.3333333333333333, -4, 0, 44);
        v352.Activated:Connect(function() -- Line: 1205
            -- upvalues: ReplicatedStorage (ref), u326 (copy), u253 (ref), u331 (copy), GameAudio (ref), i (copy), LocalPlayer (ref)
            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:FindFirstChild("Cooking");
            end;

            if not (Events and Events:IsA("RemoteEvent")) then
                Events = nil;
            end;

            if Events and (u326.alive and u253 == u331) then
                GameAudio.Play("InventorySelect");
                local x = u326.x;
                local y = u326.y;
                local Character = LocalPlayer.Character;

                if Character then
                    Character = Character:GetAttribute("WorldEpoch");
                end;

                Events:FireServer("Heat", x, y, i, Character);
            end;
        end);
        u349[i] = v352;
    end;

    local Frame3 = Instance.new("Frame");

    for i, v in pairs({
        Name = "Cookbook",
        BackgroundTransparency = 1
    }) do
        Frame3[i] = v;
    end;

    if u332 then
        Frame3.Parent = u332;
    end;

    local function layout() -- Line: 1215
        -- upvalues: u332 (copy), u343 (copy), Title (copy), u340 (copy), u336 (copy), ItemAtlas (ref), u339 (ref), Frame (copy), Frame2 (copy), u348 (copy), Frame3 (copy)
        local v353 = u332.AbsoluteSize.X < 580;
        local v354 = u343.Visible and 220 or 106;
        local v355 = v353 and 0 or v354 + 6;
        Title.Size = UDim2.new(1, -94 - v355, 0, 26);
        u340.Size = UDim2.new(1, -94 - v355, 0, 20);
        local v356;

        if v353 then
            local v357 = u336;
            local v358 = ItemAtlas[v357];

            if v358 then
                v356 = v358.name;
            else
                v356 = "Item " .. v357;
            end;
        else
            v356 = u339;
        end;

        u340.Text = v356;
        Frame.Size = UDim2.fromOffset(v354, 44);
        local v359;

        if v353 then
            v359 = UDim2.fromOffset(0, 49);
        else
            v359 = UDim2.new(1, -50 - v354, 0, 0);
        end;

        Frame.Position = v359;
        local v360 = v353 and 49 or 0;

        if Frame2.Visible then
            u348.Position = UDim2.fromOffset(0, v360);
            local v361;

            if v353 then
                v361 = UDim2.new(1, 0, 0, 23);
            else
                v361 = UDim2.new(1, -284, 0, 44);
            end;

            u348.Size = v361;

            if v353 then
                v360 = v360 + 25;
            end;

            local v362;

            if v353 then
                v362 = UDim2.fromOffset(0, v360);
            else
                v362 = UDim2.new(1, -275, 0, v360);
            end;

            Frame2.Position = v362;
            local v363;

            if v353 then
                v363 = UDim2.new(1, 0, 0, 44);
            else
                v363 = UDim2.fromOffset(275, 44);
            end;

            Frame2.Size = v363;
            v360 = v360 + 50;
        end;

        Frame3.Position = UDim2.fromOffset(0, v360);
        Frame3.Size = UDim2.new(1, 0, 1, -v360);
    end;

    u332:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
    layout();
    local u365 = OvenCookbook.Mount(Frame3, u336, function(p364) -- Line: 1239
        -- upvalues: u253 (ref), u331 (copy), u326 (copy), Cooking (ref), GameAudio (ref), u333 (copy), openPicker (ref)
        if u253 ~= u331 or (not u326.alive or Cooking.Decode(u326:GetAttribute("oven_state"))) then
            return;
        end;

        GameAudio.Play("DialogConfirm");
        u333(true);
        openPicker(u326.x, u326.y, p364.result, p364);
    end);

    local function fill() -- Line: 1245
        -- upvalues: Cooking (ref), u326 (copy), u343 (copy), LocalPlayer (ref), DinerConfig (ref), layout (copy), u365 (copy), u324 (ref), u325 (ref), u259 (ref)
        local v366 = Cooking.Decode(u326:GetAttribute("oven_state"));
        u343.Visible = LocalPlayer:GetAttribute(DinerConfig.MENU_ATTRIBUTE) == nil;
        layout();
        local v367;

        if u324 > 0 then
            v367 = u325;
        else
            v367 = nil;
        end;

        local v368 = u259;

        if not v368 then
            if v366 then
                v368 = v366.guide;
            else
                v368 = v366;
            end;
        end;

        u365(v367, v368, v366 ~= nil);
    end;

    local function refresh() -- Line: 1251
        -- upvalues: u326 (copy), u333 (copy), Cooking (ref), u342 (copy), u324 (ref), u344 (copy), TileConfig (ref), Frame2 (copy), fill (copy), u348 (copy), analyse (ref), now (ref), u349 (copy), InventoryChrome (ref)
        if not u326.alive then
            u333();

            return;
        end;

        local v369 = Cooking.Decode(u326:GetAttribute("oven_state"));
        u342.Text = u324 <= 0 and "Chef" or "Chef Lv " .. u324;
        local v370 = tonumber(u326:GetAttribute("TileFlags")) or 0;
        u344.Text = bit32.band(v370, TileConfig.TileFlag.PUBLIC) ~= 0 and "Public on" or "Public off";
        local v371 = v369 ~= nil;

        if v371 ~= Frame2.Visible then
            Frame2.Visible = v371;
            fill();
        end;

        u348.Visible = v371;

        if v369 then
            local v372 = analyse(v369, now());
            local math_floor_ret = math.floor(v372.elapsed);
            local math_max_ret = math.max(0, math_floor_ret);
            u348.Text = string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60) .. "   " .. v372.title;

            for i, v in ipairs(u349) do
                local v373;

                if v372.heat == i then
                    v373 = InventoryChrome.ButtonColors.Primary;
                else
                    v373 = InventoryChrome.ButtonColors.Secondary;
                end;

                v.ImageColor3 = v373;
            end;
        end;
    end;

    local u374 = false;
    local u376 = LocalPlayer.AttributeChanged:Connect(function(p375) -- Line: 1276
        -- upvalues: u374 (ref), u253 (ref), u331 (copy), DinerConfig (ref), fill (copy)
        if u374 or u253 ~= u331 then
            return;
        end;

        if p375 == DinerConfig.PANTRY_ATTRIBUTE or (p375 == DinerConfig.MENU_ATTRIBUTE or (p375 == "AltLocked" or (p375:match("^Inventory_%d+$") or (p375:match("^Bound_%d+$") or p375:match("^Serial_%d+$"))))) then
            u374 = true;
            task.defer(function() -- Line: 1281
                -- upvalues: u374 (ref), u253 (ref), u331 (ref), fill (ref)
                u374 = false;

                if u253 == u331 then
                    fill();
                end;
            end);
        end;
    end);
    u331.Destroying:Once(function() -- Line: 1287
        -- upvalues: u376 (copy)
        u376:Disconnect();
    end);
    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("Cooking");
    end;

    if not (Events and Events:IsA("RemoteEvent")) then
        Events = nil;
    end;

    if Events then
        Events:FireServer("ChefTrack");
    end;

    u257 = refresh;
    u258 = fill;

    if not Cooking.Decode(u326:GetAttribute("oven_state")) then
        fill();
    end;

    refresh();
    presentWindow(u331);
    GameAudio.Play("DialogOpen");
end;

local function readState(p377: table) -- Line: 1300
    -- upvalues: Cooking (copy), WorldSprites (copy)
    p377.state = Cooking.Decode(p377.tile:GetAttribute("oven_state"));

    if not p377.state then
        if p377.gui then
            p377.gui:Destroy();
        end;

        p377.gui = nil;
        p377.panel = nil;
        p377.fill = nil;
        p377.fit = nil;
        p377.shape = "";
        table.clear(p377.parts);

        for _, v in ipairs(p377.flames) do
            WorldSprites.Release(v);
        end;

        table.clear(p377.flames);
        p377.look = nil;
        table.clear(p377.alerted);
    end;
end;

local function track(p378) -- Line: 1309
    -- upvalues: FOREGROUND (copy), Cooking (copy), u73 (ref), u72 (copy), anchorPart (copy), WorldSprites (copy)
    if p378.layer ~= FOREGROUND or not (Cooking.IsOven(p378.id) and (p378.world == u73 and not u72[p378])) then
        return;
    end;

    local v379 = {
        Name = "Oven",
        Position = p378.Position
    };
    local v380 = anchorPart();
    local Attachment = Instance.new("Attachment");

    for i, v in pairs(v379) do
        Attachment[i] = v;
    end;

    if v380 then
        Attachment.Parent = v380;
    end;

    local v381 = {
        state = nil,
        gui = nil,
        panel = nil,
        fill = nil,
        shape = "",
        steamAt = 0,
        sparkAt = 0,
        look = nil,
        height = 40,
        fit = nil,
        tile = p378,
        attachment = Attachment,
        parts = {},
        flames = {},
        alerted = {}
    };
    u72[p378] = v381;
    v381.state = Cooking.Decode(v381.tile:GetAttribute("oven_state"));

    if not v381.state then
        if v381.gui then
            v381.gui:Destroy();
        end;

        v381.gui = nil;
        v381.panel = nil;
        v381.fill = nil;
        v381.fit = nil;
        v381.shape = "";
        table.clear(v381.parts);

        for _, v in ipairs(v381.flames) do
            WorldSprites.Release(v);
        end;

        table.clear(v381.flames);
        v381.look = nil;
        table.clear(v381.alerted);
    end;
end;

local function untrack(p382) -- Line: 1320
    -- upvalues: u72 (copy), WorldSprites (copy), u256 (ref), u255 (ref), u253 (ref), DialogMotion (copy), u257 (ref), u258 (ref), LocalPlayer (copy), u260 (ref), u252 (ref)
    local v383 = u72[p382];

    if not v383 then
        return;
    end;

    u72[p382] = nil;

    if v383.gui then
        v383.gui:Destroy();
    end;

    v383.gui = nil;
    v383.panel = nil;
    v383.fill = nil;
    v383.fit = nil;
    v383.shape = "";
    table.clear(v383.parts);

    for _, v in ipairs(v383.flames) do
        WorldSprites.Release(v);
    end;

    table.clear(v383.flames);
    v383.attachment:Destroy();

    if u256 == p382 then
        local v384 = u255;

        if v384 then
            v384(true);

            return;
        end;

        if u253 then
            DialogMotion.Stop(u253);
            u253:Destroy();
        end;

        u253 = nil;
        u256 = nil;
        u257 = nil;
        u258 = nil;
        local v385 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if not v385 then
            return;
        end;

        if u260 and not (u252 or u253) then
            u260 = false;
            v385:SetAttribute("DialogOpen", false);
        end;
    end;
end;

local function follow(p386) -- Line: 1329
    -- upvalues: u73 (ref), u72 (copy), WorldSprites (copy), u256 (ref), u255 (ref), u253 (ref), DialogMotion (copy), u257 (ref), u258 (ref), LocalPlayer (copy), u260 (ref), u252 (ref), u142 (copy), u76 (copy), u254 (ref), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p386 == u73 then
        return;
    end;

    for i in pairs(u72) do
        local v387 = u72[i];

        if v387 then
            u72[i] = nil;

            if v387.gui then
                v387.gui:Destroy();
            end;

            v387.gui = nil;
            v387.panel = nil;
            v387.fill = nil;
            v387.fit = nil;
            v387.shape = "";
            table.clear(v387.parts);

            for _, v in ipairs(v387.flames) do
                WorldSprites.Release(v);
            end;

            table.clear(v387.flames);
            v387.attachment:Destroy();

            if u256 == i then
                local v388 = u255;

                if v388 then
                    v388(true);
                else
                    if u253 then
                        DialogMotion.Stop(u253);
                        u253:Destroy();
                    end;

                    u253 = nil;
                    u256 = nil;
                    u257 = nil;
                    u258 = nil;
                    local v389 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

                    if v389 then
                        if u260 and not (u252 or u253) then
                            u260 = false;
                            v389:SetAttribute("DialogOpen", false);
                        end;
                    end;
                end;
            end;
        end;
    end;

    for _, v in ipairs(u142) do
        if v.sprite then
            WorldSprites.Release(v.sprite);
        end;

        if v.overlaySprite then
            WorldSprites.Release(v.overlaySprite);
        end;
    end;

    table.clear(u142);
    WorldSprites.Clear(u76);
    local v390 = u254;

    if v390 then
        v390(true);
    else
        if u252 then
            DialogMotion.Stop(u252);
            u252:Destroy();
        end;

        u252 = nil;
        local v391 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v391 and (u260 and not (u252 or u253)) then
            u260 = false;
            v391:SetAttribute("DialogOpen", false);
        end;
    end;

    local v392 = u255;

    if v392 then
        v392(true);
    else
        if u253 then
            DialogMotion.Stop(u253);
            u253:Destroy();
        end;

        u253 = nil;
        u256 = nil;
        u257 = nil;
        u258 = nil;
        local v393 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v393 and (u260 and not (u252 or u253)) then
            u260 = false;
            v393:SetAttribute("DialogOpen", false);
        end;
    end;

    u73 = p386;

    if p386 then
        TileIndex.ForEach(track, p386, FOREGROUND);
    end;
end;

local function onEvent(p394, ...) -- Line: 1344
    -- upvalues: u324 (ref), u325 (ref), ChefLevels (copy), u257 (ref), u258 (ref), openPicker (copy), TileIndex (copy), FOREGROUND (copy), TileMath (copy), Players (copy), TilePuffs (copy), LocalPlayer (copy), GameAudio (copy), sparkle (copy), Random_new_ret (copy), TILE_SIZE_X (copy), fly (copy), u3 (copy), Vector2_new_ret2 (copy), Cooking (copy), Color3_new_ret (copy), u142 (copy), served (copy)
    local v395 = { ... };

    if p394 == "ChefTrack" then
        local v396 = v395[1];

        if typeof(v396) == "table" and not v396.loading then
            u324 = typeof(v396.level) ~= "number" and 0 or v396.level;
            u325 = ChefLevels.ParseJournal(v396.j);

            if u257 then
                u257();
            end;

            if u258 then
                u258();
            end;
        end;

        return;
    end;

    if p394 == "ChefClaimed" then
        return;
    end;

    if p394 == "PickHeat" then
        local v397 = v395[1];
        local v398 = v395[2];
        local v399 = v395[3];

        if typeof(v397) == "number" and (typeof(v398) == "number" and typeof(v399) == "number") then
            openPicker(v397, v398, v399);
        end;

        return;
    end;

    local v400 = TileIndex.Current();

    if not v400 or p394 ~= v400.Name then
        return;
    end;

    local v401 = v395[1];

    if v401 ~= "Added" then
        if v401 == "Heat" then
            local v402 = TileIndex.At(FOREGROUND, v395[2], v395[3]);

            if v402 then
                GameAudio.Play("Hiss4", v402.Position);
                local os_clock_ret = os.clock();

                for i = 1, 4 do
                    local v403 = {
                        dx = 0,
                        life = 0.5,
                        alpha = 0,
                        spin = 0,
                        image = u3,
                        cell = Vector2_new_ret2,
                        color = Cooking.HEATS[v395[4]] and Cooking.HEATS[v395[4]].color or Color3_new_ret,
                        x = v402.Position.X + Random_new_ret:NextNumber(-0.4, 0.4) * TILE_SIZE_X,
                        y = v402.Position.Y - TILE_SIZE_X * 0.3,
                        z = TileMath.PlaneZ() + 1.15,
                        dy = TILE_SIZE_X * 0.8,
                        from = TILE_SIZE_X * 0.4,
                        to = TILE_SIZE_X * 0.1,
                        born = os_clock_ret
                    };
                    local v404;

                    if #u142 >= 90 then
                        v404 = i;
                    else
                        table.insert(u142, v403);
                        v404 = i;
                    end;
                end;

                return;
            end;
        elseif v401 == "Served" then
            served(v395[2], v395[3], v395[4], v395[5], v395[6], v395[7], v395[8] == true, v395[9] == true, v395[10] == true, v395[11]);
        end;

        return;
    end;

    local v405 = v395[2];
    local v406 = v395[3];
    local v407 = v395[4];
    local u408 = v395[5];
    local u409 = v395[6];
    local v410 = TileIndex.At(FOREGROUND, v405, v406);
    local u411;

    if v410 then
        u411 = v410.Position;
    else
        u411 = TileMath.GridToWorld(v405, v406);
    end;

    local PlayerByUserId = Players:GetPlayerByUserId(u408);
    local v412 = PlayerByUserId and PlayerByUserId.Character and PlayerByUserId.Character.PrimaryPart;

    local function land() -- Line: 1372
        -- upvalues: TilePuffs (ref), u411 (copy), u408 (copy), LocalPlayer (ref), GameAudio (ref), u409 (copy), sparkle (ref), Random_new_ret (ref), TILE_SIZE_X (ref)
        TilePuffs.Burst(u411, TilePuffs.CONSUME, u408 == LocalPlayer.UserId);
        GameAudio.Play("Lava", u411);

        if typeof(u409) == "number" and u409 ~= 0 then
            GameAudio.Play("Blorb", u411);
            local os_clock_ret = os.clock();

            for i = 1, 6 do
                sparkle(u411.X + Random_new_ret:NextNumber(-0.5, 0.5) * TILE_SIZE_X, u411.Y + Random_new_ret:NextNumber(-0.3, 0.6) * TILE_SIZE_X, os_clock_ret, 1.4);
                local _ = i;
            end;
        end;
    end;

    if v412 then
        fly(v407, v412.Position + Vector3.new(0, TILE_SIZE_X * 0.2, 0), u411 + Vector3.new(0, TILE_SIZE_X * 0.15, 0), 0.32, TILE_SIZE_X * 1.1, TILE_SIZE_X * 0.6, land);

        return;
    end;

    land();
end;

function v1.Use(p413: number, p414: number, p415: number) -- Line: 1406
    -- upvalues: TileIndex (copy), FOREGROUND (copy), Cooking (copy), ReplicatedStorage (copy), openPicker (copy), LocalPlayer (copy)
    local v416 = TileIndex.At(FOREGROUND, p413, p414);

    if not (v416 and Cooking.IsOven(v416.id)) then
        return;
    end;

    local v417 = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Cooking");

    if not (v417 and v417:IsA("RemoteEvent")) then
        return;
    end;

    if Cooking.Decode(v416:GetAttribute("oven_state")) == nil and Cooking.IsCookable(p415) then
        openPicker(p413, p414, p415);

        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldEpoch");
    end;

    v417:FireServer("Add", p413, p414, p415, nil, Character);
end;

function v1.Wrench(p418: number, p419: number) -- Line: 1420
    -- upvalues: TileIndex (copy), FOREGROUND (copy), Cooking (copy), openPanel (copy)
    local v420 = TileIndex.At(FOREGROUND, p418, p419);

    if v420 and Cooking.IsOven(v420.id) then
        openPanel(v420);
    end;
end;

function v1.Prefer(p421: number?) -- Line: 1427
    -- upvalues: u259 (ref), u258 (ref)
    if u259 == p421 then
        return;
    end;

    u259 = p421;

    if u258 then
        u258();
    end;
end;

function v1.Coach(p422: number?) -- Line: 1439
    -- upvalues: u253 (ref), u252 (ref), Cooking (copy), u72 (copy)
    local v423 = {
        close = nil,
        cookThis = nil,
        add = nil,
        card = nil,
        panel = u253,
        picker = u252,
        heats = {},
        ovens = {}
    };

    if u253 then
        local Close = u253:FindFirstChild("Close", true);

        if Close and Close:IsA("GuiObject") then
            v423.close = Close;
        end;

        local v424;

        if p422 then
            v424 = u253:FindFirstChild("Recipe_" .. p422, true);
        else
            v424 = u253;
        end;

        for _, v in ipairs(not v424 and {} or v424:GetDescendants()) do
            if v:IsA("GuiButton") and (v.Name == "CookThis" and v.Visible) then
                v423.cookThis = v;
                break;
            end;
        end;
    end;

    if u252 then
        for i = 1, #Cooking.HEATS do
            local v425 = u252:FindFirstChild("Heat" .. i, true);
            local v426;

            if v425 and v425:IsA("GuiObject") then
                table.insert(v423.heats, v425);
                v426 = i;
            else
                v426 = i;
            end;
        end;
    end;

    for _, v in pairs(u72) do
        local ovens = v423.ovens;
        local v427 = {
            position = v.tile.Position,
            cooking = v.state ~= nil
        };
        local v428;

        if v.look == nil then
            v428 = false;
        else
            v428 = v.look.ready;
        end;

        v427.ready = v428;
        table.insert(ovens, v427);

        if not v423.card and (v.state and (v.gui and (v.gui.Enabled and v.panel))) then
            v423.card = v.panel;
        end;

        if not v423.add and (v.gui and v.gui.Enabled) then
            for _, v2 in ipairs(v.parts.rows or {}) do
                local add = v2.add;

                if add and add.Visible then
                    v423.add = add;
                    break;
                end;
            end;
        end;
    end;

    return v423;
end;

local u429 = false;

function v1.Start() -- Line: 1478
    -- upvalues: u429 (ref), ReplicatedStorage (copy), onEvent (copy), TileIndex (copy), track (copy), untrack (copy), u72 (copy), WorldSprites (copy), u256 (ref), u255 (ref), u253 (ref), DialogMotion (copy), u257 (ref), u258 (ref), LocalPlayer (copy), u260 (ref), u252 (ref), Cooking (copy), follow (copy), fitCard (copy), RunService (copy), u142 (copy), analyse (copy), u2 (copy), update (copy), alerts (copy), stepEffects (copy)
    if u429 then
        return;
    end;

    u429 = true;
    ReplicatedStorage:WaitForChild("Events"):WaitForChild("Cooking").OnClientEvent:Connect(onEvent);
    TileIndex.Added(track);
    TileIndex.Removed(untrack);
    TileIndex.Changed(function(p430: any, p431: string) -- Line: 1486
        -- upvalues: u72 (ref), WorldSprites (ref), u256 (ref), u255 (ref), u253 (ref), DialogMotion (ref), u257 (ref), u258 (ref), LocalPlayer (ref), u260 (ref), u252 (ref), track (ref), Cooking (ref)
        if p431 ~= "ItemId" then
            local v432 = u72[p430];

            if v432 and p431 == "oven_state" then
                v432.state = Cooking.Decode(v432.tile:GetAttribute("oven_state"));

                if not v432.state then
                    if v432.gui then
                        v432.gui:Destroy();
                    end;

                    v432.gui = nil;
                    v432.panel = nil;
                    v432.fill = nil;
                    v432.fit = nil;
                    v432.shape = "";
                    table.clear(v432.parts);

                    for _, v in ipairs(v432.flames) do
                        WorldSprites.Release(v);
                    end;

                    table.clear(v432.flames);
                    v432.look = nil;
                    table.clear(v432.alerted);
                end;

                if u256 == p430 and u257 then
                    u257();
                end;
            end;

            return;
        end;

        local v433 = u72[p430];

        if v433 then
            u72[p430] = nil;

            if v433.gui then
                v433.gui:Destroy();
            end;

            v433.gui = nil;
            v433.panel = nil;
            v433.fill = nil;
            v433.fit = nil;
            v433.shape = "";
            table.clear(v433.parts);

            for _, v in ipairs(v433.flames) do
                WorldSprites.Release(v);
            end;

            table.clear(v433.flames);
            v433.attachment:Destroy();

            if u256 == p430 then
                local v434 = u255;

                if v434 then
                    v434(true);
                else
                    if u253 then
                        DialogMotion.Stop(u253);
                        u253:Destroy();
                    end;

                    u253 = nil;
                    u256 = nil;
                    u257 = nil;
                    u258 = nil;
                    local v435 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

                    if v435 and (u260 and not (u252 or u253)) then
                        u260 = false;
                        v435:SetAttribute("DialogOpen", false);
                    end;
                end;
            end;
        end;

        track(p430);
    end);
    TileIndex.WorldChanged(function(p436) -- Line: 1498
        -- upvalues: follow (ref)
        follow(p436);
    end);
    follow(TileIndex.Current());
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- Line: 1503
            -- upvalues: u72 (ref), fitCard (ref)
            for _, v in pairs(u72) do
                fitCard(v);
            end;
        end);
    end;

    local u437 = 0;
    local u438 = 0;
    RunService:BindToRenderStep("OvenView", Enum.RenderPriority.Camera.Value + 3, function() -- Line: 1508
        -- upvalues: u256 (ref), u72 (ref), u142 (ref), u437 (ref), LocalPlayer (ref), analyse (ref), u2 (ref), update (ref), alerts (ref), u257 (ref), u438 (ref), stepEffects (ref)
        if not (u256 or (next(u72) ~= nil or #u142 ~= 0)) then
            return;
        end;

        local os_clock_ret = os.clock();

        if os_clock_ret - u437 >= 0.1 then
            u437 = os_clock_ret;
            local ServerTimeNow = workspace:GetServerTimeNow();
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            if Character then
                Character = Character.Position;
            end;

            for _, v in pairs(u72) do
                local state = v.state;

                if state then
                    local success, result = pcall(analyse, state, ServerTimeNow);

                    if success then
                        v.look = result;
                        update(v, result, Character == nil and true or u2 < (Character - v.tile.Position).Magnitude, os_clock_ret);
                        alerts(v, result);
                    end;
                end;
            end;

            if u256 and (u257 and os_clock_ret - u438 >= 1) then
                u438 = os_clock_ret;
                u257();
            end;
        end;

        stepEffects();
    end);
end;

return v1;