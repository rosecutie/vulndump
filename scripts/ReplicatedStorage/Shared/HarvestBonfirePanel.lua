-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AdventureTitle = require(script_Parent.AdventureTitle);
local AssetImages = require(script_Parent.AssetImages);
local TopianNames = require(script_Parent.TopianNames);
local BonfireTitle = require(script_Parent.BonfireTitle);
local BonfireWearables = require(script_Parent.BonfireWearables);
local BroadcastBanner = require(script_Parent.BroadcastBanner);
local BubbleSkins = require(script_Parent.BubbleSkins);
local InventoryChrome = require(script_Parent.InventoryChrome);
local ClientSettings = require(script_Parent.ClientSettings);
local CosmeticStyles = require(script_Parent.CosmeticStyles);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
local HarvestBonfireConfig = require(script_Parent.HarvestBonfireConfig);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PlayerPolicy = require(script_Parent.PlayerPolicy);
local BonfireUiSprites = require(script_Parent.BonfireUiSprites);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(150, 58, 44);
local Color3_fromRGB_ret2 = Color3.fromRGB(184, 76, 54);
local Color3_fromRGB_ret3 = Color3.fromRGB(226, 118, 56);
local Color3_fromRGB_ret4 = Color3.fromRGB(176, 92, 40);
local Color3_fromRGB_ret5 = Color3.fromRGB(70, 150, 82);
local Color3_fromRGB_ret6 = Color3.fromRGB(104, 86, 86);
local Color3_fromRGB_ret7 = Color3.fromRGB(128, 48, 40);
local Color3_fromRGB_ret8 = Color3.fromRGB(122, 46, 38);
local Color3_fromRGB_ret9 = Color3.fromRGB(232, 106, 52);
local Color3_fromRGB_ret10 = Color3.fromRGB(70, 150, 82);
local Color3_fromRGB_ret11 = Color3.fromRGB(196, 60, 52);
local Color3_fromRGB_ret12 = Color3.fromRGB(246, 174, 48);
local Color3_fromRGB_ret13 = Color3.fromRGB(198, 52, 40);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Disabled = InventoryChrome.ButtonColors.Disabled;
local Color3_fromRGB_ret14 = Color3.fromRGB(64, 156, 78);
local Color3_fromRGB_ret15 = Color3.fromRGB(255, 214, 102);
local Color3_fromRGB_ret16 = Color3.fromRGB(255, 170, 70);
local Color3_fromRGB_ret17 = Color3.fromRGB(252, 238, 224);
local Color3_fromRGB_ret18 = Color3.fromRGB(214, 176, 158);
local Color3_fromRGB_ret19 = Color3.fromRGB(150, 118, 106);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret20 = Color3.fromRGB(150, 232, 255);
local Color3_fromRGB_ret21 = Color3.fromRGB(140, 236, 140);
local Color3_fromRGB_ret22 = Color3.fromRGB(255, 140, 126);
local Color3_fromRGB_ret23 = Color3.fromRGB(16, 4, 6);
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_BODY = InventoryChrome.FONT_BODY;
local u2 = { {
        id = "all",
        label = "All",
        short = "All"
    }, {
        id = "utility",
        label = "Lunarium & More",
        short = "Lunarium"
    }, {
        id = "auras_gear",
        label = "Auras & Gear",
        short = "Gear"
    }, {
        id = "profile_fx",
        label = "Profile FX",
        short = "FX"
    } };

local function moving() -- Line: 102
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function commas(p3: number) -- Line: 106
    local string_format = string.format;
    local math_max_ret = math.max(0, p3);

    return string_format("%d", (math.floor(math_max_ret))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function shortNum(p4: number) -- Line: 111
    -- upvalues: commas (copy)
    if p4 >= 1000000000 then
        return string.format("%.1fB", p4 / 1000000000):gsub("%.0B", "B");
    end;

    if p4 >= 1000000 then
        return string.format("%.1fM", p4 / 1000000):gsub("%.0M", "M");
    end;

    if p4 >= 10000 then
        return string.format("%.1fk", p4 / 1000):gsub("%.0k", "k");
    end;

    return commas(p4);
end;

local function formatSpan(p5: number) -- Line: 122
    local math_floor_ret = math.floor(p5);
    local math_max_ret = math.max(0, math_floor_ret);
    local v6 = math_max_ret // 86400;
    local v7 = math_max_ret % 86400 // 3600;
    local v8 = math_max_ret % 3600 // 60;

    if v6 > 0 then
        return string.format("%dd %dh", v6, v7);
    end;

    if v7 > 0 then
        return string.format("%dh %dm", v7, v8);
    end;

    return string.format("%dm %02ds", v8, math_max_ret % 60);
end;

local function untilUtcReset() -- Line: 132
    -- upvalues: formatSpan (copy)
    local os_time_ret = os.time();

    return formatSpan((os_time_ret // 86400 + 1) * 86400 - os_time_ret);
end;

local function label(p9: userdata, p10: string, p11: string, p12, p13: number, p14: userdata?, p15: boolean?) -- Line: 137
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p10;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = p11;
    TextLabel.TextColor3 = p12;
    TextLabel.TextSize = p13;
    TextLabel.FontFace = p14 or FONT;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.Parent = p9;

    if p15 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function blank(p16: userdata, p17: string) -- Line: 155
    local Frame = Instance.new("Frame");
    Frame.Name = p17;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p16;

    return Frame;
end;

local function pixelButton(p18: userdata, p19: string, p20: string, p21, p22: number) -- Line: 164
    -- upvalues: GameConsole (copy), InventoryChrome (copy)
    local v23, v24 = GameConsole.PixelButton(p18, p19, p21);
    v23.Selectable = true;
    v24.Text = p20;
    v24.FontFace = InventoryChrome.FONT;
    v24.TextSize = p22;
    v24.TextTruncate = Enum.TextTruncate.AtEnd;
    v24.Size = UDim2.new(1, -10, 1, 0);
    v24.Position = UDim2.fromOffset(4, -2);

    return v23, v24;
end;

local function cross(p25: userdata) -- Line: 176
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p25;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.42, 0, 0, 4);
        Frame.Rotation = v;
    end;
end;

local function itemIcon(p26: userdata, p27: number, p28: number) -- Line: 188
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Item_" .. p27;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p26;
    Frame.Size = UDim2.fromOffset(p28, p28);
    local v29 = ItemAtlas[p27];

    if v29 then
        ItemIcon.Draw(Frame, v29, UDim2.fromOffset(p28, p28), true);
    end;

    return Frame;
end;

local function scrollFrame(p30: userdata, p31: string) -- Line: 198
    -- upvalues: Color3_fromRGB_ret16 (copy)
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = p31;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret16;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.Selectable = false;
    ScrollingFrame.Parent = p30;

    return ScrollingFrame;
end;

local function parseGemInput(p32: string) -- Line: 212
    local string_lower_ret = string.lower((p32:gsub("[,%s_]+", "")));

    if string_lower_ret == "" then
        return nil;
    end;

    local v33 = 1;
    local string_sub_ret = string.sub(string_lower_ret, -1);

    if string_sub_ret == "k" then
        string_lower_ret = string.sub(string_lower_ret, 1, -2);
        v33 = 1000;
    elseif string_sub_ret == "m" then
        string_lower_ret = string.sub(string_lower_ret, 1, -2);
        v33 = 1000000;
    elseif string_sub_ret == "b" then
        string_lower_ret = string.sub(string_lower_ret, 1, -2);
        v33 = 1000000000;
    end;

    local v34 = tonumber(string_lower_ret);

    if v34 and (v34 == v34 and (v34 ~= (1 / 0) and (v34 ~= (-1 / 0) and v34 > 0))) then
        return math.floor(v34 * v33);
    end;

    return nil;
end;

function v1.Mount(u35: userdata, u36: userdata) -- Line: 246
    -- upvalues: Players (copy), Color3_fromRGB_ret23 (copy), BonfireUiSprites (copy), GuiService (copy), DialogMotion (copy), formatSpan (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret18 (copy), InventoryChrome (copy), RunService (copy), AssetImages (copy), HarvestBonfireConfig (copy), ItemAtlas (copy), untilUtcReset (copy), PlayerPolicy (copy), ClientSettings (copy), GameAudio (copy), commas (copy), shortNum (copy), Color3_fromRGB_ret22 (copy), BroadcastBanner (copy), TopianNames (copy), CosmeticStyles (copy), BubbleSkins (copy), FONT_BODY (copy), FONT (copy), GrowtopiaText (copy), Color3_new_ret (copy), pixelButton (copy), Secondary (copy), AdventureTitle (copy), BonfireTitle (copy), BonfireWearables (copy), FONT_SEMI (copy), itemIcon (copy), GameConsole (copy), label (copy), Color3_fromRGB_ret13 (copy), cross (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret19 (copy), Color3_fromRGB_ret4 (copy), Disabled (copy), parseGemInput (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret21 (copy), u2 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), TextService (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), UserInputService (copy)
    local LocalPlayer = Players.LocalPlayer;
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    u35.ResetOnSpawn = false;
    u35.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    u35.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local u37 = false;
    local u38 = false;
    local u39 = nil;
    local u40 = "burn";
    local u41 = "all";
    local u42 = "all";
    local u43 = false;
    local u44 = "";
    local u45 = {};
    local u46 = nil;
    local u47 = 0;
    local u48 = "";
    local u49 = nil;
    local u50 = false;
    local u51 = false;
    local u52 = false;
    local u53 = false;
    local u54 = nil;
    local u55 = 0;
    local u56 = nil;
    local u57 = {};
    local u58 = {};
    local u59 = {};
    local u60 = nil;
    local u61 = nil;
    local u62 = 0;
    local u63 = 0;
    local u64 = 0;
    local u65 = 0;
    local u66 = 0;
    local u67 = false;
    local u68 = nil;
    local u69 = nil;
    local u70 = nil;
    local u71 = nil;
    local u72 = nil;
    local u73 = -1;
    local u74 = false;
    local u75 = false;
    local u76 = nil;
    local u77 = nil;
    local u78 = false;
    local Frame = Instance.new("Frame");
    Frame.Name = "HarvestBonfireRoot";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u35;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Visible = false;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Shade";
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.BackgroundColor3 = Color3_fromRGB_ret23;
    TextButton.BackgroundTransparency = 0.4;
    TextButton.BorderSizePixel = 0;
    TextButton.AutoButtonColor = false;
    TextButton.Text = "";
    TextButton.Parent = Frame;
    local u79 = BonfireUiSprites.Frame("panel", Frame, "Window");
    u79.AnchorPoint = Vector2.new(0.5, 0.5);
    u79.Active = true;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Content";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u79;
    local u80 = nil;
    local u81 = nil;

    local function measure() -- Line: 317
        -- upvalues: u35 (copy), GuiService (ref), DialogMotion (ref), u79 (copy), u63 (ref), u64 (ref), u65 (ref), u66 (ref), BonfireUiSprites (ref), Frame2 (copy)
        local AbsoluteSize = u35.AbsoluteSize;

        if AbsoluteSize.X < 100 or AbsoluteSize.Y < 100 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(1280, 720);
            end;
        end;

        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v82 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v82);
        local math_max_ret = math.max(0, math_round_ret);
        local math_max_ret2 = math.max(240, AbsoluteSize.Y - math_max_ret);
        local v83 = (math_max_ret2 < 520 or AbsoluteSize.X < 900) and 4 or 10;
        local math_round_ret2 = math.round(AbsoluteSize.X - v83 * 2);
        local math_max_ret3 = math.max(320, math_round_ret2);
        local math_round_ret3 = math.round(math_max_ret2 - v83 * 2);
        local math_max_ret4 = math.max(240, math_round_ret3);
        local math_round_ret4 = math.round(AbsoluteSize.X / 2);
        local math_max_ret5 = math.max(AbsoluteSize.Y / 2, math_max_ret + v83 + math_max_ret4 / 2);
        local math_round_ret5 = math.round(math_max_ret5);

        if DialogMotion.IsAnimating(u79) then
            if math_max_ret3 ~= u63 or (math_max_ret4 ~= u64 or (math_round_ret4 ~= u65 or math_round_ret5 ~= u66)) then
                DialogMotion.Stop(u79);
                u79.Size = UDim2.fromOffset(math_max_ret3, math_max_ret4);
                u79.Position = UDim2.fromOffset(math_round_ret4, math_round_ret5);
                u63 = math_max_ret3;
                u64 = math_max_ret4;
                u65 = math_round_ret4;
                u66 = math_round_ret5;
            end;
        else
            u79.Size = UDim2.fromOffset(math_max_ret3, math_max_ret4);
            u79.Position = UDim2.fromOffset(math_round_ret4, math_round_ret5);
            u63 = math_max_ret3;
            u64 = math_max_ret4;
            u65 = math_round_ret4;
            u66 = math_round_ret5;
        end;

        local panel = BonfireUiSprites.INSET.panel;
        Frame2.Position = UDim2.fromOffset(panel, panel);
        Frame2.Size = UDim2.fromOffset(math_max_ret3 - panel * 2, math_max_ret4 - panel * 2);

        return math_max_ret3 - panel * 2, math_max_ret4 - panel * 2;
    end;

    local function updateCountdown() -- Line: 354
        -- upvalues: u61 (ref), u39 (ref), formatSpan (ref), Color3_fromRGB_ret15 (ref), Color3_fromRGB_ret16 (ref), Color3_fromRGB_ret18 (ref)
        local v84 = u61;

        if not (v84 and (v84.Parent and u39)) then
            return;
        end;

        local os_time_ret = os.time();

        if u39.active then
            local v85 = (u39.endsAt or 0) - os_time_ret;
            v84.Text = v85 <= 0 and "Burning now" or "Ends in " .. formatSpan(v85);
            v84.TextColor3 = Color3_fromRGB_ret15;

            return;
        end;

        if not u39.claimWindow then
            v84.Text = "Resting until next season";
            v84.TextColor3 = Color3_fromRGB_ret18;

            return;
        end;

        local v86 = (u39.claimEndsAt or 0) - os_time_ret;
        v84.Text = v86 <= 0 and "Claim window" or "Spend EP: " .. formatSpan(v86) .. " left";
        v84.TextColor3 = Color3_fromRGB_ret16;
    end;

    local function syncConfirmLock(p87: boolean?) -- Line: 372
        -- upvalues: u56 (ref), u70 (ref), u71 (ref), u73 (ref), u72 (ref), InventoryChrome (ref)
        local v88 = u56;
        local v89 = u70;
        local v90 = u71;

        if not (v88 and (v89 and (v90 and v89.Parent))) then
            return;
        end;

        local v91;

        if v88.unlockAt then
            local v92 = v88.unlockAt - os.clock();
            v91 = math.max(0, v92);
        else
            v91 = 0;
        end;

        local v93 = v91 <= 0 and 0 or math.ceil(v91);

        if not p87 and v93 == u73 then
            return;
        end;

        u73 = v93;
        local v94 = u72;

        if v93 > 0 then
            v89.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            v90.Text = string.format("Wait %ds...", v93);

            if v94 then
                v94.Visible = false;
            end;
        elseif v88.danger then
            v89.ImageColor3 = InventoryChrome.ButtonColors.Danger;
            v90.Text = v88.confirmText;

            if v94 then
                v94.Visible = true;
            end;
        else
            v89.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            v90.Text = v88.confirmText .. "  (Enter)";

            if v94 then
                v94.Visible = false;
            end;
        end;
    end;

    local function clearAllStaging() -- Line: 397
        -- upvalues: u45 (ref), u47 (ref), u46 (ref), u48 (ref)
        u45 = {};
        u47 = 0;
        u46 = nil;
        u48 = "";
    end;

    local function setBurnFilter(p95: string) -- Line: 404
        -- upvalues: u41 (ref), u47 (ref), u48 (ref), u45 (ref), u46 (ref)
        if u41 == p95 then
            return;
        end;

        if u41 == "gems" and p95 ~= "gems" then
            u47 = 0;
            u48 = "";
        elseif u41 ~= "gems" and p95 == "gems" then
            u45 = {};
            u46 = nil;
        end;

        u41 = p95;
    end;

    local function stopLoop() -- Line: 417
        -- upvalues: u60 (ref)
        if u60 then
            u60:Disconnect();
            u60 = nil;
        end;
    end;

    local function startLoop() -- Line: 421
        -- upvalues: u60 (ref), RunService (ref), GuiService (ref), u56 (ref), syncConfirmLock (copy), updateCountdown (copy), u59 (ref)
        if u60 then
            u60:Disconnect();
            u60 = nil;
        end;

        local u96 = 0;
        local u97 = 0;
        u60 = RunService.RenderStepped:Connect(function(p98) -- Line: 424
            -- upvalues: u96 (ref), GuiService (ref), u97 (ref), u56 (ref), syncConfirmLock (ref), updateCountdown (ref), u59 (ref)
            u96 = u96 + p98 * (GuiService.ReducedMotionEnabled and 0.55 or 1);
            u97 = u97 + p98;

            if u56 and u56.unlockAt then
                syncConfirmLock(false);
            end;

            if u97 >= 1 then
                u97 = 0;
                updateCountdown();
            end;

            for _, v in ipairs(u59) do
                if v.image.Parent then
                    local v99 = math.floor(u96 * v.fps) % v.frames;
                    local v100 = v.frameList and (v.frameList[v99 + 1] or 0) or v99;
                    v.image.ImageRectOffset = Vector2.new(v.x + v100 % v.cols * v.w, v.y + v100 // v.cols * v.h);
                end;
            end;
        end);
    end;

    local function animate(p101: userdata, p102: string?, p103: number, p104: number, p105: number, p106: number, p107: number, p108: number?, p109: number?, p110: boolean?, p111: table?) -- Line: 446
        -- upvalues: AssetImages (ref), u59 (ref)
        if p102 then
            p101.Image = AssetImages.Get(p102);
        end;

        p101.ImageRectSize = Vector2.new(p105, p106);
        local v112 = p111 and (p111[1] or 0) or 0;
        p101.ImageRectOffset = Vector2.new((p108 or 0) + v112 % p104 * p105, (p109 or 0) + v112 // p104 * p106);
        local v113;

        if p110 then
            v113 = Enum.ResamplerMode.Default;
        else
            v113 = Enum.ResamplerMode.Pixelated;
        end;

        p101.ResampleMode = v113;
        table.insert(u59, {
            image = p101,
            frames = p103,
            cols = p104,
            w = p105,
            h = p106,
            x = p108 or 0,
            y = p109 or 0,
            fps = p107,
            frameList = p111
        });
    end;

    local function eligibleById() -- Line: 460
        -- upvalues: u39 (ref)
        local v114 = {};

        if u39 and typeof(u39.eligible) == "table" then
            for _, v in ipairs(u39.eligible) do
                v114[v.id] = v;
            end;
        end;

        return v114;
    end;

    local function computeStaged() -- Line: 468
        -- upvalues: u41 (ref), u39 (ref), HarvestBonfireConfig (ref), u47 (ref), eligibleById (copy), u45 (ref), ItemAtlas (ref)
        local v115 = {};

        if u41 == "gems" then
            local v116;

            if u39 then
                local math_floor_ret = math.floor(u39.gems or 0);
                v116 = math.max(0, math_floor_ret);
            else
                v116 = 0;
            end;

            local v117 = v116 - v116 % HarvestBonfireConfig.GEM_DIVISOR;

            if v117 < u47 then
                u47 = v117;
            end;

            if u47 > 0 then
                return u47 // HarvestBonfireConfig.GEM_DIVISOR, 1, 0, v115;
            end;

            return 0, 0, 0, v115;
        end;

        local v118 = eligibleById();
        local v119 = 0;
        local v120 = 0;
        local v121 = 0;

        for i, v in pairs(u45) do
            local v122 = v118[i];

            if v122 and v > 0 then
                local math_min_ret = math.min(v, v122.count);
                u45[i] = math_min_ret;
                local v123 = ItemAtlas[i];
                local v124 = {
                    id = i,
                    count = math_min_ret,
                    epEach = v122.epEach
                };
                local v125;

                if v123 then
                    v125 = v123.name;
                else
                    v125 = "Item #" .. i;
                end;

                v124.name = v125;
                table.insert(v115, v124);
                v119 = v119 + math_min_ret * v122.epEach;
                v120 = v120 + 1;
                v121 = v121 + math_min_ret;
            else
                u45[i] = nil;
            end;
        end;

        table.sort(v115, function(p126, p127) -- Line: 498
            return p126.epEach * p126.count > p127.epEach * p127.count;
        end);

        return v119, v120, v121, v115;
    end;

    local function rewardStatus(p128) -- Line: 502
        -- upvalues: u39 (ref), untilUtcReset (ref), HarvestBonfireConfig (ref), RunService (ref)
        if not u39 then
            return {
                owned = false,
                soldOut = false,
                locked = "Loading...",
                claimable = false
            };
        end;

        local v129 = u39.unlocks or {};
        local v130 = tonumber((u39.bought or {})[p128.key]) or 0;
        local v131 = tonumber((u39.daily or {})[p128.key]) or 0;
        local v132;

        if p128.cosmeticId == nil then
            v132 = false;
        else
            v132 = v129[p128.cosmeticId] == true;
        end;

        local v133 = false;
        local v134;

        if v132 then
            v134 = "Owned";
        elseif p128.limitKind == "day" then
            local math_max_ret = math.max(0, p128.maxCount - v131);
            v134 = string.format("%d of %d left today (resets in %s)", math_max_ret, p128.maxCount, untilUtcReset());
            v133 = math_max_ret <= 0;
        elseif p128.limitKind == "event" then
            local math_max_ret = math.max(0, p128.maxCount - v130);
            v134 = string.format("%d of %d left this event", math_max_ret, p128.maxCount);
            v133 = math_max_ret <= 0;
        elseif p128.maxCount <= v130 then
            v133 = true;
            v134 = "Already claimed";
        else
            v134 = "One per account";
        end;

        local v135 = nil;

        if (u39.globalStage or 1) < p128.stage then
            v135 = string.format("Unlocks at Global Flame Stage %d", p128.stage);
        elseif p128.requiresBought and (u39.bought and (u39.bought[p128.requiresBought] or 0) or 0) < 1 then
            local v136 = HarvestBonfireConfig.BY_KEY[p128.requiresBought];
            local v137;

            if v136 then
                v137 = v136.name;
            else
                v137 = p128.requiresBought;
            end;

            v135 = string.format("Buy %s first to unlock", v137);
        elseif (p128.minLevel or p128.minDays) and (u39.profileLoaded == false and not RunService:IsStudio()) then
            v135 = "Loading profile...";
        else
            local v138;

            if p128.minLevel == nil then
                v138 = false;
            else
                v138 = (u39.level or 1) < p128.minLevel;
            end;

            local v139;

            if p128.minDays == nil or (u39.days or 0) >= p128.minDays then
                v139 = false;
            else
                v139 = not RunService:IsStudio();
            end;

            if v138 and v139 then
                v135 = string.format("Needs Level %d and %d+ days in FireflyTopia", p128.minLevel, p128.minDays);
            elseif v138 then
                v135 = string.format("Needs Level %d", p128.minLevel);
            elseif v139 then
                v135 = string.format("Needs %d+ days in FireflyTopia", p128.minDays);
            end;
        end;

        local v140 = not (v132 or v133);

        if v140 then
            if v135 == nil then
                v140 = (u39.ep or 0) >= p128.cost;
            else
                v140 = false;
            end;
        end;

        return {
            owned = v132,
            soldOut = v133,
            locked = v135,
            cap = v134,
            claimable = v140
        };
    end;

    local function isBannerRestricted() -- Line: 550
        -- upvalues: PlayerPolicy (ref), LocalPlayer (copy)
        return PlayerPolicy.IsPaidRandomRestricted(LocalPlayer);
    end;

    local function isRewardHidden(p141) -- Line: 554
        -- upvalues: PlayerPolicy (ref), LocalPlayer (copy)
        local v142 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) and PlayerPolicy.IsBonfireBannerReward(p141.key);

        return v142;
    end;

    local function claimableCount() -- Line: 558
        -- upvalues: HarvestBonfireConfig (ref), PlayerPolicy (ref), LocalPlayer (copy), rewardStatus (copy)
        local v143 = 0;

        for _, v in ipairs(HarvestBonfireConfig.EXCHANGE) do
            local v144 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) and PlayerPolicy.IsBonfireBannerReward(v.key);

            if not v144 and rewardStatus(v).claimable then
                v143 = v143 + 1;
            end;
        end;

        return v143;
    end;

    local function isEquipped(p145) -- Line: 566
        -- upvalues: ClientSettings (ref)
        if p145.kind == "bubble" then
            return ClientSettings.Get("bs") == p145.cosmeticId;
        end;

        if p145.kind == "sb_style" then
            return ClientSettings.Get("sbs") == p145.cosmeticId;
        end;

        if p145.kind == "respawn_fx" then
            return ClientSettings.Get("rfx") == p145.cosmeticId;
        end;

        if p145.kind == "aura" then
            return ClientSettings.Get("au") == p145.cosmeticId;
        end;

        return false;
    end;

    local function showToast(p146: boolean, p147: string) -- Line: 578
        -- upvalues: u55 (ref), u54 (ref), u80 (ref), u37 (ref)
        u55 = u55 + 1;
        local u148 = u55;
        u54 = {
            ok = p146,
            text = p147,
            token = u148
        };
        u80();
        task.delay(p146 and 4 or 6, function() -- Line: 583
            -- upvalues: u54 (ref), u148 (copy), u37 (ref), u80 (ref)
            if u54 and u54.token == u148 then
                u54 = nil;

                if u37 then
                    u80();
                end;
            end;
        end);
    end;

    local function armTimeout() -- Line: 591
        -- upvalues: u52 (ref), showToast (copy)
        task.delay(8, function() -- Line: 592
            -- upvalues: u52 (ref), showToast (ref)
            if u52 then
                u52 = false;
                showToast(false, "Couldn\'t reach the hearth. Nothing was spent, try again.");
            end;
        end);
    end;

    local function closeConfirm() -- Line: 600
        -- upvalues: u74 (ref), u68 (ref), u69 (ref), u56 (ref), u70 (ref), u71 (ref), u72 (ref), u67 (ref), DialogMotion (ref), BonfireUiSprites (ref), u37 (ref), u80 (ref)
        if u74 then
            return;
        end;

        local v149 = u68;
        u56 = nil;
        u70 = nil;
        u71 = nil;
        u72 = nil;
        u67 = false;

        if not (v149 and v149.Parent) then
            u80();

            return;
        end;

        u74 = true;
        DialogMotion.Close(v149, {
            shade = u69,
            bottomInset = BonfireUiSprites.INSET.panel
        }, function() -- Line: 611
            -- upvalues: u74 (ref), u37 (ref), u80 (ref)
            u74 = false;

            if u37 then
                u80();
            end;
        end);
    end;

    local function closeSheet() -- Line: 620
        -- upvalues: u78 (ref), u76 (ref), u77 (ref), u51 (ref), u75 (ref), DialogMotion (ref), BonfireUiSprites (ref), u37 (ref), u80 (ref)
        if u78 then
            return;
        end;

        local v150 = u76;
        u51 = false;
        u75 = false;

        if not (v150 and v150.Parent) then
            u80();

            return;
        end;

        u78 = true;
        DialogMotion.Close(v150, {
            shade = u77,
            bottomInset = BonfireUiSprites.INSET.panel
        }, function() -- Line: 628
            -- upvalues: u78 (ref), u37 (ref), u80 (ref)
            u78 = false;

            if u37 then
                u80();
            end;
        end);
    end;

    local function openConfirm(p151: string, p152: table, p153: string, p154: number?, p155: function, p156: table?) -- Line: 637
        -- upvalues: u56 (ref), u73 (ref), u67 (ref), GameAudio (ref), u80 (ref)
        local v157 = not (p156 and (typeof(p156.delaySec) == "number" and p156.delaySec > 0)) and 0 or p156.delaySec;
        local v158 = {
            title = p151,
            lines = p152
        };
        local v159;

        if p156 then
            v159 = p156.lineColors;
        else
            v159 = nil;
        end;

        v158.lineColors = v159;
        v158.confirmText = p153;
        v158.icon = p154;
        local v160;

        if p156 then
            v160 = p156.danger == true;
        else
            v160 = false;
        end;

        v158.danger = v160;
        local v161;

        if v157 > 0 then
            v161 = os.clock() + v157;
        else
            v161 = nil;
        end;

        v158.unlockAt = v161;
        v158.onConfirm = p155;
        u56 = v158;
        u73 = -1;
        u67 = true;
        GameAudio.Play("DialogOpen");
        u80();
    end;

    local function submitBurn() -- Line: 662
        -- upvalues: u52 (ref), u39 (ref), u41 (ref), HarvestBonfireConfig (ref), u47 (ref), showToast (copy), commas (ref), openConfirm (copy), shortNum (ref), u36 (copy), u45 (ref), u46 (ref), u48 (ref), u80 (ref), Color3_fromRGB_ret15 (ref), Color3_fromRGB_ret22 (ref), computeStaged (copy), u56 (ref), u73 (ref), u67 (ref), GameAudio (ref)
        if u52 or not u39 then
            return;
        end;

        local v162 = u39;

        if u41 == "gems" then
            local math_floor_ret = math.floor(v162.gems or 0);
            local math_max_ret = math.max(0, math_floor_ret);
            local math_min_ret = math.min(u47, math_max_ret - math_max_ret % HarvestBonfireConfig.GEM_DIVISOR);
            local u163 = math_min_ret - math_min_ret % HarvestBonfireConfig.GEM_DIVISOR;

            if u163 < HarvestBonfireConfig.MIN_GEM_BURN then
                showToast(false, string.format("Queue at least %s Gems to burn.", commas(HarvestBonfireConfig.MIN_GEM_BURN)));

                return;
            end;

            local v164 = u163 // HarvestBonfireConfig.GEM_DIVISOR;
            local math_max_ret2 = math.max(0, math_max_ret - u163);
            local v165;

            if u163 >= 50000 then
                v165 = true;
            elseif math_max_ret > 0 then
                v165 = math_max_ret * 0.25 <= u163;
            else
                v165 = false;
            end;

            openConfirm("Burn Gems permanently?", { string.format("Spending: %s Gems -> %s Gems left", commas(u163), commas(math_max_ret2)), string.format("You receive +%s Ember Points (%s Gems = 1 EP).", commas(v164), commas(HarvestBonfireConfig.GEM_DIVISOR)), "Gems spent cannot be refunded. Double-check your remaining balance." }, "Burn " .. shortNum(u163) .. " Gems", 112, function() -- Line: 682
                -- upvalues: u52 (ref), u36 (ref), u163 (ref), u45 (ref), u47 (ref), u46 (ref), u48 (ref), showToast (ref), u80 (ref)
                u52 = true;
                u36:FireServer("BurnGems", u163);
                u45 = {};
                u47 = 0;
                u46 = nil;
                u48 = "";
                task.delay(8, function() -- Line: 592
                    -- upvalues: u52 (ref), showToast (ref)
                    if u52 then
                        u52 = false;
                        showToast(false, "Couldn\'t reach the hearth. Nothing was spent, try again.");
                    end;
                end);
                u80();
            end, {
                danger = true,
                delaySec = v165 and 1.5 or 0,
                lineColors = {
                    [1] = Color3_fromRGB_ret15,
                    [3] = Color3_fromRGB_ret22
                }
            });

            return;
        end;

        local v166, v167, _, u168 = computeStaged();

        if v166 <= 0 or (v167 <= 0 or #u168 == 0) then
            return;
        end;

        local v169 = {};

        for i = 1, math.min(3, #u168) do
            table.insert(v169, string.format("%s x%s", u168[i].name, commas(u168[i].count)));
            local _ = i;
        end;

        if #u168 > 3 then
            table.insert(v169, string.format("and %d more", #u168 - 3));
        end;

        u56 = {
            title = "Burn these farmables?",
            lineColors = nil,
            danger = false,
            unlockAt = nil,
            lines = { table.concat(v169, ", "), "Burned farmables are gone for good. You get +" .. commas(v166) .. " Ember Points. (Gems are not touched.)" },
            confirmText = "Burn for +" .. shortNum(v166) .. " EP",
            icon = u168[1].id,

            onConfirm = function() -- Line: 707
                -- upvalues: u52 (ref), u168 (copy), u36 (ref), u45 (ref), u47 (ref), u46 (ref), u48 (ref), showToast (ref), u80 (ref)
                u52 = true;
                local v170 = {};

                for _, v in ipairs(u168) do
                    table.insert(v170, {
                        id = v.id,
                        count = v.count
                    });
                end;

                u36:FireServer("BurnItems", v170);
                u45 = {};
                u47 = 0;
                u46 = nil;
                u48 = "";
                task.delay(8, function() -- Line: 592
                    -- upvalues: u52 (ref), showToast (ref)
                    if u52 then
                        u52 = false;
                        showToast(false, "Couldn\'t reach the hearth. Nothing was spent, try again.");
                    end;
                end);
                u80();
            end
        };
        u73 = -1;
        u67 = true;
        GameAudio.Play("DialogOpen");
        u80();
    end;

    local function submitBuy(u171) -- Line: 718
        -- upvalues: u52 (ref), u39 (ref), PlayerPolicy (ref), LocalPlayer (copy), rewardStatus (copy), commas (ref), shortNum (ref), u36 (copy), showToast (copy), u80 (ref), u56 (ref), u73 (ref), u67 (ref), GameAudio (ref)
        if not u52 and u39 then
            local v172 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) and PlayerPolicy.IsBonfireBannerReward(u171.key);

            if not v172 then
                if not rewardStatus(u171).claimable then
                    return;
                end;

                local v173 = u171.tradeable and "Tradeable item, goes to your backpack." or ((u171.kind == "lunarium" or (u171.kind == "special_token" or u171.kind == "token")) and "Goes straight to your Banner wallet." or ((u171.kind == "scroll" or u171.kind == "treats") and "Added to your account right away." or "Permanent unlock on this account."));
                u56 = {
                    lineColors = nil,
                    danger = false,
                    unlockAt = nil,
                    title = "Claim " .. u171.name .. "?",
                    lines = { string.format("Costs %s EP. You have %s EP.", commas(u171.cost), commas(u39.ep or 0)), v173 },
                    confirmText = "Claim for " .. shortNum(u171.cost) .. " EP",
                    icon = u171.itemId,

                    onConfirm = function() -- Line: 729
                        -- upvalues: u52 (ref), u36 (ref), u171 (copy), showToast (ref), u80 (ref)
                        u52 = true;
                        u36:FireServer("Buy", u171.key);
                        task.delay(8, function() -- Line: 592
                            -- upvalues: u52 (ref), showToast (ref)
                            if u52 then
                                u52 = false;
                                showToast(false, "Couldn\'t reach the hearth. Nothing was spent, try again.");
                            end;
                        end);
                        u80();
                    end
                };
                u73 = -1;
                u67 = true;
                GameAudio.Play("DialogOpen");
                u80();
            end;
        end;
    end;

    local function quickEquip(p174) -- Line: 737
        -- upvalues: ClientSettings (ref), BroadcastBanner (ref), TopianNames (ref), LocalPlayer (copy), CosmeticStyles (ref), GameAudio (ref), showToast (copy)
        local v175 = p174.kind == "bubble" and "bs" or (p174.kind == "sb_style" and "sbs" or (p174.kind == "respawn_fx" and "rfx" or (p174.kind == "aura" and "au" or nil)));

        if not (v175 and p174.cosmeticId) then
            if p174.kind == "title" then
                showToast(true, "Wear titles from your Profile: wrench yourself, then Titles.");
            end;

            return;
        end;

        ClientSettings.Set(v175, p174.cosmeticId);

        if p174.kind == "sb_style" then
            BroadcastBanner.Preview(p174.cosmeticId, TopianNames.Get(LocalPlayer));
        elseif p174.kind == "respawn_fx" then
            local Respawn = CosmeticStyles.GetRespawn(p174.cosmeticId);

            if Respawn.sound then
                GameAudio.Play(Respawn.sound, nil, 0.8);
            else
                GameAudio.Play("SlotWin");
            end;
        else
            GameAudio.Play("Equip");
        end;

        showToast(true, p174.name .. " equipped!");
    end;

    local function switchTab(p176: string) -- Line: 756
        -- upvalues: u40 (ref), GameAudio (ref), u41 (ref), u47 (ref), u48 (ref), u51 (ref), u80 (ref)
        if u40 == p176 then
            return;
        end;

        GameAudio.Play("TabSwitch");

        if u40 == "burn" and u41 == "gems" then
            u47 = 0;
            u48 = "";
        end;

        u40 = p176;
        u51 = false;
        u80();
    end;

    local function rewardPreview(p177: userdata, u178: any, p179: number, p180: number) -- Line: 772
        -- upvalues: BonfireUiSprites (ref), CosmeticStyles (ref), animate (copy), BubbleSkins (ref), FONT_BODY (ref), FONT (ref), TopianNames (ref), LocalPlayer (copy), GrowtopiaText (ref), Color3_new_ret (ref), pixelButton (ref), Secondary (ref), BroadcastBanner (ref), AdventureTitle (ref), BonfireTitle (ref), HarvestBonfireConfig (ref), BonfireWearables (ref), u50 (ref), Color3_fromRGB_ret15 (ref), FONT_SEMI (ref), itemIcon (ref), commas (ref)
        local v181 = BonfireUiSprites.Frame("well", p177, "Preview");
        v181.Size = UDim2.fromOffset(p179, p180);
        v181.ClipsDescendants = true;
        local well = BonfireUiSprites.INSET.well;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Inner";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = v181;
        Frame3.Position = UDim2.fromOffset(well, well);
        Frame3.Size = UDim2.new(1, -well * 2, 1, -well * 2);
        local v182 = p179 - well * 2;
        local v183 = p180 - well * 2;
        local math_min_ret = math.min(v182 - 8, v183 - 4);
        local math_max_ret = math.max(24, math_min_ret);

        local function centered(p184: userdata, p185: number, p186: number?) -- Line: 783
            p184.AnchorPoint = Vector2.new(0.5, 0.5);
            p184.Position = UDim2.fromScale(0.5, p186 or 0.5);
            p184.Size = UDim2.fromOffset(p185, p185);
        end;

        if (u178.kind == "aura" or u178.kind == "respawn_fx") and u178.cosmeticId then
            local v187;

            if u178.kind == "aura" then
                v187 = CosmeticStyles.GetAura(u178.cosmeticId);
            else
                v187 = CosmeticStyles.GetRespawn(u178.cosmeticId);
            end;

            if v187 and (v187.backSheet and v187.frontSheet) then
                local v188 = u178.kind ~= "aura" and true or not v187.pixelated;
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Parent = Frame3;
                ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                ImageLabel.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
                animate(ImageLabel, v187.backSheet, v187.frames, v187.cols, v187.cellSize, v187.cellSize, v187.fps, 0, 0, v188);

                if u178.kind == "aura" then
                    local Frame4 = Instance.new("Frame");
                    Frame4.Name = "Avatar";
                    Frame4.BackgroundTransparency = 1;
                    Frame4.BorderSizePixel = 0;
                    Frame4.Parent = Frame3;
                    Frame4.BackgroundTransparency = 0;
                    Frame4.BackgroundColor3 = Color3.fromRGB(46, 36, 48);
                    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame4.Position = UDim2.fromScale(0.5, 0.62);
                    Frame4.Size = UDim2.fromOffset(math.round(math_max_ret * 0.22), (math.round(math_max_ret * 0.36)));
                end;

                local ImageLabel2 = Instance.new("ImageLabel");
                ImageLabel2.BackgroundTransparency = 1;
                ImageLabel2.Parent = Frame3;
                ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
                ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
                ImageLabel2.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
                animate(ImageLabel2, v187.frontSheet, v187.frames, v187.cols, v187.cellSize, v187.cellSize, v187.fps, 0, 0, v188);
            end;
        elseif u178.kind == "bubble" and u178.cosmeticId then
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "Bubble";
            Frame4.BackgroundTransparency = 1;
            Frame4.BorderSizePixel = 0;
            Frame4.Parent = Frame3;
            Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame4.Position = UDim2.fromScale(0.5, 0.5);
            Frame4.Size = UDim2.fromOffset(math.min(v182 - 16, 190), 52);
            local success, result = pcall(BubbleSkins.Build, u178.cosmeticId, Frame4);

            if success and result then
                local textHost = result.textHost;
                local color = result.text.color;
                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "Sample";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.Text = "Harvest Bonfire!";
                TextLabel.TextColor3 = color;
                TextLabel.TextSize = 14;
                TextLabel.FontFace = FONT_BODY or FONT;
                TextLabel.TextStrokeTransparency = 1;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel.Parent = textHost;
                TextLabel.Size = UDim2.fromScale(1, 1);
                TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            end;
        else
            if u178.kind == "sb_style" and u178.cosmeticId then
                local Broadcast = CosmeticStyles.GetBroadcast(u178.cosmeticId);
                local v189 = "`" .. Broadcast.frameColor;
                local v190 = "`" .. Broadcast.bodyColor;
                local v191 = v189 .. "** " .. ("`" .. Broadcast.tagColor) .. (not Broadcast.tag and "" or Broadcast.tag .. " ") .. "Super-Broadcast" .. v189 .. " from `w" .. TopianNames.Get(LocalPlayer) .. v189 .. " (in `$BONFIRE" .. v189 .. ") ** :" .. v190 .. " Burning seeds!";
                local v192 = GrowtopiaText.ToRichText(v191);

                if Broadcast.tag and Broadcast.gradientStops then
                    local v193 = CosmeticStyles.GradientRichText(Broadcast.tag .. " Super-Broadcast", Broadcast.gradientStops);
                    v192 = v192:gsub((Broadcast.tag .. " Super-Broadcast"):gsub("%[", "%%["):gsub("%]", "%%]"):gsub("%-", "%%-"), v193, 1);
                end;

                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "Sample";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.Text = "";
                TextLabel.TextColor3 = Color3_new_ret;
                TextLabel.TextSize = 12;
                TextLabel.FontFace = FONT_BODY or FONT;
                TextLabel.TextStrokeTransparency = 1;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel.Parent = Frame3;
                TextLabel.RichText = true;
                TextLabel.TextWrapped = true;
                TextLabel.TextTruncate = Enum.TextTruncate.None;
                TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel.Text = v192;
                TextLabel.Position = UDim2.fromOffset(4, 2);
                TextLabel.Size = UDim2.new(1, -8, 1, -38);
                local v194 = pixelButton(Frame3, "PreviewBanner", "Preview banner", Secondary, 12);
                v194.AnchorPoint = Vector2.new(0.5, 1);
                v194.Position = UDim2.new(0.5, 0, 1, -2);
                v194.Size = UDim2.fromOffset(132, 30);
                v194.Activated:Connect(function() -- Line: 846
                    -- upvalues: BroadcastBanner (ref), u178 (copy), TopianNames (ref), LocalPlayer (ref)
                    BroadcastBanner.Preview(u178.cosmeticId, TopianNames.Get(LocalPlayer));
                end);

                return;
            end;

            if u178.kind == "title" and u178.titleTier then
                local v195 = TopianNames.Get(LocalPlayer);

                if not AdventureTitle.Preview(Frame3, "bonfire" .. u178.titleTier, v195) then
                    BonfireTitle.AttachPreview(Frame3, u178.titleTier, v195, 16, true);
                end;
            else
                if u178.itemId == HarvestBonfireConfig.ITEMS.HEARTH_MONUMENT then
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.Parent = Frame3;
                    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                    ImageLabel.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
                    animate(ImageLabel, "harvest_monument_anim.png", 8, 4, 128, 128, 12, 0, 0, true);

                    return;
                end;

                if u178.itemId == HarvestBonfireConfig.ITEMS.ASHEN_CROWN then
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.ScaleType = Enum.ScaleType.Fit;
                    ImageLabel.Parent = Frame3;
                    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                    ImageLabel.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
                    animate(ImageLabel, BonfireWearables.CROWN_SHEET, 8, BonfireWearables.CROWN_COLS, BonfireWearables.CROWN_W, BonfireWearables.CROWN_H, 10, 0, 0, false);

                    return;
                end;

                if u178.itemId == HarvestBonfireConfig.ITEMS.LANTERN_CAPE then
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.ScaleType = Enum.ScaleType.Fit;
                    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                    local math_round_ret = math.round(math_max_ret * 1.42);
                    local math_min_ret2 = math.min(v182 - 8, math_round_ret);
                    local math_round_ret2 = math.round(math_min_ret2 * (BonfireWearables.CAPE_H / BonfireWearables.CAPE_W));
                    local math_min_ret3 = math.min(v183 - 4, math_round_ret2);
                    ImageLabel.Size = UDim2.fromOffset(math_min_ret2, math_min_ret3);
                    ImageLabel.Parent = Frame3;
                    animate(ImageLabel, BonfireWearables.CAPE_SHEET, #BonfireWearables.CAPE_PREVIEW_FRAMES, BonfireWearables.CAPE_COLS, BonfireWearables.CAPE_W, BonfireWearables.CAPE_H, 10, 0, 0, false, BonfireWearables.CAPE_PREVIEW_FRAMES);

                    return;
                end;

                if u178.itemId == HarvestBonfireConfig.ITEMS.SOLAR_PHOENIX_WINGS then
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.Parent = Frame3;

                    if not u50 then
                        local math_round_ret = math.round(math_max_ret * 1.16);
                        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                        ImageLabel.Position = UDim2.fromScale(0.5, 0.52);
                        ImageLabel.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
                        animate(ImageLabel, "solar_phoenix_wings_idle_3x3.png", 8, 3, 280, 280, 10, 0, 0, true);

                        return;
                    end;

                    local math_round_ret = math.round(math_max_ret * 1.18);
                    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                    ImageLabel.Position = UDim2.fromScale(0.5, 0.56);
                    ImageLabel.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
                    animate(ImageLabel, "solar_phoenix_fly_12f.png", 12, 4, 256, 256, 12, 0, 0, true);
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "MorphTag";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.Text = "AWAKENED PHOENIX";
                    TextLabel.TextColor3 = Color3_fromRGB_ret15;
                    TextLabel.TextSize = 10;
                    TextLabel.FontFace = FONT_SEMI or FONT;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel.Parent = Frame3;
                    TextLabel.Position = UDim2.fromOffset(4, 2);
                    TextLabel.Size = UDim2.new(1, -8, 0, 14);

                    return;
                end;

                if u178.itemId == HarvestBonfireConfig.ITEMS.SOLAR_REBIRTH_CREST then
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.Parent = Frame3;
                    local math_round_ret = math.round(math_max_ret * 1.18);
                    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                    ImageLabel.Position = UDim2.fromScale(0.5, 0.56);
                    ImageLabel.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
                    animate(ImageLabel, "solar_phoenix_fly_12f.png", 12, 4, 256, 256, 12, 0, 0, true);
                    local v196 = itemIcon(Frame3, u178.itemId, 28);
                    v196.AnchorPoint = Vector2.new(1, 1);
                    v196.Position = UDim2.new(1, -4, 1, -4);

                    return;
                end;

                if u178.itemId then
                    local math_min_ret2 = math.min(64, math_max_ret);
                    local v197 = itemIcon(Frame3, u178.itemId, math_min_ret2);
                    v197.AnchorPoint = Vector2.new(0.5, 0.5);
                    v197.Position = UDim2.fromScale(0.5, u178.itemCount and u178.itemCount > 1 and 0.42 or 0.5);

                    if u178.itemCount and u178.itemCount > 1 then
                        local v198 = "x" .. commas(u178.itemCount);
                        local TextLabel = Instance.new("TextLabel");
                        TextLabel.Name = "Amount";
                        TextLabel.BackgroundTransparency = 1;
                        TextLabel.Text = v198;
                        TextLabel.TextColor3 = Color3_fromRGB_ret15;
                        TextLabel.TextSize = 15;
                        TextLabel.FontFace = FONT_SEMI or FONT;
                        TextLabel.TextStrokeTransparency = 1;
                        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                        TextLabel.Parent = Frame3;
                        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
                        TextLabel.AnchorPoint = Vector2.new(0.5, 0);
                        TextLabel.Position = UDim2.new(0.5, 0, 0.42, math_min_ret2 / 2 + 2);
                        TextLabel.Size = UDim2.new(1, -8, 0, 20);
                    end;
                end;
            end;
        end;
    end;

    local function rememberScrolls() -- Line: 930
        -- upvalues: u58 (copy), u57 (copy)
        for i, v in pairs(u58) do
            if v.Parent then
                u57[i] = v.CanvasPosition;
            end;
        end;

        table.clear(u58);
    end;

    local function trackScroll(p199: string, p200: userdata, p201: number) -- Line: 937
        -- upvalues: u58 (copy), u57 (copy)
        p200.CanvasSize = UDim2.fromOffset(0, p201);
        u58[p199] = p200;
        local v202 = u57[p199];

        if v202 then
            local math_max_ret = math.max(0, p201 - p200.AbsoluteSize.Y);
            p200.CanvasPosition = Vector2.new(0, (math.clamp(v202.Y, 0, math_max_ret)));
        end;
    end;

    local function chip(p203: userdata, p204: string, p205: string, p206: boolean, p207: number, p208: number, p209: number, p210: number, p211: number, p212: string?, u213: function) -- Line: 947
        -- upvalues: BonfireUiSprites (ref), InventoryChrome (ref), GameConsole (ref), FONT (ref), GameAudio (ref)
        local v214;

        if p206 then
            v214 = InventoryChrome.ButtonColors.Primary;
        else
            v214 = InventoryChrome.ButtonColors.Secondary;
        end;

        local v215 = BonfireUiSprites.Frame("card", p203, p204, v214, "ImageButton");
        v215.Selectable = true;
        v215.Position = UDim2.fromOffset(p207, p208);
        v215.Size = UDim2.fromOffset(p209, p210);
        GameConsole.Pressable(v215);
        local v216;

        if p212 then
            local v217 = BonfireUiSprites.Icon(v215, p212, 18);
            v217.AnchorPoint = Vector2.new(0, 0.5);
            v217.Position = UDim2.new(0, 7, 0.5, -1);
            v216 = 29;
        else
            v216 = 8;
        end;

        local Text = InventoryChrome.ButtonColors.Text;
        local FONT2 = InventoryChrome.FONT;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Text";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Text = p205;
        TextLabel.TextColor3 = Text;
        TextLabel.TextSize = p211;
        TextLabel.FontFace = FONT2 or FONT;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.Parent = v215;
        TextLabel.Position = UDim2.fromOffset(v216, -1);
        TextLabel.Size = UDim2.new(1, -(v216 + 6), 1, 0);
        local v218;

        if p212 then
            v218 = Enum.TextXAlignment.Left;
        else
            v218 = Enum.TextXAlignment.Center;
        end;

        TextLabel.TextXAlignment = v218;
        v215.Activated:Connect(function() -- Line: 965
            -- upvalues: GameAudio (ref), u213 (copy)
            GameAudio.Play("Click");
            u213();
        end);

        return v215;
    end;

    local function hoverTint(u219: userdata, u220, u221) -- Line: 972
        u219.MouseEnter:Connect(function() -- Line: 973
            -- upvalues: u219 (copy), u221 (copy)
            u219.ImageColor3 = u221;
        end);
        u219.MouseLeave:Connect(function() -- Line: 974
            -- upvalues: u219 (copy), u220 (copy)
            u219.ImageColor3 = u220;
        end);
    end;

    local function wallet(p222: userdata, p223: string, p224: function, p225: string, p226, p227: number, p228: number, p229: number) -- Line: 977
        -- upvalues: BonfireUiSprites (ref), FONT_SEMI (ref), FONT (ref)
        local v230 = BonfireUiSprites.Frame("well", p222, p223);
        v230.AnchorPoint = Vector2.new(1, 0.5);
        v230.Position = UDim2.new(1, -p227, 0.5, 0);
        v230.Size = UDim2.fromOffset(p229, p228);
        local v231 = p228 - 12;
        local v232 = p224(v230, v231);
        v232.AnchorPoint = Vector2.new(0, 0.5);
        v232.Position = UDim2.new(0, 6, 0.5, 0);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Value";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Text = p225;
        TextLabel.TextColor3 = p226;
        TextLabel.TextSize = p228 < 34 and 13 or 15;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.Parent = v230;
        TextLabel.Position = UDim2.fromOffset(v231 + 11, 0);
        TextLabel.Size = UDim2.new(1, -(v231 + 17), 1, 0);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;

        return p227 + p229 + 6;
    end;

    u80 = function() -- Line: 994
        -- upvalues: u37 (ref), u68 (ref), DialogMotion (ref), u69 (ref), u74 (ref), u76 (ref), u77 (ref), u78 (ref), u58 (copy), u57 (copy), u59 (ref), u61 (ref), measure (copy), Frame2 (copy), BonfireUiSprites (ref), animate (copy), label (ref), Color3_fromRGB_ret15 (ref), FONT (ref), FONT_SEMI (ref), updateCountdown (copy), pixelButton (ref), Color3_fromRGB_ret13 (ref), cross (ref), GameAudio (ref), u81 (ref), u39 (ref), wallet (copy), shortNum (ref), commas (ref), PlayerPolicy (ref), LocalPlayer (copy), itemIcon (ref), Color3_fromRGB_ret20 (ref), Color3_fromRGB_ret17 (ref), u53 (ref), FONT_BODY (ref), Color3_fromRGB_ret12 (ref), u36 (copy), u80 (ref), computeStaged (copy), claimableCount (copy), u40 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret8 (ref), GameConsole (ref), hoverTint (copy), Color3_new_ret (ref), Color3_fromRGB_ret18 (ref), Color3_fromRGB_ret19 (ref), u41 (ref), u47 (ref), u48 (ref), u51 (ref), HarvestBonfireConfig (ref), chip (copy), u45 (ref), u46 (ref), Secondary (ref), u44 (ref), ItemAtlas (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret16 (ref), Disabled (ref), parseGemInput (ref), showToast (copy), Color3_fromRGB_ret22 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret21 (ref), u52 (ref), submitBurn (copy), eligibleById (copy), u2 (ref), u42 (ref), u43 (ref), rewardStatus (copy), u49 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), AssetImages (ref), CosmeticStyles (ref), isEquipped (copy), u50 (ref), u75 (ref), rewardPreview (copy), TextService (ref), Color3_fromRGB_ret14 (ref), quickEquip (copy), submitBuy (copy), closeSheet (copy), Color3_fromRGB_ret23 (ref), Color3_fromRGB_ret7 (ref), u54 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret11 (ref), u70 (ref), u71 (ref), u72 (ref), u56 (ref), closeConfirm (copy), syncConfirmLock (copy), u67 (ref), GuiService (ref), UserInputService (ref)
        if not u37 then
            return;
        end;

        if u68 then
            DialogMotion.Stop(u68);
            u68 = nil;
            u69 = nil;
            u74 = false;
        end;

        if u76 then
            DialogMotion.Stop(u76);
            u76 = nil;
            u77 = nil;
            u78 = false;
        end;

        for i, v in pairs(u58) do
            if v.Parent then
                u57[i] = v.CanvasPosition;
            end;
        end;

        table.clear(u58);
        u59 = {};
        u61 = nil;
        local v233, v234 = measure();
        Frame2:ClearAllChildren();
        local v235 = v234 < 430 and true or v233 < 860;
        local v236 = v233 < 700;
        local v237 = v235 and 6 or 8;
        local v238 = v235 and 40 or 50;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Header";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.Size = UDim2.new(1, 0, 0, v238);
        local v239 = v238 - 2;
        local v240 = BonfireUiSprites.Logo(Frame3, v239);
        v240.Position = UDim2.fromOffset(0, 0);
        animate(v240, nil, BonfireUiSprites.LOGO_FRAMES, 4, 48, 48, 7);
        local v241 = v239 + 6;
        local v242 = v238 - 6;
        local v243 = label(Frame3, "Title", v236 and "HARVEST BONFIRE" or "GREAT HARVEST BONFIRE", Color3_fromRGB_ret15, v235 and 17 or 21, FONT, true);
        v243.Position = UDim2.fromOffset(v241, v235 and -1 or 2);
        local v244;

        if v235 then
            v244 = v238;
        else
            v244 = v238 * 0.56;
        end;

        v243.Size = UDim2.fromOffset(v236 and 170 or 300, v244);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Countdown";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Text = "";
        TextLabel.TextColor3 = Color3_fromRGB_ret15;
        TextLabel.TextSize = v235 and 12 or 13;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.Parent = Frame3;

        if v235 then
            TextLabel.Position = UDim2.fromOffset(v241 + (v236 and 176 or 262), 0);
            TextLabel.Size = UDim2.fromOffset(150, v238);
        else
            TextLabel.Position = UDim2.fromOffset(v241 + 1, (math.floor(v238 * 0.56)));
            TextLabel.Size = UDim2.fromOffset(300, (math.floor(v238 * 0.4)));
        end;

        u61 = TextLabel;
        updateCountdown();
        local v245 = pixelButton(Frame3, "Close", "", Color3_fromRGB_ret13, 14);
        v245.AnchorPoint = Vector2.new(1, 0.5);
        v245.Position = UDim2.new(1, 0, 0.5, 0);
        v245.Size = UDim2.fromOffset(v242 + 4, v242);
        cross(v245);
        v245.Activated:Connect(function() -- Line: 1050
            -- upvalues: GameAudio (ref), u81 (ref)
            GameAudio.Play("Click");
            u81.Close();
        end);

        if u39 then
            local v246 = v238 - 8;

            local function v249(p247, p248) -- Line: 1058
                -- upvalues: BonfireUiSprites (ref)
                return BonfireUiSprites.Icon(p247, "coin", p248);
            end;

            local v250;

            if v236 then
                v250 = shortNum(u39.ep or 0);
            else
                v250 = commas(u39.ep or 0);
            end;

            local v251 = wallet(Frame3, "EPWallet", v249, v250 .. " EP", Color3_fromRGB_ret15, v242 + 12, v246, v236 and 112 or 150);

            if not v236 then
                if not PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) then
                    v251 = wallet(Frame3, "LunariumWallet", function(p252, p253) -- Line: 1062
                        -- upvalues: itemIcon (ref)
                        return itemIcon(p252, 9508, p253);
                    end, commas(u39.lunarium or 0), Color3_fromRGB_ret20, v251, v246, 124);
                end;

                if v233 > 1000 then
                    wallet(Frame3, "GemWallet", function(p254, p255) -- Line: 1066
                        -- upvalues: itemIcon (ref)
                        return itemIcon(p254, 112, p255);
                    end, commas(u39.gems or 0), Color3_fromRGB_ret17, v251, v246, 140);
                end;
            end;
        end;

        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Divider";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = Frame2;
        Frame4.BackgroundTransparency = 0;
        Frame4.BackgroundColor3 = Color3.fromRGB(20, 7, 6);
        Frame4.Position = UDim2.fromOffset(0, v238 + 2);
        Frame4.Size = UDim2.new(1, 0, 0, 2);
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Highlight";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = Frame4;
        Frame5.BackgroundTransparency = 0;
        Frame5.BackgroundColor3 = Color3.fromRGB(90, 40, 28);
        Frame5.Position = UDim2.fromOffset(0, 2);
        Frame5.Size = UDim2.new(1, 0, 0, 1);
        local v256 = v238 + 8;
        local v257 = v234 - v256;

        if not u39 then
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Loading";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.Parent = Frame2;
            Frame6.Position = UDim2.fromOffset(0, v256);
            Frame6.Size = UDim2.new(1, 0, 0, v257);
            local v258;

            if u53 then
                v258 = BonfireUiSprites.ColdCampfire(Frame6, 72);
            else
                v258 = BonfireUiSprites.Logo(Frame6, 72);
            end;

            v258.AnchorPoint = Vector2.new(0.5, 1);
            v258.Position = UDim2.new(0.5, 0, 0.5, -6);

            if not u53 then
                animate(v258, nil, 4, 4, 48, 48, 7);
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Text";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.Text = u53 and "Couldn\'t reach the Great Harvest Bonfire." or "Lighting the hearth...";
            TextLabel2.TextColor3 = Color3_fromRGB_ret17;
            TextLabel2.TextSize = 16;
            TextLabel2.FontFace = FONT_BODY or FONT;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.Parent = Frame6;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.AnchorPoint = Vector2.new(0.5, 0);
            TextLabel2.Position = UDim2.new(0.5, 0, 0.5, 2);
            TextLabel2.Size = UDim2.fromOffset(420, 24);

            if u53 then
                local v259 = pixelButton(Frame6, "Retry", "Try again", Color3_fromRGB_ret12, 15);
                v259.AnchorPoint = Vector2.new(0.5, 0);
                v259.Position = UDim2.new(0.5, 0, 0.5, 34);
                v259.Size = UDim2.fromOffset(160, 44);
                v259.Activated:Connect(function() -- Line: 1106
                    -- upvalues: u53 (ref), u36 (ref), u80 (ref)
                    u53 = false;
                    u36:FireServer("Get");
                    u80();
                end);
            end;

            return;
        end;

        local u260 = u39;
        local v261 = v236 and 58 or (v235 and 160 or 196);
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Rail";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.Parent = Frame2;
        Frame6.Position = UDim2.fromOffset(0, v256);
        Frame6.Size = UDim2.fromOffset(v261, v257);
        local v262 = v235 and 44 or 52;
        local v263 = typeof(u260.eligible) == "table" and #u260.eligible or 0;
        local _, v264 = computeStaged();
        local v265 = claimableCount();
        local v266 = {};
        local v267 = {
            id = "burn",
            label = "Burn Fuel",
            icon = "flame"
        };
        local v268;

        if v264 > 0 then
            v268 = v264 .. " queued";
        else
            v268 = not u260.active and "Closed" or v263 .. " stacks";
        end;

        v267.badge = v268;
        v267.hot = v264 > 0;
        v266[1], v266[2], v266[3] = v267, {
    id = "exchange",
    label = "Exchange",
    icon = "gift",
    badge = v265 <= 0 and "Rewards" or v265 .. " ready",
    hot = v265 > 0
}, {
    id = "board",
    label = "Top Burners",
    icon = "trophy",
    hot = false,
    badge = (u260.rank or 0) <= 0 and "Unranked" or "You: #" .. u260.rank
};
        local v269 = 0;

        for i, v in ipairs(v266) do
            local v270 = u40 == v.id;
            local v271;

            if v270 then
                v271 = Color3_fromRGB_ret9;
            else
                v271 = Color3_fromRGB_ret8;
            end;

            local v272 = BonfireUiSprites.Frame("card", Frame6, "Nav_" .. v.id, v271, "ImageButton");
            v272.Selectable = true;
            v272.Position = UDim2.fromOffset(0, v269);
            v272.Size = UDim2.fromOffset(v261, v262);
            GameConsole.Pressable(v272);

            if not v270 then
                hoverTint(v272, Color3_fromRGB_ret8, Color3.fromRGB(156, 62, 46));
            end;

            local v273 = v235 and 26 or 30;
            local v274 = BonfireUiSprites.Icon(v272, v.icon, v273);
            v274.AnchorPoint = Vector2.new(v236 and 0.5 or 0, 0.5);
            local v275;

            if v236 then
                v275 = UDim2.new(0.5, 0, 0.5, -1);
            else
                v275 = UDim2.new(0, 8, 0.5, -1);
            end;

            v274.Position = v275;

            if v236 then
                if v.hot then
                    local Frame7 = Instance.new("Frame");
                    Frame7.Name = "Dot";
                    Frame7.BackgroundTransparency = 1;
                    Frame7.BorderSizePixel = 0;
                    Frame7.Parent = v272;
                    Frame7.BackgroundTransparency = 0;
                    Frame7.BackgroundColor3 = Color3_fromRGB_ret15;
                    Frame7.Position = UDim2.new(1, -12, 0, 6);
                    Frame7.Size = UDim2.fromOffset(7, 7);
                end;
            else
                local v276 = v273 + 8 + 7;
                local v277;

                if v270 then
                    v277 = Color3_new_ret;
                else
                    v277 = Color3_fromRGB_ret17;
                end;

                local v278 = label(v272, "Label", v.label, v277, v235 and 14 or 16, FONT_SEMI, v270);
                v278.Position = UDim2.fromOffset(v276, v235 and 4 or 6);
                v278.Size = UDim2.new(1, -(v276 + 6), 0, v235 and 18 or 20);
                local badge = v.badge;
                local v279;

                if v.hot then
                    v279 = Color3_fromRGB_ret15;
                elseif v270 then
                    v279 = Color3.fromRGB(255, 230, 200);
                else
                    v279 = Color3_fromRGB_ret18;
                end;

                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Badge";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Text = badge;
                TextLabel2.TextColor3 = v279;
                TextLabel2.TextSize = v235 and 11 or 12;
                TextLabel2.FontFace = FONT_BODY or FONT;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Parent = v272;
                TextLabel2.Position = UDim2.fromOffset(v276, v235 and 22 or 27);
                TextLabel2.Size = UDim2.new(1, -(v276 + 6), 0, 15);
                local v280 = tostring(i);
                local v281;

                if v270 then
                    v281 = Color3.fromRGB(255, 220, 190);
                else
                    v281 = Color3_fromRGB_ret19;
                end;

                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Key";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.Text = v280;
                TextLabel3.TextColor3 = v281;
                TextLabel3.TextSize = 11;
                TextLabel3.FontFace = FONT_SEMI or FONT;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel3.Parent = v272;
                TextLabel3.AnchorPoint = Vector2.new(1, 0);
                TextLabel3.Position = UDim2.new(1, -7, 0, 4);
                TextLabel3.Size = UDim2.fromOffset(12, 14);
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
            end;

            v272.Activated:Connect(function() -- Line: 1169
                -- upvalues: v (copy), u40 (ref), GameAudio (ref), u41 (ref), u47 (ref), u48 (ref), u51 (ref), u80 (ref)
                local id = v.id;

                if u40 == id then
                    return;
                end;

                GameAudio.Play("TabSwitch");

                if u40 == "burn" and u41 == "gems" then
                    u47 = 0;
                    u48 = "";
                end;

                u40 = id;
                u51 = false;
                u80();
            end);
            v269 = v269 + (v262 + v237);
        end;

        local v282 = u260.globalStage or 1;
        local nextStageNeed = u260.nextStageNeed;
        local v283 = HarvestBonfireConfig.GLOBAL_STAGES[v282] and (HarvestBonfireConfig.GLOBAL_STAGES[v282].need or 0) or 0;
        local v284 = (not nextStageNeed or v283 >= nextStageNeed) and 1 or math.clamp(((u260.globalEp or 0) - v283) / (nextStageNeed - v283), 0, 1);
        local v285 = v269 + 2;
        local v286 = v257 - v285;

        if v236 or v286 < 74 then
            if v236 and v286 >= 44 then
                local v287 = BonfireUiSprites.Frame("well", Frame6, "FlameMeter");
                v287.Position = UDim2.fromOffset(0, v285);
                v287.Size = UDim2.fromOffset(v261, 44);
                local v288 = BonfireUiSprites.Icon(v287, "flame", 20);
                v288.AnchorPoint = Vector2.new(0.5, 0);
                v288.Position = UDim2.new(0.5, 0, 0, 5);
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Stage";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Text = v282 .. "/5";
                TextLabel2.TextColor3 = Color3_fromRGB_ret15;
                TextLabel2.TextSize = 11;
                TextLabel2.FontFace = FONT_SEMI or FONT;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Parent = v287;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel2.Position = UDim2.fromOffset(0, 25);
                TextLabel2.Size = UDim2.new(1, 0, 0, 13);
            end;
        else
            local v289 = BonfireUiSprites.Frame("well", Frame6, "FlameMeter");
            local v290 = v235 and 92 or 118;
            local v291;

            if v290 <= v286 then
                v291 = u260.nextStageLine ~= nil;
            else
                v291 = false;
            end;

            local v292 = not v291 and 74 or v290;
            v289.Position = UDim2.fromOffset(0, v285);
            v289.Size = UDim2.fromOffset(v261, v292);
            local v293 = BonfireUiSprites.INSET.well + 2;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Head";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.Text = "GLOBAL FLAME";
            TextLabel2.TextColor3 = Color3_fromRGB_ret18;
            TextLabel2.TextSize = 11;
            TextLabel2.FontFace = FONT_SEMI or FONT;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.Parent = v289;
            TextLabel2.Position = UDim2.fromOffset(v293, v293 - 2);
            TextLabel2.Size = UDim2.new(1, -v293 * 2, 0, 14);
            local string_format_ret = string.format("%d/5", v282);
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Stage";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.Text = string_format_ret;
            TextLabel3.TextColor3 = Color3_fromRGB_ret15;
            TextLabel3.TextSize = 12;
            TextLabel3.FontFace = FONT_SEMI or FONT;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.Parent = v289;
            TextLabel3.AnchorPoint = Vector2.new(1, 0);
            TextLabel3.Position = UDim2.new(1, -v293, 0, v293 - 2);
            TextLabel3.Size = UDim2.fromOffset(40, 14);
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
            local math_floor_ret = math.floor((v261 - v293 * 2 - 16) / 5);
            local math_min_ret = math.min(22, math_floor_ret);
            local math_floor_ret2 = math.floor((v261 - v293 * 2 - math_min_ret * 5) / 4);

            for i = 1, 5 do
                local v294 = BonfireUiSprites.Icon(v289, "flame", math_min_ret, "Pip" .. i);
                v294.Position = UDim2.fromOffset(v293 + (i - 1) * (math_min_ret + math_floor_ret2), v293 + 14);
                local v295;

                if v282 < i then
                    v294.ImageColor3 = Color3.fromRGB(70, 56, 56);
                    v294.ImageTransparency = 0.25;
                    v295 = i;
                else
                    v295 = i;
                end;
            end;

            local v296 = v293 + 16 + math_min_ret + 4;
            local v297 = BonfireUiSprites.Frame("well", v289, "Track");
            v297.SliceScale = 1;
            v297.Position = UDim2.fromOffset(v293, v296);
            v297.Size = UDim2.new(1, -v293 * 2, 0, 12);
            local v298 = BonfireUiSprites.Frame("bar", v297, "Fill");
            v298.SliceScale = 1;
            v298.Position = UDim2.fromOffset(2, 2);
            v298.Size = UDim2.new(math.max(0.04, v284), -4, 1, -4);
            local v299 = tostring(u260.stageName or "Bonfire Lit");
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "StageName";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.Text = v299;
            TextLabel4.TextColor3 = Color3_fromRGB_ret17;
            TextLabel4.TextSize = 11;
            TextLabel4.FontFace = FONT_SEMI or FONT;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.Parent = v289;
            TextLabel4.Position = UDim2.fromOffset(v293, v296 + 13);
            TextLabel4.Size = UDim2.new(1, -v293 * 2, 0, 14);

            if v291 then
                local v300 = "Next: " .. tostring(u260.nextStageLine);
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "Next";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.Text = v300;
                TextLabel5.TextColor3 = Color3_fromRGB_ret19;
                TextLabel5.TextSize = 11;
                TextLabel5.FontFace = FONT_BODY or FONT;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.Parent = v289;
                TextLabel5.TextWrapped = true;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel5.Position = UDim2.fromOffset(v293, v296 + 28);
                TextLabel5.Size = UDim2.new(1, -v293 * 2, 0, v292 - v296 - 28 - v293);
            end;

            local v301 = v285 + v292 + v237;

            if v257 - v301 >= 52 then
                local v302 = BonfireUiSprites.Frame("well", Frame6, "MyBurn");
                v302.Position = UDim2.fromOffset(0, v301);
                v302.Size = UDim2.fromOffset(v261, 52);
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "Head";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.Text = "YOUR SEASON BURN";
                TextLabel5.TextColor3 = Color3_fromRGB_ret18;
                TextLabel5.TextSize = 10;
                TextLabel5.FontFace = FONT_SEMI or FONT;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.Parent = v302;
                TextLabel5.Position = UDim2.fromOffset(v293, v293 - 2);
                TextLabel5.Size = UDim2.new(1, -v293 * 2, 0, 13);
                BonfireUiSprites.Icon(v302, "coin", 16).Position = UDim2.fromOffset(v293, v293 + 13);
                local v303 = commas(u260.seasonScore or 0) .. " EP";
                local TextLabel6 = Instance.new("TextLabel");
                TextLabel6.Name = "Value";
                TextLabel6.BackgroundTransparency = 1;
                TextLabel6.Text = v303;
                TextLabel6.TextColor3 = Color3_fromRGB_ret15;
                TextLabel6.TextSize = 14;
                TextLabel6.FontFace = FONT or FONT;
                TextLabel6.TextStrokeTransparency = 1;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel6.Parent = v302;
                TextLabel6.Position = UDim2.fromOffset(v293 + 20, v293 + 12);
                TextLabel6.Size = UDim2.new(1, -(v293 * 2 + 20), 0, 18);
            end;
        end;

        local v304 = v261 + v237 + 2;
        local v305 = v233 - v304;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Main";
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.Parent = Frame2;
        Frame7.Position = UDim2.fromOffset(v304, v256);
        Frame7.Size = UDim2.fromOffset(v305, v257);
        local v306 = v235 and 32 or 38;
        local v307 = v235 and 12 or 13;

        if u40 == "burn" then
            if u260.active then
                local v308 = 0;

                for _, v in ipairs({
                    {
                        id = "all",
                        label = "All",
                        icon = nil
                    },
                    {
                        id = "seeds",
                        icon = "seed",
                        label = v236 and "Seeds" or "Seeds 2x"
                    },
                    {
                        id = "blocks",
                        label = "Blocks",
                        icon = "block"
                    },
                    {
                        id = "gems",
                        label = "Gems",
                        icon = nil
                    }
                }) do
                    local v309 = v.id == "gems" and not v236 and 86 or (v.id == "all" and 54 or (v236 and 78 or (v.id == "seeds" and 108 or 92)));
                    local v310 = chip(Frame7, "Filter_" .. v.id, v.label, u41 == v.id, v308, 0, v309, v306, v307, v.icon, function() -- Line: 1300
                        -- upvalues: v (copy), u41 (ref), u47 (ref), u48 (ref), u45 (ref), u46 (ref), u80 (ref)
                        local id = v.id;

                        if u41 ~= id then
                            if u41 == "gems" and id ~= "gems" then
                                u47 = 0;
                                u48 = "";
                            elseif u41 ~= "gems" and id == "gems" then
                                u45 = {};
                                u46 = nil;
                            end;

                            u41 = id;
                        end;

                        u80();
                    end);

                    if v.id == "gems" then
                        local v311 = itemIcon(v310, 112, 16);
                        v311.AnchorPoint = Vector2.new(0, 0.5);
                        v311.Position = UDim2.new(0, 8, 0.5, -1);
                        local Text = v310:FindFirstChild("Text");

                        if Text then
                            Text.Position = UDim2.fromOffset(28, -1);
                            Text.Size = UDim2.new(1, -34, 1, 0);
                            Text.TextXAlignment = Enum.TextXAlignment.Left;
                        end;
                    end;

                    v308 = v308 + (v309 + 4);
                end;

                if u41 ~= "gems" then
                    local v312 = pixelButton(Frame7, "AddAll", "Add all", Secondary, v307);
                    local v313 = v236 and 70 or 88;
                    v312.Position = UDim2.fromOffset(v305 - v313, 0);
                    v312.Size = UDim2.fromOffset(v313, v306);
                    local v314 = v305 - (v313 + 6);
                    v312.Activated:Connect(function() -- Line: 1325
                        -- upvalues: GameAudio (ref), u44 (ref), u260 (copy), u41 (ref), ItemAtlas (ref), u45 (ref), u80 (ref)
                        GameAudio.Play("Click");
                        local string_lower_ret = string.lower(u44);

                        for _, v in ipairs(u260.eligible or {}) do
                            local v315;

                            if u41 == "all" then
                                v315 = true;
                            else
                                v315 = u41 == "seeds" and v.isSeed;

                                if not v315 then
                                    if u41 == "blocks" then
                                        v315 = not v.isSeed;
                                    else
                                        v315 = false;
                                    end;
                                end;
                            end;

                            local v316 = ItemAtlas[v.id];
                            local string_lower_ret2 = string.lower(not v316 and "" or v316.name);

                            if v315 and (string_lower_ret == "" or string.find(string_lower_ret2, string_lower_ret, 1, true)) then
                                u45[v.id] = v.count;
                            end;
                        end;

                        u80();
                    end);
                    local math_min_ret = math.min(220, v314 - v308 - 6);

                    if math_min_ret >= 120 then
                        local v317 = BonfireUiSprites.Frame("well", Frame7, "Search");
                        v317.Position = UDim2.fromOffset(v314 - math_min_ret, 0);
                        v317.Size = UDim2.fromOffset(math_min_ret, v306);
                        local v318 = BonfireUiSprites.Icon(v317, "search", 16);
                        v318.AnchorPoint = Vector2.new(0, 0.5);
                        v318.Position = UDim2.new(0, 7, 0.5, 0);
                        local TextBox = Instance.new("TextBox");
                        TextBox.Name = "Box";
                        TextBox.BackgroundTransparency = 1;
                        TextBox.Position = UDim2.fromOffset(27, 0);
                        TextBox.Size = UDim2.new(1, -33, 1, 0);
                        TextBox.FontFace = FONT_BODY;
                        TextBox.TextSize = 13;
                        TextBox.TextColor3 = Color3_new_ret;
                        TextBox.PlaceholderText = "Search fuel...";
                        TextBox.PlaceholderColor3 = Color3_fromRGB_ret19;
                        TextBox.TextXAlignment = Enum.TextXAlignment.Left;
                        TextBox.ClearTextOnFocus = false;
                        TextBox.Text = u44;
                        TextBox.Parent = v317;
                        TextBox.FocusLost:Connect(function() -- Line: 1358
                            -- upvalues: u44 (ref), TextBox (copy), u80 (ref)
                            if u44 ~= TextBox.Text then
                                u44 = TextBox.Text;
                                u80();
                            end;
                        end);
                    end;
                end;

                local v319 = v306 + v237;
                local featuredBlockId = u260.featuredBlockId;

                if typeof(featuredBlockId) == "number" and not v235 then
                    local v320 = BonfireUiSprites.Frame("card", Frame7, "Featured", Color3_fromRGB_ret4);
                    v320.Position = UDim2.fromOffset(0, v319);
                    v320.Size = UDim2.new(1, 0, 0, 30);
                    local v321 = BonfireUiSprites.Icon(v320, "star", 18);
                    v321.AnchorPoint = Vector2.new(0, 0.5);
                    v321.Position = UDim2.new(0, 7, 0.5, -1);
                    local v322 = itemIcon(v320, featuredBlockId, 20);
                    v322.AnchorPoint = Vector2.new(0, 0.5);
                    v322.Position = UDim2.new(0, 29, 0.5, -1);
                    local v323 = ItemAtlas[featuredBlockId];
                    local v324 = "Today\'s bonus: " .. (not v323 and "Featured crop" or v323.name) .. " blocks and seeds give +50% EP";
                    local TextLabel2 = Instance.new("TextLabel");
                    TextLabel2.Name = "Text";
                    TextLabel2.BackgroundTransparency = 1;
                    TextLabel2.Text = v324;
                    TextLabel2.TextColor3 = Color3_new_ret;
                    TextLabel2.TextSize = 13;
                    TextLabel2.FontFace = FONT_SEMI or FONT;
                    TextLabel2.TextStrokeTransparency = 1;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel2.Parent = v320;
                    TextLabel2.Position = UDim2.fromOffset(55, -1);
                    TextLabel2.Size = UDim2.new(1, -62, 1, 0);
                    v319 = v319 + (v237 + 30);
                end;

                local v325 = v235 and 50 or 58;
                local v326 = v257 - v319 - v325 - v237;
                local v327 = BonfireUiSprites.Frame("well", Frame7, "FuelArea");
                v327.Position = UDim2.fromOffset(0, v319);
                v327.Size = UDim2.new(1, 0, 0, v326);
                local well = BonfireUiSprites.INSET.well;
                local v328 = v305 - well * 2;
                local v329 = v326 - well * 2;

                if u41 == "gems" then
                    local ScrollingFrame = Instance.new("ScrollingFrame");
                    ScrollingFrame.Name = "Gems";
                    ScrollingFrame.BackgroundTransparency = 1;
                    ScrollingFrame.BorderSizePixel = 0;
                    ScrollingFrame.ScrollBarThickness = 6;
                    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret16;
                    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
                    ScrollingFrame.CanvasSize = UDim2.new();
                    ScrollingFrame.Selectable = false;
                    ScrollingFrame.Parent = v327;
                    ScrollingFrame.Position = UDim2.fromOffset(well, well);
                    ScrollingFrame.Size = UDim2.new(1, -well * 2, 1, -well * 2);
                    local math_floor_ret = math.floor(u260.gems or 0);
                    local math_max_ret = math.max(0, math_floor_ret);
                    local u330 = math_max_ret - math_max_ret % HarvestBonfireConfig.GEM_DIVISOR;
                    local v331 = u330 // HarvestBonfireConfig.GEM_DIVISOR;
                    local math_max_ret2 = math.max(160, v328 - 10);
                    itemIcon(ScrollingFrame, 112, 28).Position = UDim2.fromOffset(6, 6);
                    local v332 = "You have " .. commas(math_max_ret) .. " Gems";
                    local TextLabel2 = Instance.new("TextLabel");
                    TextLabel2.Name = "Balance";
                    TextLabel2.BackgroundTransparency = 1;
                    TextLabel2.Text = v332;
                    TextLabel2.TextColor3 = Color3_fromRGB_ret17;
                    TextLabel2.TextSize = 15;
                    TextLabel2.FontFace = FONT or FONT;
                    TextLabel2.TextStrokeTransparency = 1;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel2.Parent = ScrollingFrame;
                    TextLabel2.Position = UDim2.fromOffset(42, 4);
                    TextLabel2.Size = UDim2.fromOffset(math_max_ret2 - 48, 18);
                    local string_format_ret = string.format("%s Gems = 1 EP (min %s)  |  Wallet max: +%s EP", commas(HarvestBonfireConfig.GEM_DIVISOR), commas(HarvestBonfireConfig.MIN_GEM_BURN), commas(v331));
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Rate";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.Text = string_format_ret;
                    TextLabel3.TextColor3 = Color3_fromRGB_ret15;
                    TextLabel3.TextSize = 12;
                    TextLabel3.FontFace = FONT_BODY or FONT;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel3.Parent = ScrollingFrame;
                    TextLabel3.Position = UDim2.fromOffset(42, 22);
                    TextLabel3.Size = UDim2.fromOffset(math_max_ret2 - 48, 15);
                    local math_floor_ret2 = math.floor((math_max_ret2 - 12 - 30) / 6);
                    local math_clamp_ret = math.clamp(math_floor_ret2, 62, 108);
                    local v333 = 6;
                    local v334 = 44;

                    for _, v in ipairs({ {
                            amount = 5000,
                            label = "+5k"
                        }, {
                            amount = 25000,
                            label = "+25k"
                        }, {
                            amount = 100000,
                            label = "+100k"
                        }, {
                            amount = 1000000,
                            label = "+1M"
                        }, {
                            amount = 5000000,
                            label = "+5M"
                        } }) do
                        local u335 = math_max_ret - u47 >= v.amount;
                        local v336;

                        if u335 then
                            v336 = Secondary;
                        else
                            v336 = Disabled;
                        end;

                        local v337 = pixelButton(ScrollingFrame, "Add" .. v.amount, v.label, v336, 14);
                        v337.Position = UDim2.fromOffset(v333, v334);
                        v337.Size = UDim2.fromOffset(math_clamp_ret, 44);
                        v337.Activated:Connect(function() -- Line: 1438
                            -- upvalues: u335 (copy), GameAudio (ref), u47 (ref), u330 (copy), v (copy), HarvestBonfireConfig (ref), u48 (ref), u80 (ref)
                            if not u335 then
                                return;
                            end;

                            GameAudio.Play("Click");
                            u47 = math.min(u330, u47 + v.amount);
                            u47 = u47 - u47 % HarvestBonfireConfig.GEM_DIVISOR;
                            u48 = u47 <= 0 and "" or tostring(u47);
                            u80();
                        end);
                        v333 = v333 + (math_clamp_ret + 6);

                        if math_max_ret2 < v333 + math_clamp_ret then
                            v334 = v334 + 50;
                            v333 = 6;
                        end;
                    end;

                    local v338 = pixelButton(ScrollingFrame, "ClearGems", "Reset", Disabled, 14);
                    v338.Position = UDim2.fromOffset(v333, v334);
                    v338.Size = UDim2.fromOffset(math_clamp_ret, 44);
                    v338.Activated:Connect(function() -- Line: 1452
                        -- upvalues: GameAudio (ref), u47 (ref), u48 (ref), u80 (ref)
                        GameAudio.Play("Click");
                        u47 = 0;
                        u48 = "";
                        u80();
                    end);
                    local v339 = v334 + 44 + 8;
                    local math_min_ret = math.min(280, math_max_ret2 - 12 - 78 - 6);
                    local math_max_ret3 = math.max(120, math_min_ret);
                    local v340 = BonfireUiSprites.Frame("well", ScrollingFrame, "CustomGemsWell");
                    v340.Position = UDim2.fromOffset(6, v339);
                    v340.Size = UDim2.fromOffset(math_max_ret3, 44);
                    local TextBox = Instance.new("TextBox");
                    TextBox.Name = "CustomGemsBox";
                    TextBox.BackgroundTransparency = 1;
                    TextBox.Position = UDim2.fromOffset(10, 0);
                    TextBox.Size = UDim2.new(1, -20, 1, 0);
                    TextBox.FontFace = FONT_SEMI;
                    TextBox.TextSize = 13;
                    TextBox.TextColor3 = Color3_new_ret;
                    TextBox.PlaceholderText = "Type amount (e.g. 50k, 250000)";
                    TextBox.PlaceholderColor3 = Color3_fromRGB_ret19;
                    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
                    TextBox.ClearTextOnFocus = false;
                    TextBox.Text = u48;
                    TextBox.Parent = v340;

                    local function applyCustomInput() -- Line: 1481
                        -- upvalues: u48 (ref), TextBox (copy), parseGemInput (ref), u47 (ref), u80 (ref), showToast (ref), u330 (copy), HarvestBonfireConfig (ref), commas (ref)
                        u48 = TextBox.Text;
                        local v341 = parseGemInput(u48);

                        if not v341 then
                            if u48:gsub("%s+", "") ~= "" then
                                showToast(false, "Enter a Gem number like 50000 or 100k.");

                                return;
                            end;

                            u47 = 0;
                            u80();

                            return;
                        end;

                        local math_min_ret2 = math.min(v341, u330);
                        local v342 = math_min_ret2 - math_min_ret2 % HarvestBonfireConfig.GEM_DIVISOR;

                        if v342 < HarvestBonfireConfig.MIN_GEM_BURN then
                            u47 = 0;
                            showToast(false, string.format("Minimum Gem burn is %s Gems.", commas(HarvestBonfireConfig.MIN_GEM_BURN)));
                            u80();

                            return;
                        end;

                        u47 = v342;
                        u48 = tostring(v342);
                        u80();
                    end;

                    TextBox.FocusLost:Connect(function(p343) -- Line: 1506
                        -- upvalues: applyCustomInput (copy), u48 (ref), TextBox (copy)
                        if p343 then
                            applyCustomInput();

                            return;
                        end;

                        u48 = TextBox.Text;
                    end);
                    local v344 = pixelButton(ScrollingFrame, "SetCustomGems", "Set", Secondary, 14);
                    v344.Position = UDim2.fromOffset(math_max_ret3 + 6 + 6, v339);
                    v344.Size = UDim2.fromOffset(78, 44);
                    v344.Activated:Connect(function() -- Line: 1517
                        -- upvalues: GameAudio (ref), applyCustomInput (copy)
                        GameAudio.Play("Click");
                        applyCustomInput();
                    end);
                    local v345 = v339 + 44 + 8;
                    local math_max_ret4 = math.max(0, math_max_ret - u47);
                    local v346;

                    if u47 >= HarvestBonfireConfig.MIN_GEM_BURN then
                        v346 = string.format("Queued: %s Gems -> +%s EP  |  Remaining: %s Gems", commas(u47), commas(u47 // HarvestBonfireConfig.GEM_DIVISOR), commas(math_max_ret4));
                    else
                        v346 = u47 <= 0 and "Queued: 0 Gems (+0 EP)  |  Farmables are burned separately" or string.format("Queued: %s Gems (min %s Gems to burn)", commas(u47), commas(HarvestBonfireConfig.MIN_GEM_BURN));
                    end;

                    local v347;

                    if u47 >= HarvestBonfireConfig.MIN_GEM_BURN then
                        if math_max_ret4 == 0 then
                            v347 = Color3_fromRGB_ret22;
                        else
                            v347 = Color3_fromRGB_ret15;
                        end;
                    elseif u47 > 0 then
                        v347 = Color3_fromRGB_ret22;
                    else
                        v347 = Color3_fromRGB_ret18;
                    end;

                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Queued";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.Text = v346;
                    TextLabel4.TextColor3 = v347;
                    TextLabel4.TextSize = v235 and 13 or 14;
                    TextLabel4.FontFace = FONT_SEMI or FONT;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel4.Parent = ScrollingFrame;
                    TextLabel4.TextWrapped = true;
                    TextLabel4.TextTruncate = Enum.TextTruncate.None;
                    TextLabel4.Position = UDim2.fromOffset(6, v345);
                    TextLabel4.Size = UDim2.fromOffset(math_max_ret2 - 12, 26);
                    local v348 = v345 + 32;
                    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v348);
                    u58.burn_gems = ScrollingFrame;
                    local burn_gems = u57.burn_gems;

                    if burn_gems then
                        local math_max_ret5 = math.max(0, v348 - ScrollingFrame.AbsoluteSize.Y);
                        ScrollingFrame.CanvasPosition = Vector2.new(0, (math.clamp(burn_gems.Y, 0, math_max_ret5)));
                    end;
                else
                    local string_lower_ret = string.lower(u44);
                    local v349 = {};

                    for _, v in ipairs(u260.eligible or {}) do
                        local v350;

                        if u41 == "all" then
                            v350 = true;
                        else
                            v350 = u41 == "seeds" and v.isSeed;

                            if not v350 then
                                if u41 == "blocks" then
                                    v350 = not v.isSeed;
                                else
                                    v350 = false;
                                end;
                            end;
                        end;

                        if v350 then
                            local v351 = ItemAtlas[v.id];
                            local v352;

                            if v351 then
                                v352 = v351.name;
                            else
                                v352 = "Item #" .. v.id;
                            end;

                            if string_lower_ret == "" or string.find(string.lower(v352), string_lower_ret, 1, true) then
                                table.insert(v349, {
                                    id = v.id,
                                    count = v.count,
                                    epEach = v.epEach,
                                    featured = v.featured,
                                    isSeed = v.isSeed,
                                    name = v352
                                });
                            end;
                        end;
                    end;

                    if #v349 == 0 then
                        local Frame8 = Instance.new("Frame");
                        Frame8.Name = "Empty";
                        Frame8.BackgroundTransparency = 1;
                        Frame8.BorderSizePixel = 0;
                        Frame8.Parent = v327;
                        Frame8.Position = UDim2.fromOffset(well, well);
                        Frame8.Size = UDim2.new(1, -well * 2, 1, -well * 2);
                        local math_clamp_ret = math.clamp(v329 - 110, 40, 96);
                        local math_floor_ret = math.floor((v329 - (math_clamp_ret + 6 + 36 + 8 + 40)) / 2);
                        local math_max_ret = math.max(0, math_floor_ret);
                        local v353 = BonfireUiSprites.ColdCampfire(Frame8, math_clamp_ret);
                        v353.AnchorPoint = Vector2.new(0.5, 0);
                        v353.Position = UDim2.new(0.5, 0, 0, math_max_ret);
                        local v354 = u260.hiddenFav or 0;
                        local v355 = u260.hiddenBound or 0;
                        local v356;

                        if u44 == "" then
                            if v354 > 0 then
                                v356 = string.format("You have %d favorited farmable stack%s. Unfavorite in Backpack to burn.", v354, v354 == 1 and "" or "s");
                            else
                                v356 = v355 > 0 and "Your farmable stacks are account-bound and can\'t be burned." or (u41 == "seeds" and "No seeds you can burn. Farmable seeds of rarity 20+ count." or (u41 == "blocks" and "No blocks you can burn. Farmable blocks of rarity 20+ count." or "No farmables you can burn (rarity 20+, excludes store packs and blasts)."));
                            end;
                        else
                            v356 = "Nothing matches \"" .. u44 .. "\".";
                        end;

                        local TextLabel2 = Instance.new("TextLabel");
                        TextLabel2.Name = "Text";
                        TextLabel2.BackgroundTransparency = 1;
                        TextLabel2.Text = v356;
                        TextLabel2.TextColor3 = Color3_fromRGB_ret17;
                        TextLabel2.TextSize = 14;
                        TextLabel2.FontFace = FONT_BODY or FONT;
                        TextLabel2.TextStrokeTransparency = 1;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                        TextLabel2.Parent = Frame8;
                        TextLabel2.TextWrapped = true;
                        TextLabel2.TextTruncate = Enum.TextTruncate.None;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                        TextLabel2.AnchorPoint = Vector2.new(0.5, 0);
                        TextLabel2.Position = UDim2.new(0.5, 0, 0, math_max_ret + math_clamp_ret + 6);
                        TextLabel2.Size = UDim2.new(0.9, 0, 0, 36);
                        local v357 = pixelButton(Frame8, "UseGems", u44 == "" and "Burn Gems instead" or "Clear search", Color3_fromRGB_ret12, 14);
                        v357.AnchorPoint = Vector2.new(0.5, 0);
                        v357.Position = UDim2.new(0.5, 0, 0, math_max_ret + math_clamp_ret + 6 + 36 + 8);
                        v357.Size = UDim2.fromOffset(200, 40);
                        v357.Activated:Connect(function() -- Line: 1586
                            -- upvalues: GameAudio (ref), u44 (ref), u41 (ref), u45 (ref), u46 (ref), u80 (ref)
                            GameAudio.Play("Click");

                            if u44 == "" then
                                if u41 ~= "gems" then
                                    local _ = u41 == "gems";

                                    if u41 ~= "gems" then
                                        u45 = {};
                                        u46 = nil;
                                    end;

                                    u41 = "gems";
                                end;
                            else
                                u44 = "";
                            end;

                            u80();
                        end);
                    else
                        local ScrollingFrame = Instance.new("ScrollingFrame");
                        ScrollingFrame.Name = "Grid";
                        ScrollingFrame.BackgroundTransparency = 1;
                        ScrollingFrame.BorderSizePixel = 0;
                        ScrollingFrame.ScrollBarThickness = 6;
                        ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret16;
                        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
                        ScrollingFrame.CanvasSize = UDim2.new();
                        ScrollingFrame.Selectable = false;
                        ScrollingFrame.Parent = v327;
                        ScrollingFrame.Position = UDim2.fromOffset(well, well);
                        ScrollingFrame.Size = UDim2.new(1, -well * 2, 1, -well * 2);
                        local v358 = v328 - 10;
                        local math_floor_ret = math.floor((v358 + 6) / ((v235 and 100 or 116) + 6));
                        local math_max_ret = math.max(1, math_floor_ret);
                        local math_floor_ret2 = math.floor((v358 - (math_max_ret - 1) * 6) / math_max_ret);
                        local math_ceil_ret = math.ceil(#v349 / math_max_ret);
                        local v359 = v235 and 96 or 110;

                        for i, v in ipairs(v349) do
                            local v360 = u45[v.id] or 0;
                            local v361 = u46 == v.id;
                            local v362;

                            if v360 > 0 then
                                v362 = Color3_fromRGB_ret3;
                            elseif v.featured then
                                v362 = Color3_fromRGB_ret4;
                            else
                                v362 = Color3_fromRGB_ret;
                            end;

                            local v363 = BonfireUiSprites.Frame("card", ScrollingFrame, "Fuel_" .. v.id, v362, "ImageButton");
                            v363.Selectable = true;
                            v363.Position = UDim2.fromOffset((i - 1) % math_max_ret * (math_floor_ret2 + 6), (i - 1) // math_max_ret * (v359 + 6));
                            v363.Size = UDim2.fromOffset(math_floor_ret2, v359);
                            GameConsole.Pressable(v363);

                            if v360 == 0 then
                                hoverTint(v363, v362, Color3_fromRGB_ret2);
                            end;

                            local v364 = v235 and 34 or 40;
                            local v365 = itemIcon(v363, v.id, v364);
                            v365.AnchorPoint = Vector2.new(0.5, 0);
                            v365.Position = UDim2.new(0.5, 0, 0, 7);
                            local name = v.name;
                            local TextLabel2 = Instance.new("TextLabel");
                            TextLabel2.Name = "Name";
                            TextLabel2.BackgroundTransparency = 1;
                            TextLabel2.Text = name;
                            TextLabel2.TextColor3 = Color3_new_ret;
                            TextLabel2.TextSize = 11;
                            TextLabel2.FontFace = FONT_SEMI or FONT;
                            TextLabel2.TextStrokeTransparency = 1;
                            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                            TextLabel2.Parent = v363;
                            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                            TextLabel2.Position = UDim2.fromOffset(5, v364 + 9);
                            TextLabel2.Size = UDim2.new(1, -10, 0, 14);
                            local v366;

                            if v360 > 0 then
                                v366 = commas(v360) .. " / " .. commas(v.count);
                            else
                                v366 = "x" .. commas(v.count);
                            end;

                            local v367;

                            if v360 > 0 then
                                v367 = Color3_new_ret;
                            else
                                v367 = Color3_fromRGB_ret18;
                            end;

                            local TextLabel3 = Instance.new("TextLabel");
                            TextLabel3.Name = "Count";
                            TextLabel3.BackgroundTransparency = 1;
                            TextLabel3.Text = v366;
                            TextLabel3.TextColor3 = v367;
                            TextLabel3.TextSize = 11;
                            TextLabel3.FontFace = FONT_SEMI or FONT;
                            TextLabel3.TextStrokeTransparency = 1;
                            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                            TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                            TextLabel3.Parent = v363;
                            TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
                            TextLabel3.Position = UDim2.fromOffset(5, v364 + 23);
                            TextLabel3.Size = UDim2.new(1, -10, 0, 14);
                            local Frame8 = Instance.new("Frame");
                            Frame8.Name = "EP";
                            Frame8.BackgroundTransparency = 1;
                            Frame8.BorderSizePixel = 0;
                            Frame8.Parent = v363;
                            Frame8.AnchorPoint = Vector2.new(0.5, 1);
                            Frame8.Position = UDim2.new(0.5, 0, 1, -6);
                            Frame8.Size = UDim2.new(1, -10, 0, 16);
                            local v368 = BonfireUiSprites.Icon(Frame8, "coin", 14);
                            v368.AnchorPoint = Vector2.new(0, 0.5);
                            local v369 = commas(v.epEach) .. " each";
                            local TextLabel4 = Instance.new("TextLabel");
                            TextLabel4.Name = "Text";
                            TextLabel4.BackgroundTransparency = 1;
                            TextLabel4.Text = v369;
                            TextLabel4.TextColor3 = Color3_fromRGB_ret15;
                            TextLabel4.TextSize = 11;
                            TextLabel4.FontFace = FONT_SEMI or FONT;
                            TextLabel4.TextStrokeTransparency = 1;
                            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                            TextLabel4.Parent = Frame8;
                            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                            local math_min_ret = math.min(math_floor_ret2 - 30, #v369 * 6.5 + 4);
                            v368.Position = UDim2.new(0.5, -math.floor((math_min_ret + 17) / 2), 0.5, 0);
                            TextLabel4.Position = UDim2.new(0.5, -math.floor((math_min_ret + 17) / 2) + 17, 0, 0);
                            TextLabel4.Size = UDim2.new(0, math_min_ret, 1, 0);

                            if v.featured then
                                BonfireUiSprites.Icon(v363, "star", 16, "Featured").Position = UDim2.fromOffset(5, 5);
                            end;

                            if v.isSeed then
                                local TextLabel5 = Instance.new("TextLabel");
                                TextLabel5.Name = "Seed2x";
                                TextLabel5.BackgroundTransparency = 1;
                                TextLabel5.Text = "2x";
                                TextLabel5.TextColor3 = Color3_fromRGB_ret21;
                                TextLabel5.TextSize = 11;
                                TextLabel5.FontFace = FONT_SEMI or FONT;
                                TextLabel5.TextStrokeTransparency = 1;
                                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                                TextLabel5.Parent = v363;
                                TextLabel5.AnchorPoint = Vector2.new(1, 0);
                                TextLabel5.Position = UDim2.new(1, -6, 0, 4);
                                TextLabel5.Size = UDim2.fromOffset(22, 14);
                                TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
                            end;

                            if v360 > 0 then
                                local v370 = BonfireUiSprites.Frame("ring", v363, "Ring");
                                v370.Size = UDim2.fromScale(1, 1);

                                if v361 then
                                    v370.ImageColor3 = Color3_new_ret;
                                else
                                    v370.ImageTransparency = 0.25;
                                end;
                            end;

                            v363.Activated:Connect(function() -- Line: 1659
                                -- upvalues: u45 (ref), v (copy), u46 (ref), GameAudio (ref), u80 (ref)
                                if (u45[v.id] or 0) > 0 and u46 == v.id then
                                    u45[v.id] = nil;
                                    u46 = nil;
                                    GameAudio.Play("Click");
                                elseif (u45[v.id] or 0) > 0 then
                                    u46 = v.id;
                                    GameAudio.Play("InventorySelect");
                                else
                                    u45[v.id] = v.count;
                                    u46 = v.id;
                                    GameAudio.Play("InventorySelect");
                                end;

                                u80();
                            end);
                        end;

                        local v371 = "burn_" .. u41;
                        local v372 = math_ceil_ret * (v359 + 6);
                        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v372);
                        u58[v371] = ScrollingFrame;
                        local v373 = u57[v371];

                        if v373 then
                            local math_max_ret2 = math.max(0, v372 - ScrollingFrame.AbsoluteSize.Y);
                            ScrollingFrame.CanvasPosition = Vector2.new(0, (math.clamp(v373.Y, 0, math_max_ret2)));
                        end;
                    end;
                end;

                local v374 = BonfireUiSprites.Frame("well", Frame7, "Footer");
                v374.AnchorPoint = Vector2.new(0, 1);
                v374.Position = UDim2.new(0, 0, 1, 0);
                v374.Size = UDim2.new(1, 0, 0, v325);
                local well2 = BonfireUiSprites.INSET.well;
                local v375, v376, v377 = computeStaged();
                local v378 = u41 == "gems";
                local v379 = v236 and 154 or (v235 and 214 or 250);
                local v380 = v325 - well2 * 2 + 2;
                local u381;

                if v378 then
                    if u47 >= HarvestBonfireConfig.MIN_GEM_BURN and v375 > 0 then
                        u381 = not u52;
                    else
                        u381 = false;
                    end;
                elseif v376 > 0 and v375 > 0 then
                    u381 = not u52;
                else
                    u381 = false;
                end;

                local v382;

                if u52 then
                    v382 = "Burning...";
                elseif u381 and v378 then
                    v382 = "BURN " .. shortNum(u47) .. " GEMS";
                elseif u381 then
                    v382 = "BURN  +" .. shortNum(v375) .. " EP";
                else
                    v382 = v378 and "Pick Gems first" or "Add fuel first";
                end;

                local v383;

                if u381 then
                    if v378 then
                        v383 = Color3_fromRGB_ret13;
                    else
                        v383 = Color3_fromRGB_ret12;
                    end;
                else
                    v383 = Disabled;
                end;

                local v384 = pixelButton(v374, "Burn", v382, v383, v235 and 14 or 16);
                v384.AnchorPoint = Vector2.new(1, 0.5);
                v384.Position = UDim2.new(1, -well2, 0.5, -1);
                v384.Size = UDim2.fromOffset(v379, v380);
                v384.Activated:Connect(function() -- Line: 1702
                    -- upvalues: u381 (copy), submitBurn (ref)
                    if u381 then
                        submitBurn();
                    end;
                end);
                local v385 = v305 - well2 - v379 - 8;

                if v376 > 0 then
                    local v386 = pixelButton(v374, "ClearAll", "Clear", Secondary, 13);
                    v386.AnchorPoint = Vector2.new(1, 0.5);
                    v386.Position = UDim2.new(0, v385, 0.5, -1);
                    v386.Size = UDim2.fromOffset(64, v380);
                    v386.Activated:Connect(function() -- Line: 1712
                        -- upvalues: GameAudio (ref), u45 (ref), u47 (ref), u46 (ref), u48 (ref), u80 (ref)
                        GameAudio.Play("Click");
                        u45 = {};
                        u47 = 0;
                        u46 = nil;
                        u48 = "";
                        u80();
                    end);
                    v385 = v385 - 72;

                    if not v236 then
                        local v387;

                        if v378 then
                            v387 = shortNum(u47) .. " Gems -> +" .. shortNum(v375) .. " EP";
                        else
                            v387 = string.format("%d stack%s%s", v376, v376 == 1 and "" or "s", v377 <= 0 and "" or " · " .. shortNum(v377) .. " items");
                        end;

                        local v388;

                        if v378 then
                            v388 = Color3_fromRGB_ret15;
                        else
                            v388 = Color3_fromRGB_ret18;
                        end;

                        local TextLabel2 = Instance.new("TextLabel");
                        TextLabel2.Name = "Summary";
                        TextLabel2.BackgroundTransparency = 1;
                        TextLabel2.Text = v387;
                        TextLabel2.TextColor3 = v388;
                        TextLabel2.TextSize = 12;
                        TextLabel2.FontFace = FONT_BODY or FONT;
                        TextLabel2.TextStrokeTransparency = 1;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                        TextLabel2.Parent = v374;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
                        TextLabel2.AnchorPoint = Vector2.new(1, 0.5);
                        TextLabel2.Position = UDim2.new(0, v385, 0.5, 0);
                        TextLabel2.Size = UDim2.fromOffset(150, 16);
                        v385 = v385 - 158;
                    end;
                end;

                local v389 = eligibleById();
                local u390;

                if u46 then
                    u390 = v389[u46];
                else
                    u390 = nil;
                end;

                if u390 and (u41 ~= "gems" and (u45[u390.id] or 0) > 0) then
                    local u391 = u45[u390.id];
                    local v392 = ItemAtlas[u390.id];
                    local v393 = v236 and 36 or 44;
                    local v394 = v236 and { { "-", -1 }, { "+", 1 } } or { { "-10", -10 }, { "-1", -1 }, { "+1", 1 }, { "+10", 10 } };
                    local v395 = v385 - well2 - (#v394 * (v393 + 4) + (v236 and 44 or 52)) - 8;

                    if v395 >= 90 then
                        local v396 = itemIcon(v374, u390.id, v380 - 6);
                        v396.AnchorPoint = Vector2.new(0, 0.5);
                        v396.Position = UDim2.new(0, well2, 0.5, -1);
                        local v397 = well2 + v380;
                        local v398 = not v392 and "Item" or v392.name;
                        local TextLabel2 = Instance.new("TextLabel");
                        TextLabel2.Name = "FocusName";
                        TextLabel2.BackgroundTransparency = 1;
                        TextLabel2.Text = v398;
                        TextLabel2.TextColor3 = Color3_new_ret;
                        TextLabel2.TextSize = 12;
                        TextLabel2.FontFace = FONT_SEMI or FONT;
                        TextLabel2.TextStrokeTransparency = 1;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                        TextLabel2.Parent = v374;
                        TextLabel2.Position = UDim2.fromOffset(v397, well2 - 1);
                        TextLabel2.Size = UDim2.fromOffset(v395 - v380, 16);
                        local string_format_ret = string.format("%s of %s  ·  +%s EP", commas(u391), commas(u390.count), commas(u391 * u390.epEach));
                        local TextLabel3 = Instance.new("TextLabel");
                        TextLabel3.Name = "FocusQty";
                        TextLabel3.BackgroundTransparency = 1;
                        TextLabel3.Text = string_format_ret;
                        TextLabel3.TextColor3 = Color3_fromRGB_ret15;
                        TextLabel3.TextSize = 11;
                        TextLabel3.FontFace = FONT_BODY or FONT;
                        TextLabel3.TextStrokeTransparency = 1;
                        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                        TextLabel3.Parent = v374;
                        TextLabel3.Position = UDim2.fromOffset(v397, well2 + 15);
                        TextLabel3.Size = UDim2.fromOffset(v395 - v380, 14);
                        well2 = well2 + (v395 + 8);
                    end;

                    local function setQty(p399: number) -- Line: 1756
                        -- upvalues: u390 (copy), u45 (ref), u46 (ref), GameAudio (ref), u80 (ref)
                        local math_floor_ret = math.floor(p399);
                        local math_clamp_ret = math.clamp(math_floor_ret, 0, u390.count);
                        local v400;

                        if math_clamp_ret > 0 then
                            v400 = math_clamp_ret;
                        else
                            v400 = nil;
                        end;

                        u45[u390.id] = v400;

                        if math_clamp_ret == 0 then
                            u46 = nil;
                        end;

                        GameAudio.Play("Click");
                        u80();
                    end;

                    for _, v in ipairs(v394) do
                        local v401 = pixelButton(v374, "Step" .. v[1], v[1], Secondary, 13);
                        v401.AnchorPoint = Vector2.new(0, 0.5);
                        v401.Position = UDim2.new(0, well2, 0.5, -1);
                        v401.Size = UDim2.fromOffset(v393, v380);
                        v401.Activated:Connect(function() -- Line: 1768
                            -- upvalues: u391 (copy), v (copy), u390 (copy), u45 (ref), u46 (ref), GameAudio (ref), u80 (ref)
                            local math_floor_ret = math.floor(u391 + v[2]);
                            local math_clamp_ret = math.clamp(math_floor_ret, 0, u390.count);
                            local v402;

                            if math_clamp_ret > 0 then
                                v402 = math_clamp_ret;
                            else
                                v402 = nil;
                            end;

                            u45[u390.id] = v402;

                            if math_clamp_ret == 0 then
                                u46 = nil;
                            end;

                            GameAudio.Play("Click");
                            u80();
                        end);
                        well2 = well2 + (v393 + 4);
                    end;

                    local v403 = pixelButton(v374, "StepMax", "Max", Secondary, 13);
                    v403.AnchorPoint = Vector2.new(0, 0.5);
                    v403.Position = UDim2.new(0, well2, 0.5, -1);
                    v403.Size = UDim2.fromOffset(v236 and 44 or 52, v380);
                    v403.Activated:Connect(function() -- Line: 1775
                        -- upvalues: u390 (copy), u45 (ref), u46 (ref), GameAudio (ref), u80 (ref)
                        local math_floor_ret = math.floor(u390.count);
                        local math_clamp_ret = math.clamp(math_floor_ret, 0, u390.count);
                        local v404;

                        if math_clamp_ret > 0 then
                            v404 = math_clamp_ret;
                        else
                            v404 = nil;
                        end;

                        u45[u390.id] = v404;

                        if math_clamp_ret == 0 then
                            u46 = nil;
                        end;

                        GameAudio.Play("Click");
                        u80();
                    end);
                elseif v385 - well2 > 120 then
                    local v405 = u41 == "gems" and "Pick an amount above, then burn." or ((u260.hiddenFav or 0) > 0 and "Tap fuel to stage. Favorited stacks are hidden for safety." or "Tap fuel to add the whole stack. Tap again to fine-tune or remove.");
                    local TextLabel2 = Instance.new("TextLabel");
                    TextLabel2.Name = "Hint";
                    TextLabel2.BackgroundTransparency = 1;
                    TextLabel2.Text = v405;
                    TextLabel2.TextColor3 = Color3_fromRGB_ret18;
                    TextLabel2.TextSize = 12;
                    TextLabel2.FontFace = FONT_BODY or FONT;
                    TextLabel2.TextStrokeTransparency = 1;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel2.Parent = v374;
                    TextLabel2.Position = UDim2.fromOffset(well2 + 2, 0);
                    TextLabel2.Size = UDim2.new(0, v385 - well2 - 2, 1, 0);
                end;
            else
                local Frame8 = Instance.new("Frame");
                Frame8.Name = "Closed";
                Frame8.BackgroundTransparency = 1;
                Frame8.BorderSizePixel = 0;
                Frame8.Parent = Frame7;
                Frame8.Size = UDim2.fromScale(1, 1);
                local ColdCampfire = BonfireUiSprites.ColdCampfire;
                local math_floor_ret = math.floor(v257 * 0.35);
                local v406 = ColdCampfire(Frame8, (math.min(96, math_floor_ret)));
                v406.AnchorPoint = Vector2.new(0.5, 1);
                v406.Position = UDim2.new(0.5, 0, 0.5, -8);
                local v407 = u260.claimWindow and "The fire has burned down. You can still spend your Ember Points in the Exchange." or "The Great Harvest Bonfire is resting until next season.";
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Text";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Text = v407;
                TextLabel2.TextColor3 = Color3_fromRGB_ret17;
                TextLabel2.TextSize = 15;
                TextLabel2.FontFace = FONT_BODY or FONT;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Parent = Frame8;
                TextLabel2.TextWrapped = true;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.None;
                TextLabel2.AnchorPoint = Vector2.new(0.5, 0);
                TextLabel2.Position = UDim2.new(0.5, 0, 0.5, -2);
                TextLabel2.Size = UDim2.new(0.8, 0, 0, 40);

                if u260.claimWindow then
                    local v408 = pixelButton(Frame8, "GoExchange", "Open the Exchange", Color3_fromRGB_ret12, 15);
                    v408.AnchorPoint = Vector2.new(0.5, 0);
                    v408.Position = UDim2.new(0.5, 0, 0.5, 44);
                    v408.Size = UDim2.fromOffset(220, 44);
                    v408.Activated:Connect(function() -- Line: 1286
                        -- upvalues: u40 (ref), GameAudio (ref), u41 (ref), u47 (ref), u48 (ref), u51 (ref), u80 (ref)
                        if u40 == "exchange" then
                            return;
                        end;

                        GameAudio.Play("TabSwitch");

                        if u40 == "burn" and u41 == "gems" then
                            u47 = 0;
                            u48 = "";
                        end;

                        u40 = "exchange";
                        u51 = false;
                        u80();
                    end);
                end;
            end;
        elseif u40 == "exchange" then
            local v409 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer);
            local v410 = 0;

            for _, v in ipairs(u2) do
                local v411 = v409 and v.id == "utility" and "Supplies" or v.label;
                local v412 = v409 and v.id == "utility" and "Supplies" or v.short;

                if not v236 then
                    v412 = v411;
                end;

                local math_round_ret = math.round(#v412 * (v307 * 0.62) + 26);
                local math_max_ret = math.max(v236 and 64 or 70, math_round_ret);
                chip(Frame7, "Cat_" .. v.id, v412, u42 == v.id, v410, 0, math_max_ret, v306, v307, nil, function() -- Line: 1797
                    -- upvalues: u42 (ref), v (copy), u80 (ref)
                    u42 = v.id;
                    u80();
                end);
                v410 = v410 + (math_max_ret + 4);
            end;

            local v413 = v236 and 90 or 132;

            if v410 + v413 <= v305 then
                chip(Frame7, "Affordable", v236 and "Ready" or "Ready to claim", u43, v305 - v413, 0, v413, v306, v307, u43 and "check" or nil, function() -- Line: 1806
                    -- upvalues: u43 (ref), u80 (ref)
                    u43 = not u43;
                    u80();
                end);
            end;

            local v414 = {};

            for _, v in ipairs(HarvestBonfireConfig.EXCHANGE) do
                local v415 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) and PlayerPolicy.IsBonfireBannerReward(v.key);

                if not (v415 or u42 ~= "all" and v.category ~= u42 or u43 and not rewardStatus(v).claimable) then
                    table.insert(v414, v);
                end;
            end;

            local v416 = nil;

            for _, v in ipairs(v414) do
                if v.key == u49 then
                    v416 = v;
                end;
            end;

            if not v416 then
                if #v414 > 0 then
                    v416 = v414[1];
                    u49 = v414[1].key;
                else
                    u49 = nil;
                    u51 = false;
                end;
            end;

            local v417 = v306 + v237;
            local v418 = v257 - v417;
            local u419 = v305 >= 640;
            local v420;

            if u419 then
                local math_round_ret = math.round(v305 * 0.36);
                v420 = math.clamp(math_round_ret, 260, 360);
            else
                v420 = 0;
            end;

            local v421 = BonfireUiSprites.Frame("well", Frame7, "RewardArea");
            v421.Position = UDim2.fromOffset(0, v417);
            v421.Size = UDim2.new(1, -(not u419 and 0 or v420 + v237), 0, v418);
            local well = BonfireUiSprites.INSET.well;
            local v422 = v305 - (not u419 and 0 or v420 + v237) - well * 2;

            if #v414 == 0 then
                local Frame8 = Instance.new("Frame");
                Frame8.Name = "Empty";
                Frame8.BackgroundTransparency = 1;
                Frame8.BorderSizePixel = 0;
                Frame8.Parent = v421;
                Frame8.Size = UDim2.fromScale(1, 1);
                local v423 = BonfireUiSprites.Icon(Frame8, "coin", 48);
                v423.AnchorPoint = Vector2.new(0.5, 1);
                v423.Position = UDim2.new(0.5, 0, 0.5, -6);
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Text";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Text = u43 and "Nothing you can claim yet. Burn more fuel to earn EP!" or "No rewards here.";
                TextLabel2.TextColor3 = Color3_fromRGB_ret17;
                TextLabel2.TextSize = 14;
                TextLabel2.FontFace = FONT_BODY or FONT;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Parent = Frame8;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel2.AnchorPoint = Vector2.new(0.5, 0);
                TextLabel2.Position = UDim2.new(0.5, 0, 0.5, 2);
                TextLabel2.Size = UDim2.new(0.9, 0, 0, 20);
            else
                local ScrollingFrame = Instance.new("ScrollingFrame");
                ScrollingFrame.Name = "Grid";
                ScrollingFrame.BackgroundTransparency = 1;
                ScrollingFrame.BorderSizePixel = 0;
                ScrollingFrame.ScrollBarThickness = 6;
                ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret16;
                ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
                ScrollingFrame.CanvasSize = UDim2.new();
                ScrollingFrame.Selectable = false;
                ScrollingFrame.Parent = v421;
                ScrollingFrame.Position = UDim2.fromOffset(well, well);
                ScrollingFrame.Size = UDim2.new(1, -well * 2, 1, -well * 2);
                local v424 = v422 - 10;
                local math_floor_ret = math.floor((v424 + 6) / ((v235 and 136 or 156) + 6));
                local math_max_ret = math.max(1, math_floor_ret);
                local math_floor_ret2 = math.floor((v424 - (math_max_ret - 1) * 6) / math_max_ret);
                local math_ceil_ret = math.ceil(#v414 / math_max_ret);
                local v425 = u260.ep or 0;
                local v426 = v235 and 118 or 134;

                for i, v in ipairs(v414) do
                    local v427 = rewardStatus(v);
                    local v428;

                    if v416 == nil then
                        v428 = false;
                    else
                        v428 = v416.key == v.key;
                    end;

                    local v429;

                    if v427.owned then
                        v429 = Color3_fromRGB_ret5;
                    elseif v427.locked or v427.soldOut then
                        v429 = Color3_fromRGB_ret6;
                    elseif v428 then
                        v429 = Color3_fromRGB_ret3;
                    else
                        v429 = Color3_fromRGB_ret;
                    end;

                    local v430 = BonfireUiSprites.Frame("card", ScrollingFrame, "Reward_" .. v.key, v429, "ImageButton");
                    v430.Selectable = true;
                    v430.Position = UDim2.fromOffset((i - 1) % math_max_ret * (math_floor_ret2 + 6), (i - 1) // math_max_ret * (v426 + 6));
                    v430.Size = UDim2.fromOffset(math_floor_ret2, v426);
                    GameConsole.Pressable(v430);

                    if not v428 then
                        local v431;

                        if v427.owned then
                            v431 = Color3.fromRGB(90, 176, 102);
                        else
                            v431 = Color3_fromRGB_ret2;
                        end;

                        hoverTint(v430, v429, v431);
                    end;

                    local v432 = v235 and 36 or 42;

                    if v.kind == "title" and v.titleTier then
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Name = "TitleCrest";
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.AnchorPoint = Vector2.new(0.5, 0);
                        ImageLabel.Position = UDim2.new(0.5, 0, 0, 8);
                        ImageLabel.Size = UDim2.fromOffset(v432, v432);
                        ImageLabel.Image = AssetImages.Get("bonfire_title_badges.png");
                        ImageLabel.ImageRectOffset = Vector2.new((v.titleTier - 1) * 48, 0);
                        ImageLabel.ImageRectSize = Vector2.new(48, 48);
                        ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
                        ImageLabel.Parent = v430;
                    elseif v.kind == "sb_style" and v.cosmeticId then
                        local Broadcast = CosmeticStyles.GetBroadcast(v.cosmeticId);
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Name = "SbCrest";
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.AnchorPoint = Vector2.new(0.5, 0);
                        ImageLabel.Position = UDim2.new(0.5, 0, 0, 8);
                        ImageLabel.Size = UDim2.fromOffset(v432, v432);
                        ImageLabel.Image = AssetImages.Get("bonfire_sb_badges.png");
                        ImageLabel.ImageRectOffset = Vector2.new((Broadcast.badgeIndex or 0) * 48, 0);
                        ImageLabel.ImageRectSize = Vector2.new(48, 48);
                        ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
                        ImageLabel.Parent = v430;
                    elseif v.itemId then
                        local v433 = itemIcon(v430, v.itemId, v432);
                        v433.AnchorPoint = Vector2.new(0.5, 0);
                        v433.Position = UDim2.new(0.5, 0, 0, 8);
                    else
                        local v434 = v.kind == "aura" and "AURA" or (v.kind == "respawn_fx" and "FX" or (v.kind == "sb_style" and "/SB" or (v.kind == "bubble" and "CHAT" or "TITLE")));
                        local v435 = BonfireUiSprites.Frame("well", v430, "Tag");
                        v435.AnchorPoint = Vector2.new(0.5, 0);
                        v435.Position = UDim2.new(0.5, 0, 0, 8);
                        v435.Size = UDim2.fromOffset(v432 + 22, v432);
                        local TextLabel2 = Instance.new("TextLabel");
                        TextLabel2.Name = "Text";
                        TextLabel2.BackgroundTransparency = 1;
                        TextLabel2.Text = v434;
                        TextLabel2.TextColor3 = Color3_fromRGB_ret15;
                        TextLabel2.TextSize = 13;
                        TextLabel2.FontFace = FONT_SEMI or FONT;
                        TextLabel2.TextStrokeTransparency = 1;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                        TextLabel2.Parent = v435;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                        TextLabel2.Size = UDim2.fromScale(1, 1);
                    end;

                    if v.itemCount and v.itemCount > 1 then
                        local v436 = label(v430, "Amount", "x" .. shortNum(v.itemCount), Color3_new_ret, 11, FONT_SEMI, true);
                        v436.Position = UDim2.new(0.5, math.floor(v432 / 2) - 6, 0, v432 - 4);
                        v436.Size = UDim2.fromOffset(44, 14);
                        v436.TextXAlignment = Enum.TextXAlignment.Left;
                    end;

                    if v427.owned or (v427.locked or v427.soldOut) then
                        local v437 = BonfireUiSprites.Icon(v430, v427.owned and "check" or (v427.locked and "lock" or "check"), 18, "Status");
                        v437.Position = UDim2.fromOffset(5, 5);

                        if v427.soldOut and not v427.owned then
                            v437.ImageColor3 = Color3.fromRGB(150, 150, 150);
                        end;
                    elseif v427.claimable then
                        local TextLabel2 = Instance.new("TextLabel");
                        TextLabel2.Name = "Ready";
                        TextLabel2.BackgroundTransparency = 1;
                        TextLabel2.Text = "READY";
                        TextLabel2.TextColor3 = Color3_fromRGB_ret15;
                        TextLabel2.TextSize = 10;
                        TextLabel2.FontFace = FONT_SEMI or FONT;
                        TextLabel2.TextStrokeTransparency = 1;
                        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                        TextLabel2.Parent = v430;
                        TextLabel2.Position = UDim2.fromOffset(7, 4);
                        TextLabel2.Size = UDim2.fromOffset(50, 14);
                    end;

                    local name = v.name;
                    local TextLabel2 = Instance.new("TextLabel");
                    TextLabel2.Name = "Name";
                    TextLabel2.BackgroundTransparency = 1;
                    TextLabel2.Text = name;
                    TextLabel2.TextColor3 = Color3_new_ret;
                    TextLabel2.TextSize = 11;
                    TextLabel2.FontFace = FONT_SEMI or FONT;
                    TextLabel2.TextStrokeTransparency = 1;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel2.Parent = v430;
                    TextLabel2.TextWrapped = true;
                    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
                    TextLabel2.Position = UDim2.fromOffset(6, v432 + 12);
                    TextLabel2.Size = UDim2.new(1, -12, 0, 28);
                    local Frame8 = Instance.new("Frame");
                    Frame8.Name = "Cost";
                    Frame8.BackgroundTransparency = 1;
                    Frame8.BorderSizePixel = 0;
                    Frame8.Parent = v430;
                    Frame8.AnchorPoint = Vector2.new(0, 1);
                    Frame8.Position = UDim2.new(0, 6, 1, (v427.claimable or (v427.owned or (v427.locked or v427.soldOut))) and -6 or -14);
                    Frame8.Size = UDim2.new(1, -12, 0, 16);

                    if v427.owned then
                        local v438 = isEquipped(v) and "Equipped" or "Owned";
                        local TextLabel3 = Instance.new("TextLabel");
                        TextLabel3.Name = "Text";
                        TextLabel3.BackgroundTransparency = 1;
                        TextLabel3.Text = v438;
                        TextLabel3.TextColor3 = Color3_fromRGB_ret21;
                        TextLabel3.TextSize = 12;
                        TextLabel3.FontFace = FONT_SEMI or FONT;
                        TextLabel3.TextStrokeTransparency = 1;
                        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                        TextLabel3.Parent = Frame8;
                        TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
                        TextLabel3.Size = UDim2.fromScale(1, 1);
                    else
                        local v439 = BonfireUiSprites.Icon(Frame8, "coin", 14);
                        v439.AnchorPoint = Vector2.new(0, 0.5);
                        local v440 = shortNum(v.cost) .. " EP";
                        local v441 = #v440 * 7 + 4;
                        v439.Position = UDim2.new(0.5, -math.floor((v441 + 17) / 2), 0.5, 0);
                        local v442;

                        if v.cost <= v425 and not v427.locked then
                            v442 = Color3_fromRGB_ret15;
                        else
                            v442 = Color3_fromRGB_ret18;
                        end;

                        local TextLabel3 = Instance.new("TextLabel");
                        TextLabel3.Name = "Text";
                        TextLabel3.BackgroundTransparency = 1;
                        TextLabel3.Text = v440;
                        TextLabel3.TextColor3 = v442;
                        TextLabel3.TextSize = 12;
                        TextLabel3.FontFace = FONT_SEMI or FONT;
                        TextLabel3.TextStrokeTransparency = 1;
                        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                        TextLabel3.Parent = Frame8;
                        TextLabel3.Position = UDim2.new(0.5, -math.floor((v441 + 17) / 2) + 17, 0, 0);
                        TextLabel3.Size = UDim2.new(0, v441, 1, 0);

                        if not (v427.claimable or (v427.locked or v427.soldOut)) then
                            local Frame9 = Instance.new("Frame");
                            Frame9.Name = "Progress";
                            Frame9.BackgroundTransparency = 1;
                            Frame9.BorderSizePixel = 0;
                            Frame9.Parent = v430;
                            Frame9.BackgroundTransparency = 0;
                            Frame9.BackgroundColor3 = Color3.fromRGB(30, 10, 10);
                            Frame9.AnchorPoint = Vector2.new(0.5, 1);
                            Frame9.Position = UDim2.new(0.5, 0, 1, -7);
                            Frame9.Size = UDim2.new(1, -20, 0, 4);
                            local Frame10 = Instance.new("Frame");
                            Frame10.Name = "Fill";
                            Frame10.BackgroundTransparency = 1;
                            Frame10.BorderSizePixel = 0;
                            Frame10.Parent = Frame9;
                            Frame10.BackgroundTransparency = 0;
                            Frame10.BackgroundColor3 = Color3_fromRGB_ret16;
                            Frame10.Size = UDim2.fromScale(math.clamp(v425 / v.cost, 0.02, 1), 1);
                        end;
                    end;

                    if v428 then
                        BonfireUiSprites.Frame("ring", v430, "Ring").Size = UDim2.fromScale(1, 1);
                    end;

                    v430.Activated:Connect(function() -- Line: 1975
                        -- upvalues: GameAudio (ref), u49 (ref), v (copy), u57 (ref), u50 (ref), u419 (copy), u51 (ref), u75 (ref), u80 (ref)
                        GameAudio.Play("Click");

                        if u49 ~= v.key then
                            u57.detail = Vector2.zero;
                            u50 = false;
                        end;

                        u49 = v.key;

                        if not u419 then
                            if not u51 then
                                u75 = true;
                            end;

                            u51 = true;
                        end;

                        u80();
                    end);
                end;

                local v443 = "exchange_" .. u42 .. (u43 and "_ready" or "");
                local v444 = math_ceil_ret * (v426 + 6);
                ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v444);
                u58[v443] = ScrollingFrame;
                local v445 = u57[v443];

                if v445 then
                    local math_max_ret2 = math.max(0, v444 - ScrollingFrame.AbsoluteSize.Y);
                    ScrollingFrame.CanvasPosition = Vector2.new(0, (math.clamp(v445.Y, 0, math_max_ret2)));
                end;
            end;

            local function buildDetail(p446: userdata, u447: any, p448: number, p449: number, p450: boolean) -- Line: 1993
                -- upvalues: rewardStatus (ref), BonfireUiSprites (ref), Color3_fromRGB_ret16 (ref), Color3_fromRGB_ret15 (ref), FONT (ref), Color3_fromRGB_ret18 (ref), FONT_BODY (ref), rewardPreview (ref), HarvestBonfireConfig (ref), chip (ref), u50 (ref), GameAudio (ref), u80 (ref), Color3_fromRGB_ret17 (ref), TextService (ref), Color3_fromRGB_ret22 (ref), Color3_fromRGB_ret21 (ref), FONT_SEMI (ref), u260 (copy), commas (ref), u58 (ref), u57 (ref), isEquipped (ref), pixelButton (ref), Disabled (ref), Color3_fromRGB_ret14 (ref), quickEquip (ref), u52 (ref), shortNum (ref), Color3_fromRGB_ret12 (ref), submitBuy (ref), Color3_fromRGB_ret13 (ref), cross (ref), closeSheet (ref)
                local v451 = rewardStatus(u447);
                local v452 = BonfireUiSprites.INSET.well + 2;
                local v453 = p448 - v452 * 2;
                local ScrollingFrame = Instance.new("ScrollingFrame");
                ScrollingFrame.Name = "Scroll";
                ScrollingFrame.BackgroundTransparency = 1;
                ScrollingFrame.BorderSizePixel = 0;
                ScrollingFrame.ScrollBarThickness = 6;
                ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret16;
                ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
                ScrollingFrame.CanvasSize = UDim2.new();
                ScrollingFrame.Selectable = false;
                ScrollingFrame.Parent = p446;
                ScrollingFrame.Position = UDim2.fromOffset(v452, v452);
                ScrollingFrame.Size = UDim2.new(1, -v452 * 2, 1, -(v452 * 2 + 44 + 6));
                local v454 = 0;
                local v455 = v453 - 10 - (p450 and 36 or 0);
                local name = u447.name;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Name";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Text = name;
                TextLabel2.TextColor3 = Color3_fromRGB_ret15;
                TextLabel2.TextSize = 16;
                TextLabel2.FontFace = FONT or FONT;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Parent = ScrollingFrame;
                TextLabel2.Position = UDim2.fromOffset(0, v454);
                TextLabel2.Size = UDim2.fromOffset(v455, 20);
                local v456 = v454 + 22;
                local v457 = (u447.tradeable and "Tradeable item" or ((u447.kind == "lunarium" or (u447.kind == "special_token" or u447.kind == "token")) and "Banner currency" or ((u447.kind == "scroll" or u447.kind == "treats") and "Supplies" or "Account unlock"))) .. "  ·  Stage " .. u447.stage;
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Kind";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.Text = v457;
                TextLabel3.TextColor3 = Color3_fromRGB_ret18;
                TextLabel3.TextSize = 12;
                TextLabel3.FontFace = FONT_BODY or FONT;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel3.Parent = ScrollingFrame;
                TextLabel3.Position = UDim2.fromOffset(0, v456);
                TextLabel3.Size = UDim2.fromOffset(v455, 15);
                local v458 = v456 + 20;
                local math_floor_ret = math.floor(p449 * 0.32);
                local math_clamp_ret = math.clamp(math_floor_ret, 96, 170);
                local Frame8 = Instance.new("Frame");
                Frame8.Name = "PreviewHost";
                Frame8.BackgroundTransparency = 1;
                Frame8.BorderSizePixel = 0;
                Frame8.Parent = ScrollingFrame;
                Frame8.Position = UDim2.fromOffset(0, v458);
                Frame8.Size = UDim2.fromOffset(v453 - 10, math_clamp_ret);
                rewardPreview(Frame8, u447, v453 - 10, math_clamp_ret);
                local v459;

                if u447.itemId == HarvestBonfireConfig.ITEMS.SOLAR_PHOENIX_WINGS then
                    local v460 = v458 + (math_clamp_ret + 6);
                    local v461 = v453 - 10;
                    local math_floor_ret2 = math.floor((v461 - 4) * 0.42);
                    local Frame9 = Instance.new("Frame");
                    Frame9.Name = "PreviewToggle";
                    Frame9.BackgroundTransparency = 1;
                    Frame9.BorderSizePixel = 0;
                    Frame9.Parent = ScrollingFrame;
                    Frame9.Position = UDim2.fromOffset(0, v460);
                    Frame9.Size = UDim2.fromOffset(v461, 28);
                    chip(Frame9, "ModeWings", "Wings", not u50, 0, 0, math_floor_ret2, 28, 11, nil, function() -- Line: 2028
                        -- upvalues: GameAudio (ref), u50 (ref), u80 (ref)
                        GameAudio.Play("Click");
                        u50 = false;
                        u80();
                    end);
                    chip(Frame9, "ModeAwakened", "Awakened Phoenix", u50, math_floor_ret2 + 4, 0, v461 - 4 - math_floor_ret2, 28, 11, nil, function() -- Line: 2033
                        -- upvalues: GameAudio (ref), u50 (ref), u80 (ref)
                        GameAudio.Play("Click");
                        u50 = true;
                        u80();
                    end);
                    v459 = v460 + 34;
                else
                    v459 = v458 + (math_clamp_ret + 8);
                end;

                local description = u447.description;
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Desc";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.Text = description;
                TextLabel4.TextColor3 = Color3_fromRGB_ret17;
                TextLabel4.TextSize = 12;
                TextLabel4.FontFace = FONT_BODY or FONT;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.Parent = ScrollingFrame;
                TextLabel4.TextWrapped = true;
                TextLabel4.TextTruncate = Enum.TextTruncate.None;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel4.Position = UDim2.fromOffset(0, v459);
                local v462 = TextService:GetTextSize(u447.description, 12, Enum.Font.GothamMedium, Vector2.new(v453 - 10, 2000)).Y * 1.12;
                local v463 = math.ceil(v462) + 4;
                TextLabel4.Size = UDim2.fromOffset(v453 - 10, v463);
                local v464 = v459 + (v463 + 6);
                local v465 = v451.locked or (v451.cap or "");
                local v466;

                if v451.locked then
                    v466 = Color3_fromRGB_ret22;
                elseif v451.owned then
                    v466 = Color3_fromRGB_ret21;
                else
                    v466 = Color3_fromRGB_ret15;
                end;

                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "Status";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.Text = v465;
                TextLabel5.TextColor3 = v466;
                TextLabel5.TextSize = 12;
                TextLabel5.FontFace = FONT_SEMI or FONT;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.Parent = ScrollingFrame;
                TextLabel5.TextWrapped = true;
                TextLabel5.TextTruncate = Enum.TextTruncate.None;
                TextLabel5.Position = UDim2.fromOffset(0, v464);
                TextLabel5.Size = UDim2.fromOffset(v453 - 10, 30);
                local v467 = v464 + 32;

                if not (v451.owned or (v451.locked or (v451.soldOut or (u260.ep or 0) >= u447.cost))) then
                    local v468 = "You need " .. commas(u447.cost - (u260.ep or 0)) .. " more EP.";
                    local TextLabel6 = Instance.new("TextLabel");
                    TextLabel6.Name = "Need";
                    TextLabel6.BackgroundTransparency = 1;
                    TextLabel6.Text = v468;
                    TextLabel6.TextColor3 = Color3_fromRGB_ret18;
                    TextLabel6.TextSize = 12;
                    TextLabel6.FontFace = FONT_BODY or FONT;
                    TextLabel6.TextStrokeTransparency = 1;
                    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel6.Parent = ScrollingFrame;
                    TextLabel6.Position = UDim2.fromOffset(0, v467);
                    TextLabel6.Size = UDim2.fromOffset(v453 - 10, 16);
                    v467 = v467 + 20;
                end;

                ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v467);
                u58.detail = ScrollingFrame;
                local detail = u57.detail;

                if detail then
                    local math_max_ret = math.max(0, v467 - ScrollingFrame.AbsoluteSize.Y);
                    ScrollingFrame.CanvasPosition = Vector2.new(0, (math.clamp(detail.Y, 0, math_max_ret)));
                end;

                local v469;

                if v451.owned then
                    local u470 = isEquipped(u447);
                    local v471;

                    if u470 then
                        v471 = Disabled;
                    else
                        v471 = Color3_fromRGB_ret14;
                    end;

                    v469 = pixelButton(p446, "CTA", u470 and "Equipped" or (u447.kind == "title" and "Wear it from Profile" or "Equip now"), v471, 15);
                    v469.Activated:Connect(function() -- Line: 2071
                        -- upvalues: u470 (copy), quickEquip (ref), u447 (copy)
                        if not u470 then
                            quickEquip(u447);
                        end;
                    end);
                else
                    local v472;

                    if u52 then
                        v472 = "Claiming...";
                    elseif v451.soldOut then
                        v472 = "Sold out";
                    elseif v451.locked then
                        v472 = "Locked";
                    elseif v451.claimable then
                        v472 = "Claim for " .. shortNum(u447.cost) .. " EP";
                    else
                        v472 = "Need " .. shortNum(u447.cost) .. " EP";
                    end;

                    local u473 = v451.claimable and not u52;
                    local v474;

                    if u473 then
                        v474 = Color3_fromRGB_ret12;
                    else
                        v474 = Disabled;
                    end;

                    v469 = pixelButton(p446, "CTA", v472, v474, 15);
                    v469.Activated:Connect(function() -- Line: 2079
                        -- upvalues: u473 (copy), submitBuy (ref), u447 (copy)
                        if u473 then
                            submitBuy(u447);
                        end;
                    end);
                end;

                v469.AnchorPoint = Vector2.new(0, 1);
                v469.Position = UDim2.new(0, v452, 1, -v452);
                v469.Size = UDim2.new(1, -v452 * 2, 0, 44);

                if p450 then
                    local v475 = pixelButton(p446, "CloseSheet", "", Color3_fromRGB_ret13, 12);
                    v475.AnchorPoint = Vector2.new(1, 0);
                    v475.Position = UDim2.new(1, -v452 + 2, 0, v452 - 2);
                    v475.Size = UDim2.fromOffset(32, 30);
                    cross(v475);
                    v475.Activated:Connect(function() -- Line: 2093
                        -- upvalues: GameAudio (ref), closeSheet (ref)
                        GameAudio.Play("Click");
                        closeSheet();
                    end);
                end;
            end;

            if v416 and u419 then
                local v476 = BonfireUiSprites.Frame("well", Frame7, "Detail");
                v476.AnchorPoint = Vector2.new(1, 0);
                v476.Position = UDim2.new(1, 0, 0, v417);
                v476.Size = UDim2.fromOffset(v420, v418);
                buildDetail(v476, v416, v420, v418, false);
            elseif v416 and u51 then
                local TextButton2 = Instance.new("TextButton");
                TextButton2.Name = "SheetShade";
                TextButton2.AutoButtonColor = false;
                TextButton2.Text = "";
                TextButton2.BackgroundColor3 = Color3_fromRGB_ret23;
                TextButton2.BackgroundTransparency = 0.35;
                TextButton2.BorderSizePixel = 0;
                TextButton2.Size = UDim2.fromScale(1, 1);
                TextButton2.Parent = Frame7;
                TextButton2.Activated:Connect(function() -- Line: 2116
                    -- upvalues: closeSheet (ref)
                    closeSheet();
                end);
                local math_min_ret = math.min(v305 - 12, 400);
                local math_min_ret2 = math.min(v257 - 8, 340);
                local v477 = BonfireUiSprites.Frame("panel", TextButton2, "Sheet");
                v477.AnchorPoint = Vector2.new(0.5, 0.5);
                v477.Position = UDim2.fromScale(0.5, 0.5);
                v477.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);
                v477.Active = true;
                buildDetail(v477, v416, math_min_ret, math_min_ret2, true);
                u76 = v477;
                u77 = TextButton2;

                if u75 then
                    u75 = false;
                    DialogMotion.Open(v477, {
                        shadeAlpha = 0.35,
                        shade = TextButton2,
                        bottomInset = BonfireUiSprites.INSET.panel
                    });
                end;
            end;
        elseif u40 == "board" then
            local math_floor_ret = math.floor((v305 - 8) / 3);

            for i, v in ipairs({ { "Top 10", "[Pyre Sovereign] title" }, { "Top 100", "Solar Eclipse Aura + [Hearthlord]" }, { "Top 500", "+50k bonus EP" } }) do
                local v478 = BonfireUiSprites.Frame("card", Frame7, "Tier" .. i, Color3_fromRGB_ret7);
                v478.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + 4), 0);
                v478.Size = UDim2.fromOffset(math_floor_ret, v306);
                local v479 = BonfireUiSprites.Icon(v478, "trophy", 18);
                v479.AnchorPoint = Vector2.new(0, 0.5);
                v479.Position = UDim2.new(0, 6, 0.5, -1);

                if i == 2 then
                    v479.ImageColor3 = Color3.fromRGB(220, 220, 235);
                elseif i == 3 then
                    v479.ImageColor3 = Color3.fromRGB(230, 150, 100);
                end;

                local v480;

                if v236 then
                    v480 = v[1];
                else
                    v480 = v[1] .. ": " .. v[2];
                end;

                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Text";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Text = v480;
                TextLabel2.TextColor3 = Color3_fromRGB_ret17;
                TextLabel2.TextSize = 12;
                TextLabel2.FontFace = FONT_SEMI or FONT;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Parent = v478;
                TextLabel2.Position = UDim2.fromOffset(28, -1);
                TextLabel2.Size = UDim2.new(1, -34, 1, 0);
            end;

            local v481 = v306 + v237;
            local v482 = v235 and 40 or 46;
            local v483 = BonfireUiSprites.Frame("well", Frame7, "BoardArea");
            v483.Position = UDim2.fromOffset(0, v481);
            v483.Size = UDim2.new(1, 0, 0, v257 - v481 - v482 - v237);
            local well = BonfireUiSprites.INSET.well;
            local v484 = u260.leaderboard or {};

            if #v484 == 0 then
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Empty";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Text = "No one has burned anything yet this season. Be the first!";
                TextLabel2.TextColor3 = Color3_fromRGB_ret17;
                TextLabel2.TextSize = 14;
                TextLabel2.FontFace = FONT_BODY or FONT;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Parent = v483;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel2.Size = UDim2.fromScale(1, 1);
            else
                local ScrollingFrame = Instance.new("ScrollingFrame");
                ScrollingFrame.Name = "List";
                ScrollingFrame.BackgroundTransparency = 1;
                ScrollingFrame.BorderSizePixel = 0;
                ScrollingFrame.ScrollBarThickness = 6;
                ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret16;
                ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
                ScrollingFrame.CanvasSize = UDim2.new();
                ScrollingFrame.Selectable = false;
                ScrollingFrame.Parent = v483;
                ScrollingFrame.Position = UDim2.fromOffset(well, well);
                ScrollingFrame.Size = UDim2.new(1, -well * 2, 1, -well * 2);
                local v485 = v235 and 34 or 40;

                for i, v in ipairs(v484) do
                    local v486;

                    if v.userId == LocalPlayer.UserId then
                        v486 = Color3_fromRGB_ret3;
                    else
                        v486 = Color3_fromRGB_ret;
                    end;

                    local v487 = BonfireUiSprites.Frame("card", ScrollingFrame, "Row" .. i, v486);
                    v487.Position = UDim2.fromOffset(0, (i - 1) * (v485 + 4));
                    v487.Size = UDim2.new(1, -10, 0, v485);
                    local v488 = v.rank or i;

                    if v488 <= 3 then
                        local v489 = BonfireUiSprites.Icon(v487, "trophy", v485 - 14);
                        v489.AnchorPoint = Vector2.new(0, 0.5);
                        v489.Position = UDim2.new(0, 8, 0.5, -1);

                        if v488 == 2 then
                            v489.ImageColor3 = Color3.fromRGB(220, 220, 235);
                        elseif v488 == 3 then
                            v489.ImageColor3 = Color3.fromRGB(230, 150, 100);
                        end;
                    end;

                    local v490;

                    if v488 <= 3 then
                        v490 = Color3_fromRGB_ret15;
                    else
                        v490 = Color3_fromRGB_ret17;
                    end;

                    local TextLabel2 = Instance.new("TextLabel");
                    TextLabel2.Name = "Rank";
                    TextLabel2.BackgroundTransparency = 1;
                    TextLabel2.Text = "#" .. v488;
                    TextLabel2.TextColor3 = v490;
                    TextLabel2.TextSize = 14;
                    TextLabel2.FontFace = FONT_SEMI or FONT;
                    TextLabel2.TextStrokeTransparency = 1;
                    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel2.Parent = v487;
                    TextLabel2.Position = UDim2.fromOffset(v488 > 3 and 10 or v485 - 2, -1);
                    TextLabel2.Size = UDim2.new(0, 50, 1, 0);
                    local v491 = tostring(v.name);
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Name";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.Text = v491;
                    TextLabel3.TextColor3 = Color3_new_ret;
                    TextLabel3.TextSize = 14;
                    TextLabel3.FontFace = FONT_SEMI or FONT;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel3.Parent = v487;
                    TextLabel3.Position = UDim2.fromOffset(v485 + 50, -1);
                    TextLabel3.Size = UDim2.new(1, -(v485 + 50 + 170), 1, 0);
                    local v492 = BonfireUiSprites.Icon(v487, "coin", 16);
                    v492.AnchorPoint = Vector2.new(1, 0.5);
                    v492.Position = UDim2.new(1, -128, 0.5, -1);
                    local v493 = commas(v.score or 0);
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Score";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.Text = v493;
                    TextLabel4.TextColor3 = Color3_fromRGB_ret15;
                    TextLabel4.TextSize = 14;
                    TextLabel4.FontFace = FONT_SEMI or FONT;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel4.Parent = v487;
                    TextLabel4.AnchorPoint = Vector2.new(1, 0);
                    TextLabel4.Position = UDim2.new(1, -10, 0, -1);
                    TextLabel4.Size = UDim2.new(0, 114, 1, 0);
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                end;

                local v494 = #v484 * (v485 + 4);
                ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v494);
                u58.board = ScrollingFrame;
                local board = u57.board;

                if board then
                    local math_max_ret = math.max(0, v494 - ScrollingFrame.AbsoluteSize.Y);
                    ScrollingFrame.CanvasPosition = Vector2.new(0, (math.clamp(board.Y, 0, math_max_ret)));
                end;
            end;

            local v495 = BonfireUiSprites.Frame("card", Frame7, "Me", Color3_fromRGB_ret3);
            v495.AnchorPoint = Vector2.new(0, 1);
            v495.Position = UDim2.new(0, 0, 1, 0);
            v495.Size = UDim2.new(1, 0, 0, v482);
            local v496 = u260.rank or 0;
            local v497 = v496 == 0 and "Burn anything to get on the board." or (v496 > 500 and "Reach the Top 500 for +50k bonus EP." or (v496 > 100 and "Reach the Top 100 for the Solar Eclipse Aura." or (v496 > 10 and "Reach the Top 10 for [Pyre Sovereign]." or "You\'re in the Top 10. Hold your spot!")));
            local v498 = label(v495, "You", (v496 <= 0 and "You: unranked" or "You: #" .. v496) .. "  ·  " .. commas(u260.seasonScore or 0) .. " EP", Color3_new_ret, v235 and 13 or 15, FONT, true);
            v498.Position = UDim2.fromOffset(10, -1);
            v498.Size = UDim2.new(0.5, -10, 1, 0);

            if not v236 then
                local Color3_fromRGB_ret24 = Color3.fromRGB(255, 232, 200);
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Goal";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Text = v497;
                TextLabel2.TextColor3 = Color3_fromRGB_ret24;
                TextLabel2.TextSize = 12;
                TextLabel2.FontFace = FONT_BODY or FONT;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Parent = v495;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel2.AnchorPoint = Vector2.new(1, 0);
                TextLabel2.Position = UDim2.new(1, -10, 0, 0);
                TextLabel2.Size = UDim2.new(0.5, -10, 1, 0);
            end;
        end;

        if u54 then
            local math_min_ret = math.min(v305 - 20, 520);
            local v499;

            if u54.ok then
                v499 = Color3_fromRGB_ret10;
            else
                v499 = Color3_fromRGB_ret11;
            end;

            local v500 = BonfireUiSprites.Frame("card", Frame7, "Toast", v499);
            v500.AnchorPoint = Vector2.new(0.5, 1);
            v500.Position = UDim2.new(0.5, 0, 1, (u40 ~= "burn" or not u260.active) and -6 or -((v235 and 50 or 58) + 6));
            v500.Size = UDim2.fromOffset(math_min_ret, 38);
            v500.ZIndex = 20;
            local v501 = BonfireUiSprites.Icon(v500, u54.ok and "check" or "lock", 20);
            v501.AnchorPoint = Vector2.new(0, 0.5);
            v501.Position = UDim2.new(0, 8, 0.5, -1);
            v501.ZIndex = 21;
            local v502 = label(v500, "Text", u54.text, Color3_new_ret, 13, FONT_SEMI, true);
            v502.Position = UDim2.fromOffset(34, -1);
            v502.Size = UDim2.new(1, -42, 1, 0);
            v502.ZIndex = 21;
        end;

        u70 = nil;
        u71 = nil;
        u72 = nil;

        if u56 then
            local u503 = u56;
            local TextButton2 = Instance.new("TextButton");
            TextButton2.Name = "ConfirmShade";
            TextButton2.AutoButtonColor = false;
            TextButton2.Text = "";
            TextButton2.BackgroundColor3 = Color3_fromRGB_ret23;
            TextButton2.BackgroundTransparency = 0.3;
            TextButton2.BorderSizePixel = 0;
            TextButton2.Size = UDim2.fromScale(1, 1);
            TextButton2.ZIndex = 30;
            TextButton2.Parent = Frame2;
            TextButton2.Activated:Connect(function() -- Line: 2262
                -- upvalues: closeConfirm (ref)
                closeConfirm();
            end);
            local v504 = v234 < 380;
            local v505 = v504 and 26 or 32;
            local v506 = v505 + 2;
            local math_min_ret = math.min(v233 - 24, 480);
            local math_min_ret2 = math.min(v234 - 12, (v504 and 88 or 96) + #u503.lines * v506 + 56);
            local v507 = BonfireUiSprites.Frame("panel", TextButton2, "Dialog");
            v507.AnchorPoint = Vector2.new(0.5, 0.5);
            v507.Position = UDim2.fromScale(0.5, 0.5);
            v507.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);
            v507.Active = true;
            local v508 = BonfireUiSprites.INSET.panel + 4;
            local v509;

            if u503.icon then
                itemIcon(v507, u503.icon, 40).Position = UDim2.fromOffset(v508, v508);
                v509 = v508 + 48;
            else
                v509 = v508;
            end;

            local v510;

            if u503.danger then
                v510 = Color3_fromRGB_ret22;
            else
                v510 = Color3_fromRGB_ret15;
            end;

            local v511 = label(v507, "Title", u503.title, v510, 18, FONT, true);
            v511.Position = UDim2.fromOffset(v509, v508);
            v511.Size = UDim2.new(1, -(v509 + v508), 0, 40);
            local v512 = v508 + 44;

            for i, v in ipairs(u503.lines) do
                local v513 = u503.lineColors and u503.lineColors[i] or Color3_fromRGB_ret17;
                local v514;

                if u503.lineColors and u503.lineColors[i] then
                    v514 = FONT_SEMI;
                else
                    v514 = FONT_BODY;
                end;

                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Line" .. i;
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Text = v;
                TextLabel2.TextColor3 = v513;
                TextLabel2.TextSize = v504 and 12 or 13;
                TextLabel2.FontFace = v514 or FONT;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.Parent = v507;
                TextLabel2.TextWrapped = true;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel2.Position = UDim2.fromOffset(v508, v512);
                TextLabel2.Size = UDim2.new(1, -v508 * 2, 0, v505);
                v512 = v512 + v506;
            end;

            local v515 = pixelButton(v507, "Cancel", "Cancel", Secondary, 15);
            v515.AnchorPoint = Vector2.new(0, 1);
            v515.Position = UDim2.new(0, v508, 1, -v508 + 2);
            v515.Size = UDim2.fromOffset(120, 44);
            v515.Activated:Connect(function() -- Line: 2300
                -- upvalues: GameAudio (ref), closeConfirm (ref)
                GameAudio.Play("Click");
                closeConfirm();
            end);
            local v516;

            if u503.danger then
                v516 = Color3_fromRGB_ret13;
            else
                v516 = Color3_fromRGB_ret12;
            end;

            local v517, v518 = pixelButton(v507, "Confirm", u503.confirmText, v516, 15);
            v517.AnchorPoint = Vector2.new(1, 1);
            v517.Position = UDim2.new(1, -v508, 1, -v508 + 2);
            v517.Size = UDim2.new(1, -(v508 * 2 + 128), 0, 44);
            u70 = v517;
            u71 = v518;
            local CaptionShadow = v517:FindFirstChild("CaptionShadow");

            if not (CaptionShadow and CaptionShadow:IsA("TextLabel")) then
                CaptionShadow = nil;
            end;

            u72 = CaptionShadow;
            syncConfirmLock(true);
            v517.Activated:Connect(function() -- Line: 2313
                -- upvalues: u503 (copy), GameAudio (ref), u56 (ref), u70 (ref), u71 (ref), u72 (ref)
                if u503.unlockAt and os.clock() < u503.unlockAt then
                    GameAudio.Play("Click");

                    return;
                end;

                GameAudio.Play("DialogConfirm");
                u56 = nil;
                u70 = nil;
                u71 = nil;
                u72 = nil;
                u503.onConfirm();
            end);
            u68 = v507;
            u69 = TextButton2;

            if u67 then
                u67 = false;
                DialogMotion.Open(v507, {
                    shadeAlpha = 0.3,
                    shade = TextButton2,
                    bottomInset = BonfireUiSprites.INSET.panel
                });
            end;

            if not UserInputService.GamepadEnabled then
                v517 = nil;
            end;

            GuiService.SelectedObject = v517;
        end;
    end;

    u81 = {
        Open = function(p519: table?) -- Line: 2345, Name: Open
            -- upvalues: u39 (ref), u53 (ref), u37 (ref), u40 (ref), u36 (copy), u80 (ref), u62 (ref), Frame (copy), TextButton (copy), u79 (copy), u56 (ref), u67 (ref), u51 (ref), u75 (ref), u45 (ref), u47 (ref), u46 (ref), u48 (ref), u41 (ref), DialogMotion (ref), PlayerGui (copy), u38 (ref), GameAudio (ref), u60 (ref), RunService (ref), GuiService (ref), syncConfirmLock (copy), updateCountdown (copy), u59 (ref), BonfireUiSprites (ref)
            if p519 then
                u39 = p519;
                u53 = false;
                local v520;

                if typeof(p519.eligible) == "table" then
                    v520 = #p519.eligible > 0;
                else
                    v520 = false;
                end;

                if not u37 then
                    u40 = p519.active and (v520 or (p519.ep or 0) == 0) and "burn" or "exchange";
                end;
            else
                u53 = false;
                u36:FireServer("Get");
                task.delay(6, function() -- Line: 2356
                    -- upvalues: u37 (ref), u39 (ref), u53 (ref), u80 (ref)
                    if u37 and not u39 then
                        u53 = true;
                        u80();
                    end;
                end);
            end;

            local v521 = u37;
            u37 = true;
            u62 = u62 + 1;
            Frame.Visible = true;
            TextButton.Visible = true;
            u79.Visible = true;
            u56 = nil;
            u67 = false;
            u51 = false;
            u75 = false;

            if not v521 then
                u45 = {};
                u47 = 0;
                u46 = nil;
                u48 = "";
                u41 = "all";
                DialogMotion.Stop(u79);

                if PlayerGui:GetAttribute("DialogOpen") ~= true then
                    u38 = true;
                    PlayerGui:SetAttribute("DialogOpen", true);
                end;

                GameAudio.Play("DialogOpen");
            end;

            u80();

            if u60 then
                u60:Disconnect();
                u60 = nil;
            end;

            local u522 = 0;
            local u523 = 0;
            u60 = RunService.RenderStepped:Connect(function(p524) -- Line: 424
                -- upvalues: u522 (ref), GuiService (ref), u523 (ref), u56 (ref), syncConfirmLock (ref), updateCountdown (ref), u59 (ref)
                u522 = u522 + p524 * (GuiService.ReducedMotionEnabled and 0.55 or 1);
                u523 = u523 + p524;

                if u56 and u56.unlockAt then
                    syncConfirmLock(false);
                end;

                if u523 >= 1 then
                    u523 = 0;
                    updateCountdown();
                end;

                for _, v in ipairs(u59) do
                    if v.image.Parent then
                        local v525 = math.floor(u522 * v.fps) % v.frames;
                        local v526 = v.frameList and (v.frameList[v525 + 1] or 0) or v525;
                        v.image.ImageRectOffset = Vector2.new(v.x + v526 % v.cols * v.w, v.y + v526 // v.cols * v.h);
                    end;
                end;
            end);

            if not v521 then
                DialogMotion.Open(u79, {
                    shadeAlpha = 0.4,
                    shade = TextButton,
                    bottomInset = BonfireUiSprites.INSET.panel
                });
            end;
        end,

        Close = function() -- Line: 2393, Name: Close
            -- upvalues: u37 (ref), u45 (ref), u47 (ref), u46 (ref), u48 (ref), u62 (ref), u56 (ref), u70 (ref), u71 (ref), u72 (ref), u67 (ref), u51 (ref), u75 (ref), u68 (ref), DialogMotion (ref), u69 (ref), u74 (ref), u76 (ref), u77 (ref), u78 (ref), u60 (ref), GameAudio (ref), u38 (ref), PlayerGui (copy), GuiService (ref), Frame (copy), u79 (copy), TextButton (copy), BonfireUiSprites (ref)
            if not u37 then
                return;
            end;

            u37 = false;
            u45 = {};
            u47 = 0;
            u46 = nil;
            u48 = "";
            u62 = u62 + 1;
            local u527 = u62;
            u56 = nil;
            u70 = nil;
            u71 = nil;
            u72 = nil;
            u67 = false;
            u51 = false;
            u75 = false;

            if u68 then
                DialogMotion.Stop(u68);
                u68 = nil;
                u69 = nil;
                u74 = false;
            end;

            if u76 then
                DialogMotion.Stop(u76);
                u76 = nil;
                u77 = nil;
                u78 = false;
            end;

            if u60 then
                u60:Disconnect();
                u60 = nil;
            end;

            GameAudio.Play("DialogClose");

            if u38 and PlayerGui:GetAttribute("DialogVisible") ~= true then
                PlayerGui:SetAttribute("DialogOpen", nil);
            end;

            u38 = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(Frame) then
                GuiService.SelectedObject = nil;
            end;

            DialogMotion.Close(u79, {
                shade = TextButton,
                bottomInset = BonfireUiSprites.INSET.panel
            }, function() -- Line: 2430
                -- upvalues: u62 (ref), u527 (copy), u37 (ref), Frame (ref)
                if u62 ~= u527 or u37 then
                    return;
                end;

                Frame.Visible = false;
            end);
        end,

        IsOpen = function() -- Line: 2435, Name: IsOpen
            -- upvalues: u37 (ref)
            return u37;
        end,

        Update = function(p528: table) -- Line: 2438, Name: Update
            -- upvalues: u39 (ref), u52 (ref), u53 (ref), u37 (ref), u80 (ref)
            u39 = p528;
            u52 = false;
            u53 = false;

            if u37 then
                u80();
            end;
        end,

        ShowBanner = function(p529: boolean, p530: string) -- Line: 2444, Name: ShowBanner
            -- upvalues: u52 (ref), u37 (ref), showToast (copy)
            u52 = false;

            if u37 then
                showToast(p529, p530);
            end;
        end
    };
    TextButton.Activated:Connect(function() -- Line: 2450
        -- upvalues: u81 (ref)
        u81.Close();
    end);
    UserInputService.InputBegan:Connect(function(p531, p532) -- Line: 2452
        -- upvalues: u37 (ref), u56 (ref), u70 (ref), u71 (ref), u72 (ref), GameAudio (ref), closeConfirm (copy), u51 (ref), closeSheet (copy), u81 (ref), u40 (ref), u41 (ref), u47 (ref), u48 (ref), u80 (ref)
        if not u37 then
            return;
        end;

        local KeyCode = p531.KeyCode;

        if u56 then
            if KeyCode ~= Enum.KeyCode.Return and KeyCode ~= Enum.KeyCode.KeypadEnter then
                if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
                    closeConfirm();
                end;

                return;
            end;

            if u56.unlockAt and os.clock() < u56.unlockAt then
                return;
            end;

            if u56.danger then
                return;
            end;

            local onConfirm = u56.onConfirm;
            u56 = nil;
            u70 = nil;
            u71 = nil;
            u72 = nil;
            GameAudio.Play("DialogConfirm");
            onConfirm();

            return;
        end;

        if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
            if u51 then
                closeSheet();

                return;
            end;

            u81.Close();

            return;
        end;

        if p532 then
            return;
        end;

        if KeyCode == Enum.KeyCode.One then
            if u40 == "burn" then
                return;
            end;

            GameAudio.Play("TabSwitch");

            if u40 == "burn" and u41 == "gems" then
                u47 = 0;
                u48 = "";
            end;

            u40 = "burn";
            u51 = false;
            u80();

            return;
        end;

        if KeyCode == Enum.KeyCode.Two then
            if u40 == "exchange" then
                return;
            end;

            GameAudio.Play("TabSwitch");

            if u40 == "burn" and u41 == "gems" then
                u47 = 0;
                u48 = "";
            end;

            u40 = "exchange";
            u51 = false;
            u80();

            return;
        end;

        if KeyCode == Enum.KeyCode.Three then
            if u40 == "board" then
                return;
            end;

            GameAudio.Play("TabSwitch");

            if u40 == "burn" and u41 == "gems" then
                u47 = 0;
                u48 = "";
            end;

            u40 = "board";
            u51 = false;
            u80();

            return;
        end;

        if KeyCode ~= Enum.KeyCode.ButtonL1 then
            if KeyCode == Enum.KeyCode.ButtonR1 then
                local v533 = u40 == "burn" and "exchange" or "board";

                if u40 == v533 then
                    return;
                end;

                GameAudio.Play("TabSwitch");

                if u40 == "burn" and u41 == "gems" then
                    u47 = 0;
                    u48 = "";
                end;

                u40 = v533;
                u51 = false;
                u80();
            end;

            return;
        end;

        local v534 = u40 == "board" and "exchange" or "burn";

        if u40 == v534 then
            return;
        end;

        GameAudio.Play("TabSwitch");

        if u40 == "burn" and u41 == "gems" then
            u47 = 0;
            u48 = "";
        end;

        u40 = v534;
        u51 = false;
        u80();
    end);
    local u535 = false;
    u35:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 2495
        -- upvalues: u37 (ref), u535 (ref), u80 (ref)
        if not u37 or u535 then
            return;
        end;

        u535 = true;
        task.defer(function() -- Line: 2498
            -- upvalues: u535 (ref), u37 (ref), u80 (ref)
            u535 = false;

            if u37 then
                u80();
            end;
        end);
    end);

    local function onPolicyChanged() -- Line: 2504
        -- upvalues: u49 (ref), PlayerPolicy (ref), LocalPlayer (copy), u51 (ref), u37 (ref), u80 (ref)
        if u49 and (PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) and PlayerPolicy.IsBonfireBannerReward(u49)) then
            u49 = nil;
            u51 = false;
        end;

        if u37 then
            u80();
        end;
    end;

    local u536 = LocalPlayer:GetAttributeChangedSignal("PolicyLoaded"):Connect(onPolicyChanged);
    local u537 = LocalPlayer:GetAttributeChangedSignal("PaidRandomRestricted"):Connect(onPolicyChanged);
    u35.Destroying:Once(function() -- Line: 2513
        -- upvalues: u536 (copy), u537 (copy)
        u536:Disconnect();
        u537:Disconnect();
    end);

    return u81;
end;

return v1;