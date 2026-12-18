-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local GuiService = game:GetService("GuiService");
game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local FishTrainingConfig = require(Shared:WaitForChild("FishTrainingConfig"));
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local GameConsole = require(Shared:WaitForChild("GameConsole"));
local InventoryChrome = require(Shared:WaitForChild("InventoryChrome"));
local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));
local ItemIcon = require(Shared:WaitForChild("ItemIcon"));
local PetUiKit = require(Shared:WaitForChild("PetUiKit"));
local v1 = {};
local SHADE = PetUiKit.SHADE;
local FILL = PetUiKit.FILL;
local WELL = PetUiKit.WELL;
local Color3_fromRGB_ret = Color3.fromRGB(12, 48, 64);
local CARD_FILL = PetUiKit.CARD_FILL;
local Color3_fromRGB_ret2 = Color3.fromRGB(56, 146, 178);
local Color3_fromRGB_ret3 = Color3.fromRGB(92, 78, 40);
local ACCENT = GameConsole.ACCENT;
local BUTTON = PetUiKit.BUTTON;
local GO = PetUiKit.GO;
local Color3_fromRGB_ret4 = Color3.fromRGB(62, 150, 76);
local Color3_fromRGB_ret5 = Color3.fromRGB(168, 118, 36);
local Color3_fromRGB_ret6 = Color3.fromRGB(170, 11, 49);
local Color3_fromRGB_ret7 = Color3.fromRGB(38, 96, 122);
local Color3_fromRGB_ret8 = Color3.fromRGB(92, 166, 196);
local WHITE = PetUiKit.WHITE;
local MUTED = PetUiKit.MUTED;
local DIM = PetUiKit.DIM;
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 214, 130);
local UP = PetUiKit.UP;
local SHORT = PetUiKit.SHORT;
local Color3_fromRGB_ret10 = Color3.fromRGB(34, 112, 72);
local Color3_fromRGB_ret11 = Color3.fromRGB(132, 34, 48);
local Color3_fromRGB_ret12 = Color3.fromRGB(92, 196, 232);
local Color3_fromRGB_ret13 = Color3.fromRGB(224, 92, 78);
local Color3_fromRGB_ret14 = Color3.fromRGB(165, 227, 251);
local FLAGS = FishTrainingConfig.FLAGS;

local function reducedMotion() -- Line: 64
    -- upvalues: GuiService (copy)
    return GuiService.ReducedMotionEnabled == true;
end;

local function round(p2: userdata, p3: number) -- Line: 68
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p3);
    UICorner.Parent = p2;
end;

local function stroke(p4: userdata, p5, p6: number, p7: number?) -- Line: 74
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p5;
    UIStroke.Thickness = p6;
    UIStroke.Transparency = p7 or 0;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p4;

    return UIStroke;
end;

local function softText(p8: userdata, p9: string, p10: string, p11, p12: number, p13: boolean?, p14: any) -- Line: 84
    -- upvalues: PetUiKit (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p9;
    TextLabel.BackgroundTransparency = 1;
    local v15;

    if p13 then
        v15 = PetUiKit.FONT;
    else
        v15 = PetUiKit.FONT_BODY;
    end;

    TextLabel.FontFace = v15;
    TextLabel.Text = p10;
    TextLabel.TextColor3 = p11;
    TextLabel.TextSize = p12;
    TextLabel.TextXAlignment = p14 or Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 6;

    if p13 then
        TextLabel.TextStrokeColor3 = Color3.fromRGB(8, 36, 50);
        TextLabel.TextStrokeTransparency = 0.52;
    else
        TextLabel.TextStrokeTransparency = 1;
    end;

    TextLabel.Parent = p8;

    return TextLabel;
end;

local function wrappedText(p16: userdata, p17: string, p18: string, p19, p20: number, p21: boolean?) -- Line: 106
    -- upvalues: softText (copy)
    local v22 = softText(p16, p17, p18, p19, p20, p21);
    v22.TextWrapped = true;
    v22.TextTruncate = Enum.TextTruncate.None;
    v22.TextYAlignment = Enum.TextYAlignment.Top;

    return v22;
end;

local function makeInset(p23: userdata, p24: string, p25: number?) -- Line: 114
    -- upvalues: PetUiKit (copy), Color3_fromRGB_ret (copy)
    local v26 = PetUiKit.Solid(p23, p24, Color3_fromRGB_ret);
    v26.ZIndex = 4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p25 or 4);
    UICorner.Parent = v26;

    return v26;
end;

local function makeWell(p27: userdata, p28: string, p29, p30: number?) -- Line: 121
    -- upvalues: PetUiKit (copy), WELL (copy)
    local v31 = PetUiKit.Solid(p27, p28, p29 or WELL);
    v31.ZIndex = 4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p30 or 6);
    UICorner.Parent = v31;

    return v31;
end;

local function makeIcon(p32: userdata, p33: number, p34: number) -- Line: 128
    -- upvalues: PetUiKit (copy), ItemAtlas (copy), ItemIcon (copy)
    local v35 = PetUiKit.Blank(p32, "Icon");
    v35.Size = UDim2.fromOffset(p34, p34);
    v35.ZIndex = 6;
    local v36 = ItemAtlas[p33];

    if v36 then
        ItemIcon.Draw(v35, v36, UDim2.fromScale(1, 1));

        for _, descendant in ipairs(v35:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = 6;
            end;
        end;
    end;

    return v35;
end;

local function formatClock(p37: number) -- Line: 144
    local math_floor_ret = math.floor(p37);
    local math_max_ret = math.max(0, math_floor_ret);
    local v38 = math_max_ret // 3600;
    local v39 = math_max_ret % 3600 // 60;
    local v40 = math_max_ret % 60;

    if v38 > 0 then
        return string.format("%d:%02d:%02d", v38, v39, v40);
    end;

    return string.format("%d:%02d", v39, v40);
end;

local function formatPercent(p41: number) -- Line: 155
    local v42 = p41 * 100;

    if v42 <= 0 then
        return "0%";
    end;

    if v42 < 0.1 then
        return string.format("%.3f%%", v42);
    end;

    if v42 < 1 then
        return string.format("%.2f%%", v42);
    end;

    return string.format("%.1f%%", v42);
end;

local function formatCommas(p43: number) -- Line: 163
    local math_floor_ret = math.floor(p43);
    local v44 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse();

    if v44:sub(1, 1) == "," then
        v44 = v44:sub(2);
    end;

    return v44;
end;

function v1.Mount(u45: userdata, u46: function, u47: function) -- Line: 170
    -- upvalues: GuiService (copy), InventoryChrome (copy), ACCENT (copy), SHADE (copy), GameConsole (copy), FILL (copy), PetUiKit (copy), GameAudio (copy), ContextActionService (copy), DialogMotion (copy), WELL (copy), Color3_fromRGB_ret9 (copy), FishTrainingConfig (copy), Color3_fromRGB_ret (copy), makeIcon (copy), softText (copy), DIM (copy), WHITE (copy), SHORT (copy), MUTED (copy), BUTTON (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret3 (copy), CARD_FILL (copy), formatPercent (copy), TweenService (copy), Color3_fromRGB_ret2 (copy), formatCommas (copy), UP (copy), FLAGS (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret5 (copy), formatClock (copy), Color3_fromRGB_ret4 (copy), GO (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), UserInputService (copy), RunService (copy)
    local u48 = true;
    local u49 = false;
    local u50 = nil;
    local u51 = nil;
    local u52 = "main";
    local u53 = 4;
    local u54 = false;
    local u55 = nil;
    local u56 = 0;
    local u57 = nil;
    local u58 = 0;
    local SelectedObject = GuiService.SelectedObject;
    local u59 = {};
    local u60 = {};

    local function registerButton(p61: userdata, p62: boolean?, p63: boolean?) -- Line: 188
        -- upvalues: InventoryChrome (ref), ACCENT (ref), u60 (copy), u59 (copy)
        p61.Selectable = not p63;

        if p62 then
            p61.ImageColor3 = InventoryChrome.ButtonColors.Primary;
        end;

        if p63 then
            p61.Active = false;
            p61.ImageColor3 = InventoryChrome.ButtonColors.Disabled;

            return;
        end;

        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = ACCENT;
        UIStroke.Thickness = 3;
        UIStroke.Transparency = 1;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = p61;
        u60[p61] = UIStroke;
        table.insert(u59, p61);
    end;

    local function syncFocusRings() -- Line: 201
        -- upvalues: GuiService (ref), u60 (copy)
        local SelectedObject2 = GuiService.SelectedObject;

        for i, v in pairs(u60) do
            v.Transparency = SelectedObject2 == i and 0 or 1;
        end;
    end;

    local u64 = true;
    u45:SetAttribute("DialogOpen", true);
    local u65 = u45:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 211
        -- upvalues: u64 (ref), u49 (ref), u45 (copy)
        if u64 and (not u49 and u45:GetAttribute("DialogOpen") ~= true) then
            u45:SetAttribute("DialogOpen", true);
        end;
    end);
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "FishTrainingPanel";
    ScreenGui.DisplayOrder = 22;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = u45;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Shade";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundColor3 = SHADE;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 1;
    TextButton.Parent = ScreenGui;
    local u66 = GameConsole.Box("ImageLabel", ScreenGui, "Shell", FILL, 0.14);
    u66.AnchorPoint = Vector2.new(0.5, 0.5);
    u66.Position = UDim2.fromScale(0.5, 0.5);
    u66.Size = UDim2.fromOffset(740, 456);
    u66.ZIndex = 2;
    local ChatFill = u66:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 2;
    end;

    local UIScale = Instance.new("UIScale");
    UIScale.Scale = 1;
    UIScale.Parent = u66;
    local u67 = PetUiKit.Blank(u66, "Content");
    u67.Position = UDim2.fromOffset(14, 12);
    u67.Size = UDim2.new(1, -30, 1, -28);
    u67.ZIndex = 3;
    local u68 = nil;
    local u69 = 0;
    local u70 = nil;
    local u71 = 0;

    local function currentServerTime() -- Line: 262
        -- upvalues: u58 (ref)
        local v72 = os.time() + u58;

        return math.floor(v72);
    end;

    local function viewportSize() -- Line: 266
        -- upvalues: ScreenGui (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then
            return AbsoluteSize;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            return workspace_CurrentCamera.ViewportSize;
        end;

        return Vector2.new(1280, 720);
    end;

    local function isPortrait() -- Line: 273
        -- upvalues: ScreenGui (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(1280, 720);
            end;
        end;

        return AbsoluteSize.X < 660 and true or AbsoluteSize.Y > AbsoluteSize.X;
    end;

    local u73 = 1;
    local Vector2_zero = Vector2.zero;

    local function updateScale() -- Line: 280
        -- upvalues: u49 (ref), ScreenGui (copy), Vector2_zero (ref), GuiService (ref), u66 (copy), u73 (ref), UIScale (copy)
        if u49 then
            return;
        end;

        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(1280, 720);
            end;
        end;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            return;
        end;

        Vector2_zero = AbsoluteSize;
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v74 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v74);
        local math_max_ret = math.max(0, math_round_ret);
        local AbsoluteSize2 = ScreenGui.AbsoluteSize;

        if AbsoluteSize2.X <= 0 or AbsoluteSize2.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize2 = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize2 = Vector2.new(1280, 720);
            end;
        end;

        local v75 = AbsoluteSize2.X < 660 and true or AbsoluteSize2.Y > AbsoluteSize2.X;
        local v76 = v75 and 410 or 740;
        local v77 = v75 and 600 or 468;
        u66.Size = UDim2.fromOffset(v76, v77);
        local math_max_ret2 = math.max(280, AbsoluteSize.X - 24);
        local math_max_ret3 = math.max(280, AbsoluteSize.Y - math_max_ret - 16);
        local math_min_ret = math.min(1, math_max_ret2 / v76, math_max_ret3 / v77);
        u73 = math.clamp(math_min_ret, 0.62, 1.05);
        u66.Position = UDim2.new(0.5, 0, 0.5, (math.round(math_max_ret * 0.45)));
        UIScale.Scale = u73;
    end;

    local u78 = nil;

    local function fireAction(p79: string, p80: table?) -- Line: 302
        -- upvalues: u55 (ref), u56 (ref), GameAudio (ref), u46 (copy), u78 (ref)
        if u55 then
            return;
        end;

        u55 = p79;
        u56 = os.clock();
        GameAudio.Play("Click");
        u46(p79, p80);
        u78();
    end;

    local function doClose(p81: string?) -- Line: 311
        -- upvalues: u49 (ref), u48 (ref), u64 (ref), u65 (copy), ContextActionService (ref), u45 (copy), u46 (copy), GameAudio (ref), SelectedObject (copy), GuiService (ref), DialogMotion (ref), u66 (copy), ScreenGui (copy), u47 (copy), TextButton (copy)
        if u49 then
            return;
        end;

        u49 = true;
        u48 = false;
        u64 = false;
        u65:Disconnect();
        ContextActionService:UnbindAction("FishTrainingSink");

        if u45:GetAttribute("DialogOpen") == true then
            u45:SetAttribute("DialogOpen", nil);
        end;

        u46("Close", nil);
        GameAudio.Play("DialogClose");

        if SelectedObject and SelectedObject:IsDescendantOf(u45) then
            pcall(function() -- Line: 325
                -- upvalues: GuiService (ref), SelectedObject (ref)
                GuiService.SelectedObject = SelectedObject;
            end);
        else
            pcall(function() -- Line: 327
                -- upvalues: GuiService (ref)
                GuiService.SelectedObject = nil;
            end);
        end;

        local u82 = false;
        DialogMotion.Close(u66, {
            shade = TextButton
        }, function() -- Line: 331, Name: cleanup
            -- upvalues: u82 (ref), DialogMotion (ref), u66 (ref), ScreenGui (ref), u47 (ref)
            if u82 then
                return;
            end;

            u82 = true;
            DialogMotion.Stop(u66);

            if ScreenGui.Parent then
                ScreenGui:Destroy();
            end;

            u47();
        end);
    end;

    local function makeBtn(p83: userdata, p84: string, p85: string, p86, p87: number, p88: boolean?, p89: boolean?, p90: function) -- Line: 343
        -- upvalues: PetUiKit (ref), InventoryChrome (ref), ACCENT (ref), u60 (copy), u59 (copy)
        local v91, v92 = PetUiKit.Button(p83, p84, p85, p86, p87);
        v91.ZIndex = 6;
        v92.ZIndex = 7;
        v91.Selectable = not p89;

        if p88 then
            v91.ImageColor3 = InventoryChrome.ButtonColors.Primary;
        end;

        if p89 then
            v91.Active = false;
            v91.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
        else
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = ACCENT;
            UIStroke.Thickness = 3;
            UIStroke.Transparency = 1;
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke.Parent = v91;
            u60[v91] = UIStroke;
            table.insert(u59, v91);
        end;

        if not p89 then
            v91.Activated:Connect(p90);
        end;

        return v91, v92;
    end;

    local function renderStockStrip(p93: userdata, p94: number, p95: boolean) -- Line: 355
        -- upvalues: u50 (ref), WELL (ref), PetUiKit (ref), Color3_fromRGB_ret9 (ref), FishTrainingConfig (ref), Color3_fromRGB_ret (ref), makeIcon (ref), softText (ref), DIM (ref), WHITE (ref), SHORT (ref)
        local v96 = u50;

        if not (v96 and v96.stock) then
            return p94;
        end;

        local v97 = p95 and 50 or 56;
        local v98 = PetUiKit.Solid(p93, "LimitedStock", WELL or WELL);
        v98.ZIndex = 4;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = v98;
        v98.Position = UDim2.fromOffset(0, p94);
        v98.Size = UDim2.new(1, 0, 0, v97);
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3_fromRGB_ret9;
        UIStroke.Thickness = 1;
        UIStroke.Transparency = 0.55;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = v98;

        for i, v in ipairs(FishTrainingConfig.LIMITED_IDS) do
            local v99 = v96.stock[tostring(v)];
            local v100 = not v99 and 0 or v99.left;
            local v101;

            if v99 then
                v101 = v99.cap;
            else
                v101 = FishTrainingConfig.LIMITED_CAP;
            end;

            local v102 = not v99 and "Limited Item" or v99.name;
            local v103 = v100 <= 0;
            local v104 = PetUiKit.Solid(v98, "Lim_" .. v, Color3_fromRGB_ret);
            v104.ZIndex = 4;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, 4);
            UICorner2.Parent = v104;
            v104.Size = UDim2.new(0.5, -8, 1, -10);
            v104.Position = UDim2.new(i == 1 and 0 or 0.5, i == 1 and 6 or 2, 0, 5);
            makeIcon(v104, v, v97 - 18).Position = UDim2.fromOffset(6, 4);
            local v105;

            if v103 then
                v105 = DIM;
            else
                v105 = WHITE;
            end;

            local v106 = softText(v104, "Name", v102, v105, p95 and 12 or 13, true);
            v106.Position = UDim2.fromOffset(v97 - 6, 4);
            v106.Size = UDim2.new(1, -(v97 + 2), 0, 18);
            local v107;

            if v103 then
                v107 = "SOLD OUT (0/" .. v101 .. ")";
            else
                v107 = string.format("%d/%d left (Serial #%d-%d)", v100, v101, v101 - v100 + 1, v101);
            end;

            local v108;

            if v103 then
                v108 = SHORT;
            else
                v108 = Color3_fromRGB_ret9;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Stock";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = PetUiKit.FONT_BODY;
            TextLabel.Text = v107;
            TextLabel.TextColor3 = v108;
            TextLabel.TextSize = p95 and 11 or 12;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 6;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.Parent = v104;
            TextLabel.Position = UDim2.fromOffset(v97 - 6, 22);
            TextLabel.Size = UDim2.new(1, -(v97 + 2), 0, 16);
        end;

        return p94 + v97 + 8;
    end;

    local function renderBar(p109: userdata, p110: number, p111: string, p112: string, p113: number, p114, p115: boolean?) -- Line: 393
        -- upvalues: PetUiKit (ref), softText (ref), MUTED (ref), WHITE (ref), Color3_fromRGB_ret (ref)
        local v116 = PetUiKit.Blank(p109, "Bar_" .. p111);
        v116.Position = UDim2.fromOffset(0, p110);
        v116.Size = UDim2.new(1, 0, 0, 32);
        v116.ZIndex = 5;
        local v117 = softText(v116, "L", p111, MUTED, 12, true);
        v117.Position = UDim2.fromOffset(0, 0);
        v117.Size = UDim2.new(0.5, 0, 0, 16);
        local v118 = softText(v116, "V", p112, WHITE, 12, true, Enum.TextXAlignment.Right);
        v118.Position = UDim2.new(0.5, 0, 0, 0);
        v118.Size = UDim2.new(0.5, 0, 0, 16);
        local v119 = PetUiKit.Solid(v116, "Track", Color3_fromRGB_ret);
        v119.ZIndex = 4;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = v119;
        v119.Position = UDim2.fromOffset(0, 18);
        v119.Size = UDim2.new(1, 0, 0, 12);
        v119.ClipsDescendants = true;

        if p115 then
            local v120 = PetUiKit.Solid(v119, "DangerZone", Color3.fromRGB(92, 30, 38));
            v120.Position = UDim2.fromScale(0.7692307692307693, 0);
            v120.Size = UDim2.fromScale(0.23076923076923078, 1);
            v120.ZIndex = 4;
        end;

        local v121 = PetUiKit.Solid(v119, "Fill", p114);
        v121.Size = UDim2.fromScale(math.clamp(p113, 0, 1), 1);
        v121.ZIndex = 5;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 4);
        UICorner2.Parent = v121;

        if p115 then
            local v122 = PetUiKit.Solid(v119, "SafeTick", WHITE);
            v122.BackgroundTransparency = 0.25;
            v122.Position = UDim2.fromScale(0.7692307692307693, 0);
            v122.Size = UDim2.new(0, 2, 1, 0);
            v122.ZIndex = 6;
        end;

        return p110 + 36;
    end;

    local function renderDropRates(p123: userdata, p124: boolean) -- Line: 437
        -- upvalues: u50 (ref), FishTrainingConfig (ref), PetUiKit (ref), BUTTON (ref), GameAudio (ref), u52 (ref), u78 (ref), ACCENT (ref), u60 (copy), u59 (copy), u53 (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret7 (ref), MUTED (ref), Color3_fromRGB_ret14 (ref), Color3_fromRGB_ret3 (ref), CARD_FILL (ref), WELL (ref), makeIcon (ref), softText (ref), Color3_fromRGB_ret9 (ref), WHITE (ref), formatPercent (ref), SHORT (ref)
        local v125 = u50;
        local v126 = {};

        for _, v in ipairs(FishTrainingConfig.LIMITED_IDS) do
            local v127 = v125.stock and v125.stock[tostring(v)];
            v126[v] = not v127 and 0 or v127.minted;
        end;

        local v128 = PetUiKit.Blank(p123, "RateTabs");
        v128.Position = UDim2.fromOffset(0, 0);
        v128.Size = UDim2.new(1, 0, 0, 44);
        v128.ZIndex = 5;

        local function v129() -- Line: 450
            -- upvalues: GameAudio (ref), u52 (ref), u78 (ref)
            GameAudio.Play("TabSwitch");
            u52 = "main";
            u78();
        end;

        local v130, v131 = PetUiKit.Button(v128, "BackRates", "Back", BUTTON, 14);
        v130.ZIndex = 6;
        v131.ZIndex = 7;
        v130.Selectable = true;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = ACCENT;
        UIStroke.Thickness = 3;
        UIStroke.Transparency = 1;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = v130;
        u60[v130] = UIStroke;
        table.insert(u59, v130);
        v130.Activated:Connect(v129);
        v130.Size = UDim2.fromOffset(82, 40);
        v130.Position = UDim2.fromOffset(0, 2);
        local v132 = PetUiKit.Blank(v128, "Tabs");
        v132.Position = UDim2.fromOffset(90, 2);
        v132.Size = UDim2.new(1, -90, 0, 40);
        v132.ZIndex = 5;

        for i = 1, 4 do
            local v133;

            if u53 == i then
                v133 = Color3_fromRGB_ret8;
            else
                v133 = Color3_fromRGB_ret7;
            end;

            local function v134() -- Line: 466
                -- upvalues: GameAudio (ref), u53 (ref), i (copy), u78 (ref)
                GameAudio.Play("TabSwitch");
                u53 = i;
                u78();
            end;

            local v135, v136 = PetUiKit.Button(v132, "T" .. i, FishTrainingConfig.TIERS[i].short, v133, 14);
            v135.ZIndex = 6;
            v136.ZIndex = 7;
            v135.Selectable = true;
            local UIStroke2 = Instance.new("UIStroke");
            UIStroke2.Color = ACCENT;
            UIStroke2.Thickness = 3;
            UIStroke2.Transparency = 1;
            UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke2.Parent = v135;
            u60[v135] = UIStroke2;
            table.insert(u59, v135);
            v135.Activated:Connect(v134);
            v135.Size = UDim2.new(0.25, -4, 1, 0);
            v135.Position = UDim2.new((i - 1) * 0.25, 2, 0, 0);
            local _ = i;
        end;

        local string_format_ret = string.format("%s Lv.10 Claim (1x random roll, no Locks, Gems, or Lunarium):", FishTrainingConfig.TIERS[u53].name);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "RateHint";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = PetUiKit.FONT_BODY;
        TextLabel.Text = string_format_ret;
        TextLabel.TextColor3 = MUTED;
        TextLabel.TextSize = 13;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.Parent = p123;
        TextLabel.Position = UDim2.fromOffset(2, 48);
        TextLabel.Size = UDim2.new(1, -4, 0, 18);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "RatesList";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Position = UDim2.fromOffset(0, 70);
        ScrollingFrame.Size = UDim2.new(1, 0, 1, -70);
        ScrollingFrame.ScrollBarThickness = 6;
        ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret14;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
        ScrollingFrame.ZIndex = 4;
        ScrollingFrame.Parent = p123;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.Padding = UDim.new(0, 6);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = ScrollingFrame;
        local v137 = FishTrainingConfig.Odds(u53, v126);

        for i, v in ipairs(v137) do
            local v138;

            if v.isExclusive then
                v138 = Color3_fromRGB_ret3;
            else
                v138 = CARD_FILL;
            end;

            local v139 = PetUiKit.Solid(ScrollingFrame, "Rate_" .. i, v138 or WELL);
            v139.ZIndex = 4;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 6);
            UICorner.Parent = v139;
            v139.Size = UDim2.new(1, -8, 0, p124 and 62 or 52);
            v139.LayoutOrder = i;
            makeIcon(v139, v.iconId, 38).Position = UDim2.fromOffset(8, 7);
            local v140;

            if v.isExclusive then
                v140 = Color3_fromRGB_ret9;
            else
                v140 = WHITE;
            end;

            local v141 = softText(v139, "Title", v.label, v140, 14, true);
            v141.Position = UDim2.fromOffset(54, 6);
            v141.Size = UDim2.new(1, -138, 0, 18);
            local detail = v.detail;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Det";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = PetUiKit.FONT_BODY;
            TextLabel2.Text = detail;
            TextLabel2.TextColor3 = MUTED;
            TextLabel2.TextSize = 12;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 6;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.Parent = v139;
            TextLabel2.TextWrapped = true;
            TextLabel2.TextTruncate = Enum.TextTruncate.None;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.Position = UDim2.fromOffset(54, 25);
            TextLabel2.Size = UDim2.new(1, -138, 0, p124 and 32 or 22);
            local v142 = v.chance <= 0 and "SOLD OUT" or formatPercent(v.chance);
            local v143;

            if v.chance <= 0 then
                v143 = SHORT;
            elseif v.isExclusive then
                v143 = Color3_fromRGB_ret9;
            else
                v143 = ACCENT;
            end;

            local v144 = softText(v139, "Pct", v142, v143, 15, true, Enum.TextXAlignment.Right);
            v144.Position = UDim2.new(1, -84, 0, 14);
            v144.Size = UDim2.fromOffset(74, 24);
        end;
    end;

    local function renderReveal(p145: userdata) -- Line: 524
        -- upvalues: u57 (ref), u52 (ref), u78 (ref), Color3_fromRGB_ret3 (ref), WELL (ref), PetUiKit (ref), Color3_fromRGB_ret9 (ref), ACCENT (ref), GuiService (ref), TweenService (ref), softText (ref), MUTED (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret14 (ref), makeIcon (ref), WHITE (ref), GameAudio (ref), InventoryChrome (ref), u60 (copy), u59 (copy)
        local v146 = u57;

        if not v146 then
            u52 = "main";
            u78();

            return;
        end;

        local v147 = v146.isExclusive == true;
        local v148;

        if v147 then
            v148 = Color3_fromRGB_ret3;
        else
            v148 = WELL;
        end;

        local v149 = PetUiKit.Solid(p145, "RevealCard", v148 or WELL);
        v149.ZIndex = 4;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 8);
        UICorner.Parent = v149;
        v149.AnchorPoint = Vector2.new(0.5, 0.5);
        v149.Position = UDim2.fromScale(0.5, 0.5);
        v149.Size = UDim2.new(1, -24, 1, -16);
        local v150;

        if v147 then
            v150 = Color3_fromRGB_ret9;
        else
            v150 = ACCENT;
        end;

        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = v150;
        UIStroke.Thickness = 2;
        UIStroke.Transparency = 0.1;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = v149;
        local UIScale2 = Instance.new("UIScale");
        UIScale2.Scale = GuiService.ReducedMotionEnabled == true and 1 or 0.88;
        UIScale2.Parent = v149;

        if GuiService.ReducedMotionEnabled ~= true then
            TweenService:Create(UIScale2, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end;

        local v151 = not v147 and "LV.10 TRAINING COMPLETE" or string.format("LIMITED GLOBAL SERIAL #%d / %d", v146.serial or 1, v146.cap or 10);
        local v152;

        if v147 then
            v152 = Color3_fromRGB_ret9;
        else
            v152 = ACCENT;
        end;

        local v153 = softText(v149, "Header", v151, v152, 17, true, Enum.TextXAlignment.Center);
        v153.Position = UDim2.fromOffset(12, 16);
        v153.Size = UDim2.new(1, -24, 0, 24);
        local string_format_ret = string.format("Trained %s to Lv.10", (tostring(v146.trainedName or "Fish")));
        local Center = Enum.TextXAlignment.Center;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Sub";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = PetUiKit.FONT_BODY;
        TextLabel.Text = string_format_ret;
        TextLabel.TextColor3 = MUTED;
        TextLabel.TextSize = 13;
        TextLabel.TextXAlignment = Center or Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.Parent = v149;
        TextLabel.Position = UDim2.fromOffset(12, 42);
        TextLabel.Size = UDim2.new(1, -24, 0, 18);
        local v154 = PetUiKit.Solid(v149, "IconWell", Color3_fromRGB_ret);
        v154.ZIndex = 4;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 8);
        UICorner2.Parent = v154;
        v154.AnchorPoint = Vector2.new(0.5, 0);
        v154.Position = UDim2.new(0.5, 0, 0, 72);
        v154.Size = UDim2.fromOffset(96, 96);
        local v155;

        if v147 then
            v155 = Color3_fromRGB_ret9;
        else
            v155 = Color3_fromRGB_ret14;
        end;

        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = v155;
        UIStroke2.Thickness = 2;
        UIStroke2.Transparency = 0.25;
        UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke2.Parent = v154;
        local v156 = makeIcon(v154, v146.rewardId, 76);
        v156.AnchorPoint = Vector2.new(0.5, 0.5);
        v156.Position = UDim2.fromScale(0.5, 0.5);
        local v157 = softText(v149, "RewardName", ((v146.count or 1) <= 1 and "" or tostring(v146.count) .. "x ") .. tostring(v146.rewardName or "Reward"), WHITE, 20, true, Enum.TextXAlignment.Center);
        v157.Position = UDim2.fromOffset(16, 180);
        v157.Size = UDim2.new(1, -32, 0, 26);
        local v158 = ({
            exclusive = "Exclusive Morph-Flight Back (Global Limited, Never Restocked)",
            riding = "Riding Fish Mount",
            leash = "Fish Pet Leash",
            cosmetic = "Classic Fish Cosmetic / Decor",
            tackle = "Tackle Box Provider",
            bait = "Fishing Bait Pack"
        })[v146.category] or "Fish Training Reward";
        local v159;

        if v147 then
            v159 = Color3_fromRGB_ret9;
        else
            v159 = MUTED;
        end;

        local Center2 = Enum.TextXAlignment.Center;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Cat";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = PetUiKit.FONT_BODY;
        TextLabel2.Text = v158;
        TextLabel2.TextColor3 = v159;
        TextLabel2.TextSize = 13;
        TextLabel2.TextXAlignment = Center2 or Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 6;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.Parent = v149;
        TextLabel2.Position = UDim2.fromOffset(16, 208);
        TextLabel2.Size = UDim2.new(1, -32, 0, 20);

        local function v160() -- Line: 583
            -- upvalues: GameAudio (ref), u57 (ref), u52 (ref), u78 (ref)
            GameAudio.Play("DialogConfirm");
            u57 = nil;
            u52 = "main";
            u78();
        end;

        local v161, v162 = PetUiKit.Button(v149, "CollectBtn", "Collect & Continue", ACCENT, 16);
        v161.ZIndex = 6;
        v162.ZIndex = 7;
        v161.Selectable = true;
        v161.ImageColor3 = InventoryChrome.ButtonColors.Primary;
        local UIStroke3 = Instance.new("UIStroke");
        UIStroke3.Color = ACCENT;
        UIStroke3.Thickness = 3;
        UIStroke3.Transparency = 1;
        UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke3.Parent = v161;
        u60[v161] = UIStroke3;
        table.insert(u59, v161);
        v161.Activated:Connect(v160);
        v161.AnchorPoint = Vector2.new(0.5, 1);
        v161.Position = UDim2.new(0.5, 0, 1, -18);
        v161.Size = UDim2.fromOffset(220, 46);
    end;

    local function renderState1(p163: userdata, p164: boolean) -- Line: 595
        -- upvalues: u50 (ref), renderStockStrip (copy), u51 (ref), softText (ref), WHITE (ref), WELL (ref), PetUiKit (ref), MUTED (ref), Color3_fromRGB_ret14 (ref), Color3_fromRGB_ret2 (ref), CARD_FILL (ref), Color3_fromRGB_ret (ref), ACCENT (ref), makeIcon (ref), FishTrainingConfig (ref), DIM (ref), formatCommas (ref), SHORT (ref), UP (ref), u60 (copy), u59 (copy), GameAudio (ref), u78 (ref), u55 (ref), u56 (ref), u46 (copy), InventoryChrome (ref)
        local v165 = u50;
        local v166 = renderStockStrip(p163, 0, p164);
        local v167 = v165.perfectFish or {};
        local u168 = nil;

        for _, v in ipairs(v167) do
            if v.perfect and v.id == u51 then
                u168 = v;
                break;
            end;
        end;

        if not u168 then
            for _, v in ipairs(v167) do
                if v.perfect then
                    u168 = v;
                    u51 = v.id;
                    break;
                end;
            end;
        end;

        local v169 = softText(p163, "SelectHdr", "Select a max-weight Perfect fish to train (Lv.1 to Lv.10):", WHITE, 13, true);
        v169.Position = UDim2.fromOffset(2, v166);
        v169.Size = UDim2.new(1, -4, 0, 18);
        local v170 = v166 + 22;
        local v171 = PetUiKit.Solid(p163, "FishWell", WELL or WELL);
        v171.ZIndex = 4;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = v171;
        v171.Position = UDim2.fromOffset(0, v170);
        v171.Size = UDim2.new(1, 0, 1, -(v170 + 54 + 8));

        if #v167 == 0 then
            local v172 = softText(v171, "EmptyT", "No fish in your backpack yet", WHITE, 15, true, Enum.TextXAlignment.Center);
            v172.Position = UDim2.fromOffset(16, 36);
            v172.Size = UDim2.new(1, -32, 0, 22);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "EmptyB";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = PetUiKit.FONT_BODY;
            TextLabel.Text = "Equip a Fishing Rod and cast bait on water to catch a Perfect max-weight fish, then bring it back to this Training Port.";
            TextLabel.TextColor3 = MUTED;
            TextLabel.TextSize = 13;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 6;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.Parent = v171;
            TextLabel.TextWrapped = true;
            TextLabel.TextTruncate = Enum.TextTruncate.None;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.Position = UDim2.fromOffset(24, 66);
            TextLabel.Size = UDim2.new(1, -48, 0, 56);
        else
            local ScrollingFrame = Instance.new("ScrollingFrame");
            ScrollingFrame.Name = "FishScroll";
            ScrollingFrame.BackgroundTransparency = 1;
            ScrollingFrame.BorderSizePixel = 0;
            ScrollingFrame.Position = UDim2.fromOffset(6, 6);
            ScrollingFrame.Size = UDim2.new(1, -12, 1, -12);
            ScrollingFrame.ScrollBarThickness = 6;
            ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret14;
            ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
            ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
            ScrollingFrame.ZIndex = 5;
            ScrollingFrame.Parent = v171;
            local UIListLayout = Instance.new("UIListLayout");
            UIListLayout.Padding = UDim.new(0, 6);
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout.Parent = ScrollingFrame;

            for i, v in ipairs(v167) do
                local v173 = v.perfect and u51 == v.id;
                local ImageButton = Instance.new("ImageButton");
                ImageButton.Name = "Fish_" .. v.id;
                ImageButton.AutoButtonColor = false;
                local v174;

                if v173 then
                    v174 = Color3_fromRGB_ret2;
                elseif v.perfect then
                    v174 = CARD_FILL;
                else
                    v174 = Color3_fromRGB_ret;
                end;

                ImageButton.BackgroundColor3 = v174;
                ImageButton.BackgroundTransparency = 0;
                ImageButton.BorderSizePixel = 0;
                ImageButton.Image = "";
                ImageButton.Size = UDim2.new(1, -8, 0, 52);
                ImageButton.LayoutOrder = i;
                ImageButton.ZIndex = 5;
                ImageButton.Parent = ScrollingFrame;
                local UICorner2 = Instance.new("UICorner");
                UICorner2.CornerRadius = UDim.new(0, 6);
                UICorner2.Parent = ImageButton;

                if v173 then
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = ACCENT;
                    UIStroke.Thickness = 2;
                    UIStroke.Transparency = 0;
                    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    UIStroke.Parent = ImageButton;
                end;

                makeIcon(ImageButton, v.id, 38).Position = UDim2.fromOffset(8, 7);
                local v175 = FishTrainingConfig.TIERS[v.tier] or FishTrainingConfig.TIERS[1];
                local v176;

                if v.perfect then
                    v176 = WHITE;
                else
                    v176 = DIM;
                end;

                local v177 = softText(ImageButton, "Name", v.name, v176, 14, true);
                v177.Position = UDim2.fromOffset(54, 6);
                v177.Size = UDim2.new(1, -172, 0, 18);
                local v178;

                if v.perfect then
                    v178 = string.format("%d lb Perfect  |  %s XP to Lv.10", v.maxLb, (formatCommas(v.totalXp)));
                else
                    v178 = string.format("%d / %d lb (need Perfect max weight)", v.owned, v.maxLb);
                end;

                local v179;

                if v.perfect then
                    v179 = MUTED;
                else
                    v179 = SHORT;
                end;

                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "Sub";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.FontFace = PetUiKit.FONT_BODY;
                TextLabel.Text = v178;
                TextLabel.TextColor3 = v179;
                TextLabel.TextSize = 12;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel.ZIndex = 6;
                TextLabel.TextStrokeTransparency = 1;
                TextLabel.Parent = ImageButton;
                TextLabel.Position = UDim2.fromOffset(54, 26);
                TextLabel.Size = UDim2.new(1, -172, 0, 18);
                local v180 = PetUiKit.Solid(ImageButton, "Tier", Color3_fromRGB_ret);
                v180.ZIndex = 4;
                local UICorner3 = Instance.new("UICorner");
                UICorner3.CornerRadius = UDim.new(0, 4);
                UICorner3.Parent = v180;
                v180.Size = UDim2.fromOffset(42, 24);
                v180.Position = UDim2.new(1, -110, 0.5, -12);
                softText(v180, "T", v.tierShort, v175.color, 12, true, Enum.TextXAlignment.Center).Size = UDim2.fromScale(1, 1);
                local v181;

                if v173 then
                    v181 = ACCENT;
                elseif v.perfect then
                    v181 = UP;
                else
                    v181 = DIM;
                end;

                local v182 = softText(ImageButton, "St", v173 and "Selected" or (v.perfect and "Ready" or "Too light"), v181, 12, true, Enum.TextXAlignment.Right);
                v182.Position = UDim2.new(1, -66, 0.5, -9);
                v182.Size = UDim2.fromOffset(58, 18);

                if v.perfect then
                    ImageButton.Selectable = true;
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = ACCENT;
                    UIStroke.Thickness = 3;
                    UIStroke.Transparency = 1;
                    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    UIStroke.Parent = ImageButton;
                    u60[ImageButton] = UIStroke;
                    table.insert(u59, ImageButton);
                    ImageButton.Activated:Connect(function() -- Line: 701
                        -- upvalues: GameAudio (ref), u51 (ref), v (copy), u78 (ref)
                        GameAudio.Play("InventorySelect");
                        u51 = v.id;
                        u78();
                    end);
                else
                    ImageButton.Selectable = false;
                    ImageButton.Active = false;
                end;
            end;
        end;

        local v183 = PetUiKit.Blank(p163, "Footer");
        v183.Position = UDim2.new(0, 0, 1, -54);
        v183.Size = UDim2.new(1, 0, 0, 54);
        v183.ZIndex = 5;

        if not v165.canEdit then
            local Center = Enum.TextXAlignment.Center;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "RO";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = PetUiKit.FONT_BODY;
            TextLabel.Text = "View only (build access required to start training)";
            TextLabel.TextColor3 = MUTED;
            TextLabel.TextSize = 13;
            TextLabel.TextXAlignment = Center or Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 6;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.Parent = v183;
            TextLabel.Size = UDim2.fromScale(1, 1);

            return;
        end;

        local v184 = not u168 and "Catch a max-weight Perfect fish to begin" or string.format("Ready: %d lb %s (%s)", u168.maxLb, u168.name, u168.tierShort);
        local v185;

        if u168 then
            v185 = WHITE;
        else
            v185 = MUTED;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Sum";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = PetUiKit.FONT_BODY;
        TextLabel.Text = v184;
        TextLabel.TextColor3 = v185;
        TextLabel.TextSize = 13;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.Parent = v183;
        TextLabel.Position = UDim2.fromOffset(2, 0);
        TextLabel.Size = UDim2.new(1, -190, 1, 0);
        local v186 = u55 ~= nil or u168 == nil;

        local function v188() -- Line: 734
            -- upvalues: u168 (ref), u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
            if u168 then
                local v187 = {
                    speciesId = u168.id
                };

                if u55 then
                    return;
                end;

                u55 = "Insert";
                u56 = os.clock();
                GameAudio.Play("Click");
                u46("Insert", v187);
                u78();
            end;
        end;

        local v189, v190 = PetUiKit.Button(v183, "StartBtn", u55 == "Insert" and "..." or "Start Training", ACCENT, 15);
        v189.ZIndex = 6;
        v190.ZIndex = 7;
        v189.Selectable = not v186;
        v189.ImageColor3 = InventoryChrome.ButtonColors.Primary;

        if v186 then
            v189.Active = false;
            v189.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
        else
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = ACCENT;
            UIStroke.Thickness = 3;
            UIStroke.Transparency = 1;
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke.Parent = v189;
            u60[v189] = UIStroke;
            table.insert(u59, v189);
        end;

        if not v186 then
            v189.Activated:Connect(v188);
        end;

        v189.AnchorPoint = Vector2.new(1, 0.5);
        v189.Position = UDim2.new(1, 0, 0.5, 0);
        v189.Size = UDim2.fromOffset(180, 46);
    end;

    local function renderActiveFish(p191: userdata, p192: boolean) -- Line: 745
        -- upvalues: u50 (ref), FishTrainingConfig (ref), FLAGS (ref), u55 (ref), renderStockStrip (copy), Color3_fromRGB_ret3 (ref), PetUiKit (ref), WELL (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret (ref), softText (ref), makeIcon (ref), WHITE (ref), MUTED (ref), ACCENT (ref), u56 (ref), GameAudio (ref), u46 (copy), u78 (ref), InventoryChrome (ref), u60 (copy), u59 (copy), Color3_fromRGB_ret14 (ref), Color3_fromRGB_ret6 (ref), CARD_FILL (ref), renderBar (copy), formatCommas (ref), Color3_fromRGB_ret13 (ref), SHORT (ref), UP (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret5 (ref), u69 (ref), u58 (ref), formatClock (ref), u68 (ref), u52 (ref), BUTTON (ref), DIM (ref), Color3_fromRGB_ret4 (ref), GO (ref), u54 (ref), u70 (ref), u71 (ref)
        local v193 = u50;
        local fish = v193.fish;
        local v194 = v193.supplies or {};
        local v195 = fish.flags or 0;
        local v196 = fish.readyToClaim == true;
        local v197 = FishTrainingConfig.HasFlag(v195, FLAGS.DEAD);
        local v198 = fish.fightDead == true;
        local v199 = fish.permanentDead == true;
        local v200 = FishTrainingConfig.HasFlag(v195, FLAGS.SICK);
        local v201 = FishTrainingConfig.HasFlag(v195, FLAGS.INFECTED);
        local v202 = FishTrainingConfig.HasFlag(v195, FLAGS.DIRTY);
        local u203 = FishTrainingConfig.HasFlag(v195, FLAGS.STRESSED);
        local v204 = FishTrainingConfig.HasFlag(v195, FLAGS.FIGHTING);
        local u205 = FishTrainingConfig.HasFlag(v195, FLAGS.OVERFED);
        local u206 = u55 ~= nil;

        if v196 then
            local v207 = renderStockStrip(p191, 0, p192);
            local v208 = PetUiKit.Solid(p191, "ReadyWell", Color3_fromRGB_ret3 or WELL);
            v208.ZIndex = 4;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 8);
            UICorner.Parent = v208;
            v208.Position = UDim2.fromOffset(0, v207);
            v208.Size = UDim2.new(1, 0, 1, -(v207 + 62));
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret9;
            UIStroke.Thickness = 2;
            UIStroke.Transparency = 0.15;
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke.Parent = v208;
            local v209 = PetUiKit.Solid(v208, "MaxBadge", Color3_fromRGB_ret);
            v209.ZIndex = 4;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, 4);
            UICorner2.Parent = v209;
            v209.AnchorPoint = Vector2.new(0.5, 0);
            v209.Position = UDim2.new(0.5, 0, 0, 14);
            v209.Size = UDim2.fromOffset(196, 24);
            softText(v209, "B", "MAX LEVEL (Lv.10 / 10)", Color3_fromRGB_ret9, 13, true, Enum.TextXAlignment.Center).Size = UDim2.fromScale(1, 1);
            local v210 = PetUiKit.Solid(v208, "SpBox", Color3_fromRGB_ret);
            v210.ZIndex = 4;
            local UICorner3 = Instance.new("UICorner");
            UICorner3.CornerRadius = UDim.new(0, 8);
            UICorner3.Parent = v210;
            v210.AnchorPoint = Vector2.new(0.5, 0);
            v210.Position = UDim2.new(0.5, 0, 0, 48);
            v210.Size = UDim2.fromOffset(88, 88);
            local v211 = makeIcon(v210, fish.id, 72);
            v211.AnchorPoint = Vector2.new(0.5, 0.5);
            v211.Position = UDim2.fromScale(0.5, 0.5);
            local v212 = softText(v208, "Name", string.format("%d lb %s (%s)", fish.lb, fish.name, fish.tierShort), WHITE, 17, true, Enum.TextXAlignment.Center);
            v212.Position = UDim2.fromOffset(12, 144);
            v212.Size = UDim2.new(1, -24, 0, 22);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Note";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = PetUiKit.FONT_BODY;
            TextLabel.Text = "Your fish finished full training! Claim 1 random reward from this tier\'s pool (Riding Fish, Pet Leash, Classic Cosmetic, Tackle Box, Bait, or a rare Global Limited Serial #1 to #10).";
            TextLabel.TextColor3 = MUTED;
            TextLabel.TextSize = 13;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 6;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.Parent = v208;
            TextLabel.TextWrapped = true;
            TextLabel.TextTruncate = Enum.TextTruncate.None;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.Position = UDim2.fromOffset(20, 172);
            TextLabel.Size = UDim2.new(1, -40, 0, 54);

            if v193.canEdit then
                local function v213() -- Line: 799
                    -- upvalues: u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
                    if u55 then
                        return;
                    end;

                    u55 = "Claim";
                    u56 = os.clock();
                    GameAudio.Play("Click");
                    u46("Claim", nil);
                    u78();
                end;

                local v214, v215 = PetUiKit.Button(p191, "ClaimBtn", u55 == "Claim" and "Claiming..." or "Claim Reward", ACCENT, 16);
                v214.ZIndex = 6;
                v215.ZIndex = 7;
                v214.Selectable = not u206;
                v214.ImageColor3 = InventoryChrome.ButtonColors.Primary;

                if u206 then
                    v214.Active = false;
                    v214.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                else
                    local UIStroke2 = Instance.new("UIStroke");
                    UIStroke2.Color = ACCENT;
                    UIStroke2.Thickness = 3;
                    UIStroke2.Transparency = 1;
                    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    UIStroke2.Parent = v214;
                    u60[v214] = UIStroke2;
                    table.insert(u59, v214);
                end;

                if not u206 then
                    v214.Activated:Connect(v213);
                end;

                v214.AnchorPoint = Vector2.new(0.5, 1);
                v214.Position = UDim2.new(0.5, 0, 1, -4);
                v214.Size = UDim2.fromOffset(240, 48);

                return;
            end;

            local Center = Enum.TextXAlignment.Center;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "RO";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = PetUiKit.FONT_BODY;
            TextLabel2.Text = "View only (build access required to claim)";
            TextLabel2.TextColor3 = MUTED;
            TextLabel2.TextSize = 13;
            TextLabel2.TextXAlignment = Center or Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 6;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.Parent = p191;
            TextLabel2.Position = UDim2.new(0, 0, 1, -40);
            TextLabel2.Size = UDim2.new(1, 0, 0, 36);

            return;
        end;

        local v216;

        if p192 then
            v216 = Instance.new("ScrollingFrame");
            v216.Name = "PortraitScroll";
            v216.BackgroundTransparency = 1;
            v216.BorderSizePixel = 0;
            v216.Size = UDim2.fromScale(1, 1);
            v216.ScrollBarThickness = 5;
            v216.ScrollBarImageColor3 = Color3_fromRGB_ret14;
            v216.AutomaticCanvasSize = Enum.AutomaticSize.Y;
            v216.CanvasSize = UDim2.fromOffset(0, 0);
            v216.ZIndex = 4;
            v216.Parent = p191;
        else
            v216 = p191;
        end;

        local v217 = p192 and 372 or 366;
        local v218 = p192 and 0 or v217 + 10;
        local v219 = PetUiKit.Solid(v216, "SpecimenWell", WELL or WELL);
        v219.ZIndex = 4;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = v219;
        v219.Position = UDim2.fromOffset(0, 0);
        local v220;

        if p192 then
            v220 = UDim2.new(1, -8, 0, 316);
        else
            v220 = UDim2.new(0, v217, 1, 0);
        end;

        v219.Size = v220;
        local v221 = PetUiKit.Solid(v219, "HeadBox", Color3_fromRGB_ret);
        v221.ZIndex = 4;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 6);
        UICorner2.Parent = v221;
        v221.Position = UDim2.fromOffset(8, 8);
        v221.Size = UDim2.new(1, -16, 0, 74);
        local math_round_ret = math.round(46 + (fish.level - 1) / 9 * 16);
        local v222 = makeIcon(v221, fish.id, math_round_ret);
        v222.AnchorPoint = Vector2.new(0.5, 0.5);
        v222.Position = UDim2.fromOffset(38, 37);
        local v223 = FishTrainingConfig.TIERS[fish.tier] or FishTrainingConfig.TIERS[1];
        local v224 = softText(v221, "SpName", fish.name, WHITE, 15, true);
        v224.Position = UDim2.fromOffset(76, 10);
        v224.Size = UDim2.new(1, -152, 0, 20);
        local string_format_ret = string.format("%d lb Perfect  |  %s", fish.lb, fish.tierName);
        local color = v223.color;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "SpMeta";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = PetUiKit.FONT_BODY;
        TextLabel.Text = string_format_ret;
        TextLabel.TextColor3 = color;
        TextLabel.TextSize = 12;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.Parent = v221;
        TextLabel.Position = UDim2.fromOffset(76, 32);
        TextLabel.Size = UDim2.new(1, -152, 0, 18);
        local v225;

        if v197 then
            v225 = Color3_fromRGB_ret6;
        else
            v225 = CARD_FILL;
        end;

        local v226 = PetUiKit.Solid(v221, "LvPill", v225 or WELL);
        v226.ZIndex = 4;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 4);
        UICorner3.Parent = v226;
        v226.AnchorPoint = Vector2.new(1, 0.5);
        v226.Position = UDim2.new(1, -8, 0.5, 0);
        v226.Size = UDim2.fromOffset(68, 34);
        softText(v226, "Lv", string.format("Lv.%d/%d", fish.level, fish.maxLevel), WHITE, 14, true, Enum.TextXAlignment.Center).Size = UDim2.fromScale(1, 1);
        local v227 = PetUiKit.Blank(v219, "Bars");
        v227.Position = UDim2.fromOffset(10, 88);
        v227.Size = UDim2.new(1, -20, 0, 128);
        v227.ZIndex = 5;
        local v228 = fish.need <= 0 and 1 or fish.xp / fish.need;
        local v229 = renderBar(v227, 0, "Training XP", string.format("%s / %s XP", formatCommas(fish.xp), (formatCommas(fish.need))), v228, ACCENT, false);
        local v230;

        if u205 then
            v230 = Color3_fromRGB_ret13;
        elseif fish.fullness <= FishTrainingConfig.STARVING_THRESHOLD then
            v230 = SHORT;
        elseif fish.fullness <= FishTrainingConfig.HUNGRY_THRESHOLD then
            v230 = Color3_fromRGB_ret9;
        else
            v230 = UP;
        end;

        local v231;

        if u205 then
            v231 = string.format("%d / 100 (OVERFED!)", fish.fullness);
        else
            v231 = string.format("%d / 100", fish.fullness);
        end;

        local v232 = renderBar(v227, v229, "Fullness", v231, fish.fullness / FishTrainingConfig.MAX_FULLNESS, v230, true);
        local v233 = PetUiKit.Blank(v227, "SubBars");
        v233.Position = UDim2.fromOffset(0, v232);
        v233.Size = UDim2.new(1, 0, 0, 34);
        v233.ZIndex = 5;
        local v234 = PetUiKit.Blank(v233, "WHalf");
        v234.Size = UDim2.new(0.5, -5, 1, 0);
        local v235;

        if v202 then
            v235 = Color3_fromRGB_ret9;
        else
            v235 = Color3_fromRGB_ret12;
        end;

        renderBar(v234, 0, "Water", fish.cleanliness .. "%", fish.cleanliness / 100, v235, false);
        local v236 = PetUiKit.Blank(v233, "HHalf");
        v236.Position = UDim2.new(0.5, 5, 0, 0);
        v236.Size = UDim2.new(0.5, -5, 1, 0);
        local v237;

        if fish.health <= 30 then
            v237 = Color3_fromRGB_ret13;
        else
            v237 = UP;
        end;

        renderBar(v236, 0, "Health", fish.health .. "%", fish.health / 100, v237, false);
        local v238 = PetUiKit.Solid(v219, "CondBox", Color3_fromRGB_ret);
        v238.ZIndex = 4;
        local UICorner4 = Instance.new("UICorner");
        UICorner4.CornerRadius = UDim.new(0, 6);
        UICorner4.Parent = v238;
        v238.Position = UDim2.fromOffset(8, 206);
        v238.Size = UDim2.new(1, -16, 1, -214);
        local v239 = {};

        for _, v in ipairs(FishTrainingConfig.FLAG_ORDER) do
            if FishTrainingConfig.HasFlag(v195, v.bit) and (v.bit ~= FLAGS.DEAD or not v198) then
                table.insert(v239, v);
            end;
        end;

        if #v239 == 0 then
            local v240 = softText(v238, "Healthy", "Status: Healthy and ready to train", UP, 13, true);
            v240.Position = UDim2.fromOffset(10, 10);
            v240.Size = UDim2.new(1, -20, 0, 18);
            local v241;

            if v193.tank and v193.tank.shared then
                v241 = string.format("Shared tank (%d other port%s): watch for fighting!", v193.tank.otherPorts, v193.tank.otherPorts == 1 and "" or "s");
            else
                v241 = not (v193.tank and v193.tank.cramped) and "Tank conditions look good. Keep feeding to reach Lv.10!" or string.format("Small tank (%d tiles): expand to 4+ Fish Tanks to avoid Stress.", v193.tank.tiles);
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Hint";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = PetUiKit.FONT_BODY;
            TextLabel2.Text = v241;
            TextLabel2.TextColor3 = MUTED;
            TextLabel2.TextSize = 12;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 6;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.Parent = v238;
            TextLabel2.TextWrapped = true;
            TextLabel2.TextTruncate = Enum.TextTruncate.None;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.Position = UDim2.fromOffset(10, 32);
            TextLabel2.Size = UDim2.new(1, -20, 1, -38);
        else
            local v242 = PetUiKit.Blank(v238, "Chips");
            v242.Position = UDim2.fromOffset(8, 8);
            v242.Size = UDim2.new(1, -16, 0, 26);
            v242.ZIndex = 5;
            local UIListLayout = Instance.new("UIListLayout");
            UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
            UIListLayout.Padding = UDim.new(0, 5);
            UIListLayout.Parent = v242;

            for i = 1, math.min(3, #v239) do
                local v243 = v239[i];
                local v244;

                if v243.severity == "fatal" then
                    v244 = Color3_fromRGB_ret6;
                elseif v243.severity == "danger" then
                    v244 = Color3.fromRGB(154, 48, 56);
                else
                    v244 = Color3_fromRGB_ret5;
                end;

                local v245 = PetUiKit.Solid(v242, "Chip_" .. v243.key, v244);
                v245.Size = UDim2.fromOffset(math.clamp(#v243.label * 7 + 16, 62, 124), 24);
                v245.ZIndex = 6;
                local UICorner5 = Instance.new("UICorner");
                UICorner5.CornerRadius = UDim.new(0, 4);
                UICorner5.Parent = v245;
                softText(v245, "T", v243.label, WHITE, 11, true, Enum.TextXAlignment.Center).Size = UDim2.fromScale(1, 1);
                local _ = i;
            end;

            local v246 = v239[1];
            local hint = v246.hint;

            if v197 and not v198 then
                if v199 then
                    hint = "The 3-hour revive window expired. This fish is permanently dead and can only be released.";
                else
                    u69 = fish.reviveUntil or 0;
                    local v247 = os.time() + u58;
                    local v248 = u69 - math.floor(v247);
                    local math_max_ret = math.max(0, v248);
                    hint = string.format("Revive window: %s remaining. Use Fish Reviver before time runs out!", formatClock(math_max_ret));
                end;
            elseif v201 then
                hint = string.format("Infected (doses %d/2). %s", fish.infDoses or 0, v202 and "Clean tank first (Water Bucket), then apply medicine." or "Apply Fish Medicine (2 doses) or Surgical Antibiotics.");
            elseif v204 then
                hint = string.format("Fighting in shared tank (danger %d/%d)! Press Calm now or move port to a separate tank.", fish.fightTicks or 0, fish.fightMaxTicks or 6);
            end;

            local v249;

            if v246.severity == "warn" then
                v249 = Color3_fromRGB_ret9;
            else
                v249 = SHORT;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "PrimaryHint";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = PetUiKit.FONT_BODY;
            TextLabel2.Text = hint;
            TextLabel2.TextColor3 = v249;
            TextLabel2.TextSize = 12;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 6;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.Parent = v238;
            TextLabel2.TextWrapped = true;
            TextLabel2.TextTruncate = Enum.TextTruncate.None;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.Position = UDim2.fromOffset(10, 38);
            TextLabel2.Size = UDim2.new(1, -20, 1, -44);

            if v197 and not (v198 or v199) then
                u68 = TextLabel2;
            end;
        end;

        local v250 = PetUiKit.Solid(v216, "CareWell", WELL or WELL);
        v250.ZIndex = 4;
        local UICorner5 = Instance.new("UICorner");
        UICorner5.CornerRadius = UDim.new(0, 6);
        UICorner5.Parent = v250;

        if p192 then
            v250.Position = UDim2.fromOffset(0, 326);
            v250.Size = UDim2.new(1, -8, 0, 310);
        else
            v250.Position = UDim2.fromOffset(v218, 0);
            v250.Size = UDim2.new(1, -v218, 1, 0);
        end;

        if not v193.canEdit then
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "RO";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = PetUiKit.FONT_BODY;
            TextLabel2.Text = "View only: build access is required to feed, heal, clean, calm, revive, or release this fish.";
            TextLabel2.TextColor3 = MUTED;
            TextLabel2.TextSize = 13;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 6;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.Parent = v250;
            TextLabel2.TextWrapped = true;
            TextLabel2.TextTruncate = Enum.TextTruncate.None;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel2.Position = UDim2.fromOffset(14, 18);
            TextLabel2.Size = UDim2.new(1, -28, 0, 80);

            return;
        end;

        if u52 ~= "feed" then
            local v251 = softText(v250, "CareT", "Care Actions", WHITE, 14, true);
            v251.Position = UDim2.fromOffset(10, 8);
            v251.Size = UDim2.new(1, -20, 0, 18);
            local v252 = PetUiKit.Blank(v250, "Deck");
            v252.Position = UDim2.fromOffset(10, 32);
            v252.Size = UDim2.new(1, -20, 1, -40);
            v252.ZIndex = 5;
            local v253 = 0;

            if v197 then
                local v254 = not v199 and (v194.reviver or 0) > 0;
                local v255 = u55 == "Revive" and "..." or (v198 and "Cannot Revive (Fight Death)" or (v199 and "Revive Expired (3h Limit)" or string.format("Revive Fish (Reviver x%d)", v194.reviver or 0)));
                local v256;

                if v254 then
                    v256 = ACCENT;
                else
                    v256 = BUTTON;
                end;

                local v257 = u206 or not v254;

                local function v258() -- Line: 1077
                    -- upvalues: u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
                    if u55 then
                        return;
                    end;

                    u55 = "Revive";
                    u56 = os.clock();
                    GameAudio.Play("Click");
                    u46("Revive", nil);
                    u78();
                end;

                local v259, v260 = PetUiKit.Button(v252, "ReviveBtn", v255, v256, 14);
                v259.ZIndex = 6;
                v260.ZIndex = 7;
                v259.Selectable = not v257;

                if v254 then
                    v259.ImageColor3 = InventoryChrome.ButtonColors.Primary;
                end;

                if v257 then
                    v259.Active = false;
                    v259.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                else
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = ACCENT;
                    UIStroke.Thickness = 3;
                    UIStroke.Transparency = 1;
                    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    UIStroke.Parent = v259;
                    u60[v259] = UIStroke;
                    table.insert(u59, v259);
                end;

                if not v257 then
                    v259.Activated:Connect(v258);
                end;

                v259.Position = UDim2.fromOffset(0, v253);
                v259.Size = UDim2.new(1, 0, 0, 48);
                local _ = v253 + 56;
            else
                local v261 = u205 and "Feed (Overfed Warning!)" or string.format("Feed Fish  (Flakes %d | Chunk %d)", v194.flakes or 0, v194.chunks or 0);
                local v262;

                if u205 then
                    v262 = Color3_fromRGB_ret5;
                else
                    v262 = GO;
                end;

                local function v263() -- Line: 1087
                    -- upvalues: GameAudio (ref), u52 (ref), u54 (ref), u78 (ref)
                    GameAudio.Play("TabSwitch");
                    u52 = "feed";
                    u54 = false;
                    u78();
                end;

                local v264, v265 = PetUiKit.Button(v252, "FeedBtn", v261, v262, 14);
                v264.ZIndex = 6;
                v265.ZIndex = 7;
                v264.Selectable = not u206;

                if u206 then
                    v264.Active = false;
                    v264.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                else
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = ACCENT;
                    UIStroke.Thickness = 3;
                    UIStroke.Transparency = 1;
                    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    UIStroke.Parent = v264;
                    u60[v264] = UIStroke;
                    table.insert(u59, v264);
                end;

                if not u206 then
                    v264.Activated:Connect(v263);
                end;

                v264.Position = UDim2.fromOffset(0, v253);
                v264.Size = UDim2.new(1, 0, 0, 46);
                local v266 = v253 + 52;
                local v267 = v200 or v201;
                local v268 = v194.medicine or 0;
                local v269 = v194.antibiotics or 0;

                if v267 then
                    if v268 > 0 then
                        v267 = not (v201 and v202);
                    else
                        v267 = false;
                    end;
                end;

                local v270;

                if u55 == "Heal" then
                    v270 = "...";
                elseif v201 and v202 then
                    v270 = "Clean Tank First!";
                elseif v201 then
                    v270 = string.format("Heal %d/2 (Med x%d)", fish.infDoses or 0, v268);
                else
                    v270 = string.format("Heal (Med x%d)", v268);
                end;

                if v201 and (v269 > 0 and not v202) then
                    local v271;

                    if v267 then
                        v271 = Color3_fromRGB_ret4;
                    else
                        v271 = BUTTON;
                    end;

                    local v272 = u206 or not v267;

                    local function v274() -- Line: 1108
                        -- upvalues: u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
                        local v273 = {
                            useAntibiotics = false
                        };

                        if u55 then
                            return;
                        end;

                        u55 = "Heal";
                        u56 = os.clock();
                        GameAudio.Play("Click");
                        u46("Heal", v273);
                        u78();
                    end;

                    local v275, v276 = PetUiKit.Button(v252, "HealBtn", v270, v271, 12);
                    v275.ZIndex = 6;
                    v276.ZIndex = 7;
                    v275.Selectable = not v272;

                    if v272 then
                        v275.Active = false;
                        v275.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                    else
                        local UIStroke = Instance.new("UIStroke");
                        UIStroke.Color = ACCENT;
                        UIStroke.Thickness = 3;
                        UIStroke.Transparency = 1;
                        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                        UIStroke.Parent = v275;
                        u60[v275] = UIStroke;
                        table.insert(u59, v275);
                    end;

                    if not v272 then
                        v275.Activated:Connect(v274);
                    end;

                    v275.Position = UDim2.fromOffset(0, v266);
                    v275.Size = UDim2.new(0.54, -3, 0, 46);
                    local string_format_ret2 = string.format("Antibiotics (%d)", v269);

                    local function v278() -- Line: 1114
                        -- upvalues: u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
                        local v277 = {
                            useAntibiotics = true
                        };

                        if u55 then
                            return;
                        end;

                        u55 = "Heal";
                        u56 = os.clock();
                        GameAudio.Play("Click");
                        u46("Heal", v277);
                        u78();
                    end;

                    local v279, v280 = PetUiKit.Button(v252, "AbxBtn", string_format_ret2, Color3_fromRGB_ret4, 12);
                    v279.ZIndex = 6;
                    v280.ZIndex = 7;
                    v279.Selectable = not u206;

                    if u206 then
                        v279.Active = false;
                        v279.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                    else
                        local UIStroke = Instance.new("UIStroke");
                        UIStroke.Color = ACCENT;
                        UIStroke.Thickness = 3;
                        UIStroke.Transparency = 1;
                        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                        UIStroke.Parent = v279;
                        u60[v279] = UIStroke;
                        table.insert(u59, v279);
                    end;

                    if not u206 then
                        v279.Activated:Connect(v278);
                    end;

                    v279.Position = UDim2.new(0.54, 3, 0, v266);
                    v279.Size = UDim2.new(0.46, -3, 0, 46);
                else
                    local v281;

                    if v267 then
                        v281 = Color3_fromRGB_ret4;
                    else
                        v281 = BUTTON;
                    end;

                    local v282 = u206 or not v267;

                    local function v284() -- Line: 1120
                        -- upvalues: u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
                        local v283 = {
                            useAntibiotics = false
                        };

                        if u55 then
                            return;
                        end;

                        u55 = "Heal";
                        u56 = os.clock();
                        GameAudio.Play("Click");
                        u46("Heal", v283);
                        u78();
                    end;

                    local v285, v286 = PetUiKit.Button(v252, "HealBtn", v270, v281, 13);
                    v285.ZIndex = 6;
                    v286.ZIndex = 7;
                    v285.Selectable = not v282;

                    if v282 then
                        v285.Active = false;
                        v285.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                    else
                        local UIStroke = Instance.new("UIStroke");
                        UIStroke.Color = ACCENT;
                        UIStroke.Thickness = 3;
                        UIStroke.Transparency = 1;
                        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                        UIStroke.Parent = v285;
                        u60[v285] = UIStroke;
                        table.insert(u59, v285);
                    end;

                    if not v282 then
                        v285.Activated:Connect(v284);
                    end;

                    v285.Position = UDim2.fromOffset(0, v266);
                    v285.Size = UDim2.new(1, 0, 0, 46);
                end;

                local v287 = v266 + 52;
                local v288 = v194.bucket or 0;
                local v289;

                if v288 > 0 then
                    v289 = v202 or fish.cleanliness < 95;
                else
                    v289 = false;
                end;

                local v290 = u55 == "Clean" and "..." or string.format("Clean (x%d)", v288);
                local v291;

                if v202 and v289 then
                    v291 = GO;
                else
                    v291 = BUTTON;
                end;

                local v292 = u206 or not v289;

                local function v293() -- Line: 1133
                    -- upvalues: u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
                    if u55 then
                        return;
                    end;

                    u55 = "Clean";
                    u56 = os.clock();
                    GameAudio.Play("Click");
                    u46("Clean", nil);
                    u78();
                end;

                local v294, v295 = PetUiKit.Button(v252, "CleanBtn", v290, v291, 13);
                v294.ZIndex = 6;
                v295.ZIndex = 7;
                v294.Selectable = not v292;

                if v292 then
                    v294.Active = false;
                    v294.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                else
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = ACCENT;
                    UIStroke.Thickness = 3;
                    UIStroke.Transparency = 1;
                    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    UIStroke.Parent = v294;
                    u60[v294] = UIStroke;
                    table.insert(u59, v294);
                end;

                if not v292 then
                    v294.Activated:Connect(v293);
                end;

                v294.Position = UDim2.fromOffset(0, v287);
                v294.Size = UDim2.new(0.5, -4, 0, 46);
                local math_max_ret = math.max(0, fish.calmLeft or 0);
                local v296 = (u203 or v204) and math_max_ret <= 0;
                local v297;

                if u55 == "Calm" then
                    v297 = "...";
                elseif math_max_ret > 0 then
                    local math_floor_ret = math.floor(math_max_ret);
                    local math_max_ret2 = math.max(0, math_floor_ret);
                    local v298 = math_max_ret2 // 3600;
                    local v299 = math_max_ret2 % 3600 // 60;
                    local v300 = math_max_ret2 % 60;
                    local v301;

                    if v298 > 0 then
                        v301 = string.format("%d:%02d:%02d", v298, v299, v300);
                    else
                        v301 = string.format("%d:%02d", v299, v300);
                    end;

                    v297 = "Calm (" .. v301 .. ")";
                else
                    v297 = v204 and "Separate!" or "Calm";
                end;

                local v302;

                if v296 then
                    v302 = Color3_fromRGB_ret5;
                else
                    v302 = BUTTON;
                end;

                local v303 = u206 or not v296;

                local function v304() -- Line: 1147
                    -- upvalues: u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
                    if u55 then
                        return;
                    end;

                    u55 = "Calm";
                    u56 = os.clock();
                    GameAudio.Play("Click");
                    u46("Calm", nil);
                    u78();
                end;

                local v305, v306 = PetUiKit.Button(v252, "CalmBtn", v297, v302, 13);
                v305.ZIndex = 6;
                v306.ZIndex = 7;
                v305.Selectable = not v303;

                if v303 then
                    v305.Active = false;
                    v305.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                else
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = ACCENT;
                    UIStroke.Thickness = 3;
                    UIStroke.Transparency = 1;
                    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    UIStroke.Parent = v305;
                    u60[v305] = UIStroke;
                    table.insert(u59, v305);
                end;

                if not v303 then
                    v305.Activated:Connect(v304);
                end;

                v305.Position = UDim2.new(0.5, 4, 0, v287);
                v305.Size = UDim2.new(0.5, -4, 0, 46);

                if math_max_ret > 0 then
                    u70 = v306;
                    local v307 = os.time() + u58;
                    u71 = math.floor(v307) + math_max_ret;
                end;

                local _ = v287 + 52;
            end;

            if not u54 then
                local function v308() -- Line: 1181
                    -- upvalues: GameAudio (ref), u54 (ref), u78 (ref)
                    GameAudio.Play("Click");
                    u54 = true;
                    u78();
                end;

                local v309, v310 = PetUiKit.Button(v252, "ReleaseBtn", "Release Fish", Color3_fromRGB_ret6, 13);
                v309.ZIndex = 6;
                v310.ZIndex = 7;
                v309.Selectable = not u206;

                if u206 then
                    v309.Active = false;
                    v309.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                else
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = ACCENT;
                    UIStroke.Thickness = 3;
                    UIStroke.Transparency = 1;
                    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    UIStroke.Parent = v309;
                    u60[v309] = UIStroke;
                    table.insert(u59, v309);
                end;

                if not u206 then
                    v309.Activated:Connect(v308);
                end;

                v309.Position = UDim2.new(0, 0, 1, -44);
                v309.Size = UDim2.new(1, 0, 0, 44);

                return;
            end;

            local v311 = softText(v252, "RelWarn", "Permanently release this fish? (No refund)", SHORT, 12, true);
            v311.Position = UDim2.new(0, 0, 1, -66);
            v311.Size = UDim2.new(1, 0, 0, 18);

            local function v312() -- Line: 1166
                -- upvalues: u54 (ref), u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
                u54 = false;

                if u55 then
                    return;
                end;

                u55 = "Release";
                u56 = os.clock();
                GameAudio.Play("Click");
                u46("Release", nil);
                u78();
            end;

            local v313, v314 = PetUiKit.Button(v252, "RelYes", u55 == "Release" and "..." or "Confirm Release", Color3_fromRGB_ret6, 13);
            v313.ZIndex = 6;
            v314.ZIndex = 7;
            v313.Selectable = not u206;

            if u206 then
                v313.Active = false;
                v313.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            else
                local UIStroke = Instance.new("UIStroke");
                UIStroke.Color = ACCENT;
                UIStroke.Thickness = 3;
                UIStroke.Transparency = 1;
                UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                UIStroke.Parent = v313;
                u60[v313] = UIStroke;
                table.insert(u59, v313);
            end;

            if not u206 then
                v313.Activated:Connect(v312);
            end;

            v313.Position = UDim2.new(0, 0, 1, -44);
            v313.Size = UDim2.new(0.56, -4, 0, 44);

            local function v315() -- Line: 1173
                -- upvalues: GameAudio (ref), u54 (ref), u78 (ref)
                GameAudio.Play("DialogCancel");
                u54 = false;
                u78();
            end;

            local v316, v317 = PetUiKit.Button(v252, "RelNo", "Cancel", BUTTON, 13);
            v316.ZIndex = 6;
            v317.ZIndex = 7;
            v316.Selectable = not u206;

            if u206 then
                v316.Active = false;
                v316.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            else
                local UIStroke = Instance.new("UIStroke");
                UIStroke.Color = ACCENT;
                UIStroke.Thickness = 3;
                UIStroke.Transparency = 1;
                UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                UIStroke.Parent = v316;
                u60[v316] = UIStroke;
                table.insert(u59, v316);
            end;

            if not u206 then
                v316.Activated:Connect(v315);
            end;

            v316.Position = UDim2.new(0.56, 4, 1, -44);
            v316.Size = UDim2.new(0.44, -4, 0, 44);

            return;
        end;

        local v318 = PetUiKit.Blank(v250, "FeedHdr");
        v318.Position = UDim2.fromOffset(8, 8);
        v318.Size = UDim2.new(1, -16, 0, 40);
        v318.ZIndex = 5;

        local function v319() -- Line: 992
            -- upvalues: GameAudio (ref), u52 (ref), u78 (ref)
            GameAudio.Play("TabSwitch");
            u52 = "main";
            u78();
        end;

        local v320, v321 = PetUiKit.Button(v318, "BackFeed", "Back", BUTTON, 13);
        v320.ZIndex = 6;
        v321.ZIndex = 7;
        v320.Selectable = true;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = ACCENT;
        UIStroke.Thickness = 3;
        UIStroke.Transparency = 1;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = v320;
        u60[v320] = UIStroke;
        table.insert(u59, v320);
        v320.Activated:Connect(v319);
        v320.Size = UDim2.fromOffset(72, 38);
        local v322;

        if u205 then
            v322 = SHORT;
        else
            v322 = WHITE;
        end;

        local v323 = softText(v318, "FT", u205 and "WARNING: Fish is Overfed!" or "Choose Food", v322, 14, true);
        v323.Position = UDim2.fromOffset(80, 0);
        v323.Size = UDim2.new(1, -80, 1, 0);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "FoodScroll";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.Position = UDim2.fromOffset(8, 54);
        ScrollingFrame.Size = UDim2.new(1, -16, 1, -62);
        ScrollingFrame.ScrollBarThickness = 5;
        ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret14;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
        ScrollingFrame.ZIndex = 5;
        ScrollingFrame.Parent = v250;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.Padding = UDim.new(0, 6);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = ScrollingFrame;

        local function addFoodRow(p324: number, u325: number, p326: string, p327: string, p328: number, u329: number?) -- Line: 1022
            -- upvalues: ScrollingFrame (copy), PetUiKit (ref), Color3_fromRGB_ret (ref), makeIcon (ref), softText (ref), WHITE (ref), DIM (ref), MUTED (ref), u55 (ref), u205 (copy), Color3_fromRGB_ret6 (ref), FishTrainingConfig (ref), u203 (copy), Color3_fromRGB_ret4 (ref), GO (ref), u206 (copy), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref), InventoryChrome (ref), ACCENT (ref), u60 (ref), u59 (ref)
            local v330 = PetUiKit.Solid(ScrollingFrame, "Food_" .. u325, Color3_fromRGB_ret);
            v330.ZIndex = 4;
            local UICorner6 = Instance.new("UICorner");
            UICorner6.CornerRadius = UDim.new(0, 6);
            UICorner6.Parent = v330;
            v330.Size = UDim2.new(1, -6, 0, 54);
            v330.LayoutOrder = p324;
            makeIcon(v330, u325, 38).Position = UDim2.fromOffset(8, 8);
            local v331;

            if p328 > 0 then
                v331 = WHITE;
            else
                v331 = DIM;
            end;

            local v332 = softText(v330, "N", p326, v331, 13, true);
            v332.Position = UDim2.fromOffset(52, 6);
            v332.Size = UDim2.new(1, -138, 0, 18);
            local v333;

            if p328 > 0 then
                v333 = MUTED;
            else
                v333 = DIM;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "D";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = PetUiKit.FONT_BODY;
            TextLabel2.Text = p327;
            TextLabel2.TextColor3 = v333;
            TextLabel2.TextSize = 11;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 6;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.Parent = v330;
            TextLabel2.Position = UDim2.fromOffset(52, 26);
            TextLabel2.Size = UDim2.new(1, -138, 0, 18);
            local v334;

            if u205 then
                v334 = Color3_fromRGB_ret6;
            elseif u325 == FishTrainingConfig.FISH_CHUNK and u203 then
                v334 = Color3_fromRGB_ret4;
            else
                v334 = GO;
            end;

            local v335 = u206 or p328 <= 0;

            local function v337() -- Line: 1040
                -- upvalues: u325 (copy), u329 (copy), u55 (ref), u56 (ref), GameAudio (ref), u46 (ref), u78 (ref)
                local v336 = {
                    foodId = u325,
                    feedLb = u329
                };

                if u55 then
                    return;
                end;

                u55 = "Feed";
                u56 = os.clock();
                GameAudio.Play("Click");
                u46("Feed", v336);
                u78();
            end;

            local v338, v339 = PetUiKit.Button(v330, "Go_" .. u325, u55 == "Feed" and "..." or (p328 <= 0 and "None" or "Feed (" .. p328 .. ")"), v334, 12);
            v338.ZIndex = 6;
            v339.ZIndex = 7;
            v338.Selectable = not v335;

            if v335 then
                v338.Active = false;
                v338.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            else
                local UIStroke2 = Instance.new("UIStroke");
                UIStroke2.Color = ACCENT;
                UIStroke2.Thickness = 3;
                UIStroke2.Transparency = 1;
                UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                UIStroke2.Parent = v338;
                u60[v338] = UIStroke2;
                table.insert(u59, v338);
            end;

            if not v335 then
                v338.Activated:Connect(v337);
            end;

            v338.AnchorPoint = Vector2.new(1, 0.5);
            v338.Position = UDim2.new(1, -6, 0.5, 0);
            v338.Size = UDim2.fromOffset(80, 42);
        end;

        addFoodRow(1, FishTrainingConfig.FISH_FLAKES, "Fish Flakes", "+85 XP, +28 Full (Safe)", v194.flakes or 0, nil);
        addFoodRow(2, FishTrainingConfig.FISH_CHUNK, "Fish Chunk", "+130 XP, +20 Full (Clears Stressed)", v194.chunks or 0, nil);
        local v340 = 3;

        for _, v in ipairs(v193.feedFish or {}) do
            addFoodRow(v340, v.id, string.format("%s (%d lb)", v.name, v.feedLb), string.format("+%d XP, +%d Full (backpack fish)", v.xp, v.fullness), v.owned, v.feedLb);
            v340 = v340 + 1;
        end;
    end;

    u78 = function() -- Line: 1192
        -- upvalues: u49 (ref), u67 (copy), u59 (copy), u60 (copy), u68 (ref), u70 (ref), ScreenGui (copy), PetUiKit (ref), makeIcon (ref), FishTrainingConfig (ref), softText (ref), WHITE (ref), MUTED (ref), u50 (ref), Color3_fromRGB_ret9 (ref), u52 (ref), Color3_fromRGB_ret8 (ref), BUTTON (ref), GameAudio (ref), u53 (ref), u78 (ref), ACCENT (ref), Color3_fromRGB_ret6 (ref), doClose (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret11 (ref), WELL (ref), renderReveal (copy), renderDropRates (copy), renderState1 (copy), renderActiveFish (copy), GuiService (ref)
        if u49 then
            return;
        end;

        for _, child in ipairs(u67:GetChildren()) do
            child:Destroy();
        end;

        table.clear(u59);
        table.clear(u60);
        u68 = nil;
        u70 = nil;
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(1280, 720);
            end;
        end;

        local v341 = AbsoluteSize.X < 660 and true or AbsoluteSize.Y > AbsoluteSize.X;
        local v342 = PetUiKit.Blank(u67, "TopBar");
        v342.Size = UDim2.new(1, 0, 0, 46);
        v342.ZIndex = 5;
        makeIcon(v342, FishTrainingConfig.TRAINING_PORT, 34).Position = UDim2.fromOffset(2, 6);
        local v343 = softText(v342, "Title", "Fish Training", WHITE, 19, true);
        v343.Position = UDim2.fromOffset(42, 4);
        v343.Size = UDim2.new(1, -220, 0, 22);
        local v344 = MUTED;
        local v345;

        if u50 and u50.tank then
            local tank = u50.tank;

            if tank.shared then
                v345 = string.format("Tank: %d tiles (Shared: %d other port%s)", tank.tiles, tank.otherPorts, tank.otherPorts == 1 and "" or "s");
                v344 = Color3_fromRGB_ret9;
            elseif tank.cramped then
                v345 = string.format("Tank: %d tiles (Cramped, add Fish Tanks)", tank.tiles);
                v344 = Color3_fromRGB_ret9;
            else
                v345 = string.format("Tank: %d Fish Tank tiles (Solo)", tank.tiles);
            end;
        else
            v345 = "Loading Training Port...";
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "TankSub";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = PetUiKit.FONT_BODY;
        TextLabel.Text = v345;
        TextLabel.TextColor3 = v344;
        TextLabel.TextSize = 12;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.Parent = v342;
        TextLabel.Position = UDim2.fromOffset(42, 26);
        TextLabel.Size = UDim2.new(1, -220, 0, 16);

        if u50 and u52 ~= "reveal" then
            local v346;

            if u52 == "rates" then
                v346 = Color3_fromRGB_ret8;
            else
                v346 = BUTTON;
            end;

            local function v347() -- Line: 1234
                -- upvalues: GameAudio (ref), u52 (ref), u50 (ref), u53 (ref), u78 (ref)
                GameAudio.Play("TabSwitch");

                if u52 == "rates" then
                    u52 = "main";
                else
                    if u50 and (u50.fish and u50.fish.tier) then
                        u53 = u50.fish.tier;
                    end;

                    u52 = "rates";
                end;

                u78();
            end;

            local v348, v349 = PetUiKit.Button(v342, "RatesBtn", u52 == "rates" and "Training" or "Drop Rates", v346, 13);
            v348.ZIndex = 6;
            v349.ZIndex = 7;
            v348.Selectable = true;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = ACCENT;
            UIStroke.Thickness = 3;
            UIStroke.Transparency = 1;
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke.Parent = v348;
            u60[v348] = UIStroke;
            table.insert(u59, v348);
            v348.Activated:Connect(v347);
            v348.AnchorPoint = Vector2.new(1, 0.5);
            v348.Position = UDim2.new(1, -50, 0.5, 0);
            v348.Size = UDim2.fromOffset(108, 42);
        end;

        local function v350() -- Line: 1251
            -- upvalues: doClose (ref)
            doClose();
        end;

        local v351, v352 = PetUiKit.Button(v342, "CloseBtn", "X", Color3_fromRGB_ret6, 15);
        v351.ZIndex = 6;
        v352.ZIndex = 7;
        v351.Selectable = true;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = ACCENT;
        UIStroke.Thickness = 3;
        UIStroke.Transparency = 1;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = v351;
        u60[v351] = UIStroke;
        table.insert(u59, v351);
        v351.Activated:Connect(v350);
        v351.AnchorPoint = Vector2.new(1, 0.5);
        v351.Position = UDim2.new(1, 0, 0.5, 0);
        v351.Size = UDim2.fromOffset(44, 44);
        local v353 = 52;

        if u50 and (u50.toast and (typeof(u50.toast.text) == "string" and (u50.toast.text ~= "" and u52 ~= "reveal"))) then
            local v354;

            if u50.toast.ok == true then
                v354 = Color3_fromRGB_ret10;
            else
                v354 = Color3_fromRGB_ret11;
            end;

            local v355 = PetUiKit.Solid(u67, "Toast", v354);
            v355.Position = UDim2.fromOffset(0, v353);
            v355.Size = UDim2.new(1, 0, 0, 30);
            v355.ZIndex = 5;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 6);
            UICorner.Parent = v355;
            local v356 = softText(v355, "T", u50.toast.text, WHITE, 12, true);
            v356.Position = UDim2.fromOffset(10, 0);
            v356.Size = UDim2.new(1, -20, 1, 0);
            v353 = v353 + 36;
        end;

        local v357 = PetUiKit.Blank(u67, "Body");
        v357.Position = UDim2.fromOffset(0, v353);
        v357.Size = UDim2.new(1, 0, 1, -v353);
        v357.ZIndex = 4;

        if u50 then
            if u52 == "reveal" then
                renderReveal(v357);
            elseif u52 == "rates" then
                renderDropRates(v357, v341);
            elseif u50.fish == nil then
                renderState1(v357, v341);
            else
                renderActiveFish(v357, v341);
            end;

            local SelectedObject2 = GuiService.SelectedObject;

            for i, v in pairs(u60) do
                v.Transparency = SelectedObject2 == i and 0 or 1;
            end;

            return;
        end;

        local v358 = PetUiKit.Solid(v357, "LoadingWell", WELL or WELL);
        v358.ZIndex = 4;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = v358;
        v358.Size = UDim2.fromScale(1, 1);
        softText(v358, "L", "Loading Training Port...", MUTED, 15, true, Enum.TextXAlignment.Center).Size = UDim2.fromScale(1, 1);
    end;

    TextButton.Activated:Connect(function() -- Line: 1301
        -- upvalues: u52 (ref), doClose (copy)
        if u52 == "reveal" then
            return;
        end;

        doClose();
    end);
    local u364 = UserInputService.InputBegan:Connect(function(p359, p360) -- Line: 1307
        -- upvalues: u49 (ref), UserInputService (ref), u52 (ref), u57 (ref), u78 (ref), u54 (ref), doClose (copy), u59 (copy), GuiService (ref), u60 (copy)
        if u49 then
            return;
        end;

        if p360 and UserInputService:GetFocusedTextBox() then
            return;
        end;

        if p359.KeyCode ~= Enum.KeyCode.Escape and p359.KeyCode ~= Enum.KeyCode.ButtonB then
            if p359.KeyCode == Enum.KeyCode.Tab and #u59 > 0 then
                local v361 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift);
                local v362 = table.find(u59, GuiService.SelectedObject) or 0;
                local u363;

                if v361 then
                    if v362 <= 1 then
                        u363 = #u59;
                    else
                        u363 = v362 - 1;
                    end;
                else
                    u363 = #u59 <= v362 and 1 or v362 + 1;
                end;

                pcall(function() -- Line: 1331
                    -- upvalues: GuiService (ref), u59 (ref), u363 (copy)
                    GuiService.SelectedObject = u59[u363];
                end);
                local SelectedObject2 = GuiService.SelectedObject;

                for i, v in pairs(u60) do
                    v.Transparency = SelectedObject2 == i and 0 or 1;
                end;
            end;

            return;
        end;

        if u52 == "reveal" then
            u57 = nil;
            u52 = "main";
            u78();

            return;
        end;

        if u52 ~= "main" then
            u52 = "main";
            u78();

            return;
        end;

        if not u54 then
            doClose();

            return;
        end;

        u54 = false;
        u78();
    end);
    local u365 = GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(syncFocusRings);

    local function resize() -- Line: 1337
        -- upvalues: ScreenGui (copy), u49 (ref), Vector2_zero (ref), DialogMotion (ref), u66 (copy), resize (copy), updateScale (copy), u78 (ref)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if u49 or (AbsoluteSize.X <= 0 or (AbsoluteSize.Y <= 0 or AbsoluteSize == Vector2_zero)) then
            return;
        end;

        if DialogMotion.DeferLayout(u66, resize) then
            return;
        end;

        updateScale();
        u78();
    end;

    local u366 = ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    ContextActionService:BindActionAtPriority("FishTrainingSink", function() -- Line: 1347
        return Enum.ContextActionResult.Sink;
    end, false, Enum.ContextActionPriority.High.Value + 50, Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D, Enum.KeyCode.Space);
    local u367 = 0;
    local u373 = RunService.Heartbeat:Connect(function() -- Line: 1354
        -- upvalues: u49 (ref), u55 (ref), u56 (ref), u78 (ref), u367 (ref), u58 (ref), u68 (ref), u69 (ref), u46 (copy), formatClock (ref), u70 (ref), u71 (ref)
        if u49 then
            return;
        end;

        local os_clock_ret = os.clock();

        if u55 and os_clock_ret - u56 > 6 then
            u55 = nil;
            u78();
        end;

        if os_clock_ret - u367 < 1 then
            return;
        end;

        u367 = os_clock_ret;
        local v368 = os.time() + u58;
        local math_floor_ret = math.floor(v368);

        if u68 and (u68.Parent and u69 > 0) then
            local math_max_ret = math.max(0, u69 - math_floor_ret);

            if math_max_ret <= 0 then
                u68.Text = "The 3-hour revive window expired. This fish is permanently dead and can only be released.";
                u69 = 0;
                u46("Refresh", nil);
            else
                u68.Text = string.format("Revive window: %s remaining. Use Fish Reviver before time runs out!", formatClock(math_max_ret));
            end;
        end;

        if u70 and (u70.Parent and u71 > 0) then
            local math_max_ret = math.max(0, u71 - math_floor_ret);

            if math_max_ret <= 0 then
                u71 = 0;
                u46("Refresh", nil);

                return;
            end;

            local math_floor_ret2 = math.floor(math_max_ret);
            local math_max_ret2 = math.max(0, math_floor_ret2);
            local v369 = math_max_ret2 // 3600;
            local v370 = math_max_ret2 % 3600 // 60;
            local v371 = math_max_ret2 % 60;
            local v372;

            if v369 > 0 then
                v372 = string.format("%d:%02d:%02d", v369, v370, v371);
            else
                v372 = string.format("%d:%02d", v370, v371);
            end;

            u70.Text = "Calm (" .. v372 .. ")";
        end;
    end);
    ScreenGui.Destroying:Once(function() -- Line: 1385
        -- upvalues: DialogMotion (ref), u66 (copy), u364 (copy), u365 (copy), u366 (copy), u373 (copy), u65 (copy), ContextActionService (ref)
        DialogMotion.Stop(u66);
        u364:Disconnect();
        u365:Disconnect();
        u366:Disconnect();
        u373:Disconnect();
        u65:Disconnect();
        ContextActionService:UnbindAction("FishTrainingSink");
    end);
    updateScale();
    u78();
    GameAudio.Play("DialogOpen");
    DialogMotion.Open(u66, {
        shadeAlpha = 0.48,
        shade = TextButton
    });

    return {
        Update = function(p374: table) -- Line: 1402, Name: Update
            -- upvalues: u49 (ref), u50 (ref), u55 (ref), u58 (ref), u52 (ref), u78 (ref)
            if u49 then
                return;
            end;

            u50 = p374;
            u55 = nil;

            if typeof(p374.now) == "number" then
                u58 = p374.now - os.time();
            end;

            if p374.fish == nil and u52 == "feed" then
                u52 = "main";
            end;

            if u52 ~= "reveal" then
                u78();
            end;
        end,

        ShowReveal = function(p375: table) -- Line: 1416, Name: ShowReveal
            -- upvalues: u49 (ref), u55 (ref), u57 (ref), u50 (ref), u52 (ref), u54 (ref), GameAudio (ref), u78 (ref)
            if u49 then
                return;
            end;

            u55 = nil;
            u57 = p375;

            if p375.snapshot then
                u50 = p375.snapshot;
            end;

            u52 = "reveal";
            u54 = false;
            GameAudio.Play(p375.isExclusive and "Achievement" or "SpliceSuccess");
            u78();
        end,

        Close = function(p376: string?) -- Line: 1428, Name: Close
            -- upvalues: doClose (copy)
            doClose(p376);
        end,

        IsOpen = function() -- Line: 1431, Name: IsOpen
            -- upvalues: u48 (ref), u49 (ref)
            return u48 and not u49;
        end
    };
end;

return v1;