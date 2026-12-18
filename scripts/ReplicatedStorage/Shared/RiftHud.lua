-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameConsole = require(script_Parent.GameConsole);
local HudDevice = require(script_Parent.HudDevice);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetUiKit = require(script_Parent.PetUiKit);
local WorldNames = require(script_Parent.WorldNames);
local v1 = {};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 208, 110);
local Color3_fromRGB_ret3 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret5 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret6 = Color3.fromRGB(84, 204, 140);
local Color3_fromRGB_ret7 = Color3.fromRGB(228, 86, 72);
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 140, 124);
local Color3_fromRGB_ret9 = Color3.fromRGB(142, 224, 255);
local Color3_fromRGB_ret10 = Color3.fromRGB(8, 18, 26);
local Color3_fromRGB_ret11 = Color3.fromRGB(120, 124, 134);
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local TweenInfo_new_ret = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function moving() -- Line: 66
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function grouped(p2: number) -- Line: 70
    return string.format("%.0f", (math.max(0, p2))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function blank(p3: userdata, p4: string, p5: number) -- Line: 75
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p5;
    Frame.Parent = p3;

    return Frame;
end;

local function solid(p6: userdata, p7: string, p8, p9: number) -- Line: 85
    local Frame = Instance.new("Frame");
    Frame.Name = p7;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p9;
    Frame.Parent = p6;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p8;

    return Frame;
end;

local function text(p10: userdata, p11: string, p12: string, p13: number, p14, p15: number, p16: any, p17: boolean?) -- Line: 93
    -- upvalues: FONT_MEDIUM (copy), FONT_SEMI (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p11;
    TextLabel.BackgroundTransparency = 1;
    local v18;

    if p16 == true then
        v18 = FONT_MEDIUM;
    elseif p16 == "semi" then
        v18 = FONT_SEMI;
    else
        v18 = FONT;
    end;

    TextLabel.FontFace = v18;
    TextLabel.Text = p12;
    TextLabel.TextSize = p13;
    TextLabel.TextColor3 = p14;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = p15;
    TextLabel.Parent = p10;

    if p17 == nil then
        if p16 == true then
            p17 = false;
        else
            p17 = p16 ~= "semi";
        end;
    end;

    if p17 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function frameBox(p19: userdata, p20: string, p21, p22: number, p23: number, p24: boolean, p25: string?) -- Line: 114
    -- upvalues: GameConsole (copy)
    local v26 = GameConsole.Box(p25 or "ImageLabel", p19, p20, p21, p22);
    v26.ZIndex = p23;
    v26.SliceScale = p24 and 0.7 or 1;
    local ChatFill = v26:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ZIndex = p23;
    local v27;

    if p24 then
        v27 = UDim2.fromOffset(5, 6);
    else
        v27 = UDim2.fromOffset(7, 8);
    end;

    ChatFill.Position = v27;
    local v28;

    if p24 then
        v28 = UDim2.new(1, -12, 1, -13);
    else
        v28 = UDim2.new(1, -17, 1, -18);
    end;

    ChatFill.Size = v28;

    return v26, ChatFill;
end;

local function petArt(p29: userdata, p30: number, p31: number, p32: number, p33: boolean) -- Line: 127
    -- upvalues: ItemAtlas (copy), ItemIcon (copy), Color3_fromRGB_ret11 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Face";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p32;
    Frame.Parent = p29;
    Frame.Size = UDim2.fromOffset(p31, p31);
    local v34 = ItemAtlas[p30];

    if v34 then
        ItemIcon.Draw(Frame, v34, UDim2.fromScale(1, 1), true);
    end;

    for _, descendant in ipairs(Frame:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = p32;
        end;

        if p33 and descendant:IsA("ImageLabel") then
            descendant.ImageColor3 = Color3_fromRGB_ret11;
            descendant.ImageTransparency = 0.35;
        end;
    end;

    return Frame;
end;

local function energyMax(p35: number) -- Line: 142
    -- upvalues: PetBattleConfig (copy)
    local Pet = PetBattleConfig.GetPet(p35);

    return not (Pet and (Pet.maxEnergy and Pet.maxEnergy > 0)) and 100 or Pet.maxEnergy;
end;

local function energyShare(p36: table) -- Line: 148
    -- upvalues: PetBattleConfig (copy)
    local Pet = PetBattleConfig.GetPet(p36.petId);
    local v37 = not (Pet and (Pet.maxEnergy and Pet.maxEnergy > 0)) and 100 or Pet.maxEnergy;
    local v38 = tonumber(p36.energy) or v37 / 2;

    return math.clamp(v38 / v37, 0, 1);
end;

function v1.mount(u39: userdata, u40: userdata, u41: function) -- Line: 156
    -- upvalues: GameConsole (copy), HudDevice (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret2 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret6 (copy), frameBox (copy), Color3_fromRGB_ret3 (copy), petArt (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), FONT_SEMI (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret9 (copy), PetBattleConfig (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret5 (copy), grouped (copy), Color3_fromRGB_ret2 (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret4 (copy), text (copy), PetUiKit (copy), WorldNames (copy), ReplicatedStorage (copy), UserInputService (copy)
    local BindableEvent = Instance.new("BindableEvent");
    local u42 = false;
    local u43 = nil;
    local u44 = 0;
    local u45 = false;
    local u46 = nil;
    local u47 = false;
    local u48 = "";
    local u49 = GameConsole.Box("ImageButton", u39, "RiftTeamCard", GameConsole.GLASS, GameConsole.GLASS_TRANSPARENCY);
    u49.Selectable = true;
    u49.Visible = false;
    u49.ZIndex = 6;
    local ChatFill = u49:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ZIndex = 6;
    GameConsole.Pressable(u49);
    local Frame = Instance.new("Frame");
    Frame.Name = "Rows";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 7;
    Frame.Parent = u49;
    local u50 = {
        x = 8,
        y = 8,
        width = 0,
        height = 0
    };
    local u51 = nil;
    local u52 = false;
    local u53 = false;
    local u54 = {};
    local u55 = nil;
    local u56 = nil;
    local u57 = "";
    local u58 = false;
    local u59 = {
        face = 32,
        inset = 10,
        rowH = 50,
        gap = 4,
        footH = 32,
        name = 13,
        small = 11
    };

    local function publish() -- Line: 190
        -- upvalues: u52 (ref), u50 (copy), u53 (ref), u39 (copy)
        local v60 = u52 and u50.width > 0;

        if not (v60 or u53) then
            return;
        end;

        u53 = v60;

        if not v60 then
            if u39:GetAttribute("HudProfileOwner") == "rift" then
                u39:SetAttribute("HudProfileOwner", nil);
                u39:SetAttribute("HudProfileLeft", nil);
                u39:SetAttribute("HudProfileRight", nil);
                u39:SetAttribute("HudProfileBottom", nil);
            end;

            return;
        end;

        u39:SetAttribute("HudProfileOwner", "rift");
        u39:SetAttribute("HudProfileLeft", u50.x);
        u39:SetAttribute("HudProfileRight", u50.x + u50.width);
        u39:SetAttribute("HudProfileBottom", u50.y + u50.height);
    end;

    local function team() -- Line: 209
        -- upvalues: u43 (ref)
        local v61 = u43;

        if v61 and typeof(v61.team) == "table" then
            return v61.team;
        end;

        return nil;
    end;

    local function rowCount() -- Line: 216
        -- upvalues: u43 (ref)
        local v62 = u43;
        local v63;

        if v62 and typeof(v62.team) == "table" then
            v63 = v62.team;
        else
            v63 = nil;
        end;

        return v63 and #v63 > 0 and #v63 or 1;
    end;

    local function measure() -- Line: 222
        -- upvalues: u39 (copy), u58 (ref), HudDevice (ref), GuiService (ref), u59 (copy), u50 (copy), u43 (ref), u49 (copy), ChatFill (copy), u51 (ref), Frame (copy), publish (copy)
        local AbsoluteSize = u39.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        u58 = HudDevice.Compact(u39);
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v64 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v64);
        local math_max_ret = math.max(0, math_round_ret);
        local math_min_ret = math.min(AbsoluteSize.X * 0.006, 10);
        local math_round_ret2 = math.round(math_min_ret);
        local math_max_ret2 = math.max(6, math_round_ret2);
        local v65;

        if u58 then
            local math_min_ret2 = math.min(AbsoluteSize.X * 0.03, AbsoluteSize.Y * 0.07);
            local math_round_ret3 = math.round(math_min_ret2);
            v65 = math.clamp(math_round_ret3, 24, 30);
        else
            local math_min_ret2 = math.min(AbsoluteSize.X * 0.026, AbsoluteSize.Y * 0.046);
            local math_round_ret3 = math.round(math_min_ret2);
            v65 = math.clamp(math_round_ret3, 30, 40);
        end;

        u59.face = v65;
        u59.inset = u58 and 7 or 10;
        u59.rowH = u59.face + (u58 and 13 or 18);
        u59.gap = u58 and 2 or 4;
        local v66;

        if u58 then
            v66 = 11;
        else
            local math_round_ret3 = math.round(u59.face * 0.38);
            v66 = math.clamp(math_round_ret3, 12, 15);
        end;

        u59.name = v66;
        u59.small = u58 and 10 or 12;
        u59.footH = (u58 and 13 or 18) + u59.small + 6;
        local v67;

        if u58 then
            local math_round_ret3 = math.round(AbsoluteSize.X * 0.2);
            v67 = math.clamp(math_round_ret3, 170, 210);
        else
            local math_round_ret3 = math.round(AbsoluteSize.X * 0.19);
            v67 = math.clamp(math_round_ret3, 260, 320);
        end;

        u50.width = v67;
        local v68 = u43;
        local v69;

        if v68 and typeof(v68.team) == "table" then
            v69 = v68.team;
        else
            v69 = nil;
        end;

        local v70 = v69 and #v69 > 0 and #v69 or 1;
        u50.height = u59.inset * 2 + v70 * u59.rowH + v70 * u59.gap + u59.footH;
        u50.x = math_max_ret2;

        if math_max_ret <= 0 then
            math_max_ret = math_max_ret2;
        end;

        local v71 = math.round(AbsoluteSize.Y * 0.62) - u50.height;
        local math_min_ret2 = math.min(math_max_ret + 2, v71);
        u50.y = math.max(math_max_ret2, math_min_ret2);
        u49.SliceScale = u58 and 0.7 or 1;
        local v72;

        if u58 then
            v72 = UDim2.fromOffset(5, 6);
        else
            v72 = UDim2.fromOffset(7, 8);
        end;

        ChatFill.Position = v72;
        local v73;

        if u58 then
            v73 = UDim2.new(1, -12, 1, -13);
        else
            v73 = UDim2.new(1, -17, 1, -18);
        end;

        ChatFill.Size = v73;
        u49.Size = UDim2.fromOffset(u50.width, u50.height);

        if not u51 then
            u49.Position = UDim2.fromOffset(u50.x, u50.y);
        end;

        local v74 = u59.inset - (u58 and 2 or 3);
        Frame.Position = UDim2.fromOffset(v74, v74);
        Frame.Size = UDim2.fromOffset(u50.width - v74 * 2 - (u58 and 3 or 4), u50.height - v74 * 2 - (u58 and 3 or 4));
        publish();
    end;

    local function setBar(p75: userdata?, p76: number, p77: boolean) -- Line: 256
        -- upvalues: GuiService (ref), TweenService (ref), TweenInfo_new_ret2 (ref)
        if not p75 then
            return;
        end;

        local UDim2_new_ret = UDim2.new(math.clamp(p76, 0, 1), 0, 1, 0);

        if p75.Size == UDim2_new_ret then
            return;
        end;

        if p77 and not GuiService.ReducedMotionEnabled then
            TweenService:Create(p75, TweenInfo_new_ret2, {
                Size = UDim2_new_ret
            }):Play();

            return;
        end;

        p75.Size = UDim2_new_ret;
    end;

    local function hpTint(p78: number) -- Line: 267
        -- upvalues: Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref)
        if p78 < 0.3 then
            return Color3_fromRGB_ret7;
        end;

        return Color3_fromRGB_ret6;
    end;

    local function petRow(p79: number, p80: table, p81: number, p82: number) -- Line: 272
        -- upvalues: frameBox (ref), Frame (copy), Color3_fromRGB_ret3 (ref), u58 (ref), u59 (copy), petArt (ref), Color3_fromRGB_ret (ref), Color3_new_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret9 (ref), PetBattleConfig (ref)
        local v83 = p80.owned == false;
        local v84 = not v83 and p80.alive == false;
        local v85, v86 = frameBox(Frame, "Pet" .. p79, Color3_fromRGB_ret3, 0, 7, u58);
        v85.Position = UDim2.fromOffset(0, p81);
        v85.Size = UDim2.fromOffset(p82, u59.rowH);
        petArt(v86, p80.petId, u59.face, 8, v83 or v84).Position = UDim2.fromOffset(0, 0);
        local v87 = u59.face + (u58 and 5 or 8);
        local v88 = p82 - (u58 and 12 or 17) - v87;
        local v89 = {
            hp = nil,
            energy = nil,
            pct = nil,
            petId = p80.petId
        };
        local v90 = tonumber(p80.hp) or 0;
        local math_clamp_ret = math.clamp(v90, 0, 1);

        if not u58 then
            local v91 = tostring(p80.name or "Pet");
            local name = u59.name;
            local v92;

            if v83 or v84 then
                v92 = Color3_fromRGB_ret;
            else
                v92 = Color3_new_ret;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Name";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI;
            TextLabel.Text = v91;
            TextLabel.TextSize = name;
            TextLabel.TextColor3 = v92;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 8;
            TextLabel.Parent = v86;
            TextLabel.Position = UDim2.fromOffset(v87, 0);
            TextLabel.Size = UDim2.fromOffset(v88 - 48, u59.name + 3);
            local string_format_ret = string.format("Lv %d", tonumber(p80.level) or 1);
            local small = u59.small;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Level";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = string_format_ret;
            TextLabel2.TextSize = small;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 8;
            TextLabel2.Parent = v86;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel2.Position = UDim2.fromOffset(v87 + v88 - 46, 0);
            TextLabel2.Size = UDim2.fromOffset(46, u59.name + 3);
        end;

        if v83 or v84 then
            local small = u59.small;
            local v93;

            if v83 then
                v93 = Color3_fromRGB_ret;
            else
                v93 = Color3_fromRGB_ret8;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "State";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI;
            TextLabel.Text = v83 and "Traded away" or (u58 and "KO" or "Knocked out");
            TextLabel.TextSize = small;
            TextLabel.TextColor3 = v93;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 8;
            TextLabel.Parent = v86;
            local v94 = u58 and 0 or u59.name + 3;
            TextLabel.Position = UDim2.fromOffset(v87, v94);
            TextLabel.Size = UDim2.fromOffset(v88, u59.face - v94);

            return v89;
        end;

        local v95;

        if u58 then
            local math_round_ret = math.round(u59.face * 0.3);
            v95 = math.max(7, math_round_ret);
        else
            local math_round_ret = math.round(u59.face * 0.2);
            v95 = math.max(6, math_round_ret);
        end;

        local v96 = u58 and 32 or 40;
        local math_max_ret = math.max(30, v88 - v96);
        local v97;

        if u58 then
            v97 = math.floor((u59.face - v95 - 4) / 2);
        else
            v97 = u59.face - v95 - 6;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Hp";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 8;
        Frame2.Parent = v86;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = Color3_fromRGB_ret10;
        Frame2.Position = UDim2.fromOffset(v87, v97);
        Frame2.Size = UDim2.fromOffset(math_max_ret, v95);
        local v98;

        if math_clamp_ret < 0.3 then
            v98 = Color3_fromRGB_ret7;
        else
            v98 = Color3_fromRGB_ret6;
        end;

        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Fill";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 9;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = v98;
        Frame3.Size = UDim2.new(math_clamp_ret, 0, 1, 0);
        v89.hp = Frame3;
        local string_format_ret = string.format("%d%%", (math.floor(math_clamp_ret * 100 + 0.5)));
        local small = u59.small;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Pct";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = string_format_ret;
        TextLabel.TextSize = small;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 10;
        TextLabel.Parent = v86;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.Position = UDim2.fromOffset(v87 + math_max_ret, v97 - 4);
        TextLabel.Size = UDim2.fromOffset(v96, v95 + 8);
        v89.pct = TextLabel;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Energy";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 8;
        Frame4.Parent = v86;
        Frame4.BackgroundTransparency = 0;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret10;
        Frame4.Position = UDim2.fromOffset(v87, v97 + v95 + 2);
        Frame4.Size = UDim2.fromOffset(math_max_ret, 3);
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Fill";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.ZIndex = 9;
        Frame5.Parent = Frame4;
        Frame5.BackgroundTransparency = 0;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret9;
        local UDim2_new = UDim2.new;
        local Pet = PetBattleConfig.GetPet(p80.petId);
        local v99 = not (Pet and (Pet.maxEnergy and Pet.maxEnergy > 0)) and 100 or Pet.maxEnergy;
        local v100 = tonumber(p80.energy) or v99 / 2;
        Frame5.Size = UDim2_new(math.clamp(v100 / v99, 0, 1), 0, 1, 0);
        v89.energy = Frame5;

        return v89;
    end;

    local u101 = nil;

    local function messageRow(p102: number, p103: number) -- Line: 329
        -- upvalues: frameBox (ref), Frame (copy), Color3_fromRGB_ret3 (ref), u58 (ref), u59 (copy), u45 (ref), Color3_new_ret (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), GameConsole (ref), Color3_fromRGB_ret5 (ref), FONT_SEMI (ref), u101 (ref)
        local v104, v105 = frameBox(Frame, "Message", Color3_fromRGB_ret3, 0, 7, u58);
        v104.Position = UDim2.fromOffset(0, p102);
        v104.Size = UDim2.fromOffset(p103, u59.rowH);
        local small = u59.small;
        local v106;

        if u45 then
            v106 = Color3_new_ret;
        else
            v106 = Color3_fromRGB_ret;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Text";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = u45 and "Your team didn\'t load." or "Loading your team...";
        TextLabel.TextSize = small;
        TextLabel.TextColor3 = v106;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 8;
        TextLabel.Parent = v105;
        TextLabel.TextWrapped = true;
        TextLabel.Size = UDim2.new(1, u45 and -84 or 0, 1, 0);

        if u45 then
            local v107, v108 = GameConsole.PixelButton(v105, "TryAgain", Color3_fromRGB_ret5);
            v107.Selectable = true;
            v107.AnchorPoint = Vector2.new(1, 0.5);
            v107.Position = UDim2.new(1, 0, 0.5, 0);
            v107.Size = UDim2.fromOffset(80, (math.max(26, u59.face - 2)));
            v107.ZIndex = 8;
            v108.ZIndex = 9;
            v108.FontFace = FONT_SEMI;
            v108.Text = "Try again";
            v108.TextSize = u59.small;
            v107.Activated:Connect(function() -- Line: 348
                -- upvalues: u101 (ref)
                u101();
            end);
        end;
    end;

    local function paintFooter() -- Line: 353
        -- upvalues: u43 (ref), u55 (ref), u58 (ref), grouped (ref), u56 (ref)
        local v109 = u43;
        local v110 = v109 and (tonumber(v109.motes) or 0) or 0;
        local v111 = v109 and (tonumber(v109.points) or 0) or 0;

        if u55 then
            u55.Text = string.format(u58 and "%s Motes" or "%s Star Motes", grouped(v110));
        end;

        if u56 then
            u56.Text = string.format(u58 and "%s pts" or "%s Rift Points", grouped(v111));
        end;
    end;

    local function footer(p112: number, p113: number) -- Line: 365
        -- upvalues: frameBox (ref), Frame (copy), Color3_fromRGB_ret3 (ref), u58 (ref), u59 (copy), Color3_new_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret2 (ref), u55 (ref), u56 (ref), paintFooter (copy)
        local v114, v115 = frameBox(Frame, "Footer", Color3_fromRGB_ret3, 0, 7, u58);
        v114.Position = UDim2.fromOffset(0, p112);
        v114.Size = UDim2.fromOffset(p113, u59.footH);
        local small = u59.small;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Motes";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = "";
        TextLabel.TextSize = small;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 8;
        TextLabel.Parent = v115;
        TextLabel.Size = UDim2.new(0.5, -2, 1, 0);
        local small2 = u59.small;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Points";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI;
        TextLabel2.Text = "";
        TextLabel2.TextSize = small2;
        TextLabel2.TextColor3 = Color3_fromRGB_ret2;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 8;
        TextLabel2.Parent = v115;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel2.Position = UDim2.new(0.5, 2, 0, 0);
        TextLabel2.Size = UDim2.new(0.5, -2, 1, 0);
        u55 = TextLabel;
        u56 = TextLabel2;
        paintFooter();
    end;

    local function shapeKey() -- Line: 380
        -- upvalues: u58 (ref), u50 (copy), u59 (copy), u45 (ref), u43 (ref)
        local v116 = {
            tostring(u58),
            tostring(u50.width),
            tostring(u59.face),
            (tostring(u45))
        };
        local v117 = u43;
        local v118;

        if v117 and typeof(v117.team) == "table" then
            v118 = v117.team;
        else
            v118 = nil;
        end;

        if v118 then
            for _, v in ipairs(v118) do
                local string_format = string.format;
                local v119 = tostring(v.petId);
                local v120 = tostring(v.alive);
                local v121 = tostring(v.owned);
                local v122 = tostring(v.level);
                local v123 = tostring(v.name);
                table.insert(v116, string_format("%s:%s:%s:%s:%s", v119, v120, v121, v122, v123));
            end;
        else
            table.insert(v116, "none");
        end;

        return table.concat(v116, "|");
    end;

    local function render(p124: boolean) -- Line: 394
        -- upvalues: u52 (ref), measure (copy), shapeKey (copy), u43 (ref), u57 (ref), Frame (copy), u54 (copy), petRow (copy), u59 (copy), messageRow (copy), footer (copy), paintFooter (copy), u39 (copy), u47 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), setBar (copy), PetBattleConfig (ref)
        if not u52 then
            return;
        end;

        measure();
        local v125 = shapeKey();
        local v126 = u43;
        local v127;

        if v126 and typeof(v126.team) == "table" then
            v127 = v126.team;
        else
            v127 = nil;
        end;

        if v125 == u57 then
            paintFooter();

            if not v127 then
                return;
            end;

            if not u39.Enabled then
                u47 = true;

                return;
            end;

            u47 = false;

            for i, v in ipairs(u54) do
                local v128 = v127[i];

                if v128 and v128.petId == v.petId then
                    local v129 = tonumber(v128.hp) or 0;
                    local math_clamp_ret = math.clamp(v129, 0, 1);

                    if v.hp then
                        local v130;

                        if math_clamp_ret < 0.3 then
                            v130 = Color3_fromRGB_ret7;
                        else
                            v130 = Color3_fromRGB_ret6;
                        end;

                        v.hp.BackgroundColor3 = v130;
                        setBar(v.hp, math_clamp_ret, p124);
                    end;

                    if v.pct then
                        v.pct.Text = string.format("%d%%", (math.floor(math_clamp_ret * 100 + 0.5)));
                    end;

                    local energy = v.energy;
                    local Pet = PetBattleConfig.GetPet(v128.petId);
                    local v131 = not (Pet and (Pet.maxEnergy and Pet.maxEnergy > 0)) and 100 or Pet.maxEnergy;
                    local v132 = tonumber(v128.energy) or v131 / 2;
                    setBar(energy, math.clamp(v132 / v131, 0, 1), p124);
                end;
            end;

            return;
        end;

        u57 = v125;

        for _, child in ipairs(Frame:GetChildren()) do
            child:Destroy();
        end;

        table.clear(u54);
        local Offset = Frame.Size.X.Offset;
        local v133 = 0;

        if v127 and #v127 > 0 then
            for i, v in ipairs(v127) do
                local v134 = petRow(i, v, v133, Offset);
                table.insert(u54, v134);
                v133 = v133 + (u59.rowH + u59.gap);
            end;
        else
            messageRow(v133, Offset);
            v133 = v133 + (u59.rowH + u59.gap);
        end;

        footer(v133, Offset);
    end;

    local function syncVisible() -- Line: 438
        -- upvalues: u49 (copy), u52 (ref), u39 (copy)
        local v135 = u52;

        if v135 then
            if u39:GetAttribute("StoreOpen") == true then
                v135 = false;
            else
                v135 = u39:GetAttribute("HudHidden") ~= true;
            end;
        end;

        u49.Visible = v135;
    end;

    local function slideIn() -- Line: 442
        -- upvalues: u51 (ref), u50 (copy), GuiService (ref), u49 (copy), TweenService (ref), TweenInfo_new_ret (ref)
        if u51 then
            u51:Cancel();
            u51 = nil;
        end;

        local UDim2_fromOffset_ret = UDim2.fromOffset(u50.x, u50.y);

        if GuiService.ReducedMotionEnabled then
            u49.Position = UDim2_fromOffset_ret;

            return;
        end;

        u49.Position = UDim2.fromOffset(-u50.width - 8, u50.y);
        local u136 = TweenService:Create(u49, TweenInfo_new_ret, {
            Position = UDim2_fromOffset_ret
        });
        u51 = u136;
        u136.Completed:Once(function() -- Line: 455
            -- upvalues: u51 (ref), u136 (copy)
            if u51 == u136 then
                u51 = nil;
            end;
        end);
        u136:Play();
    end;

    local function setShown(p137: boolean) -- Line: 461
        -- upvalues: u52 (ref), render (copy), u57 (ref), u49 (copy), u39 (copy), slideIn (copy), publish (copy)
        if p137 == u52 then
            if p137 then
                render(false);
            end;

            return;
        end;

        u52 = p137;
        u57 = "";
        local v138 = u52;

        if v138 then
            if u39:GetAttribute("StoreOpen") == true then
                v138 = false;
            else
                v138 = u39:GetAttribute("HudHidden") ~= true;
            end;
        end;

        u49.Visible = v138;

        if p137 then
            render(false);

            if u49.Visible and u39.Enabled then
                slideIn();
            end;
        end;

        publish();
    end;

    local u139, v140 = frameBox(u39, "RiftPetSheet", Color3_fromRGB_ret4, 0, 20, false);
    u139.Visible = false;
    u139.AnchorPoint = Vector2.new(0.5, 1);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Body";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 21;
    Frame2.Parent = v140;
    Frame2.Size = UDim2.fromScale(1, 1);
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 6);
    UIPadding.PaddingRight = UDim.new(0, 6);
    UIPadding.PaddingTop = UDim.new(0, 5);
    UIPadding.PaddingBottom = UDim.new(0, 5);
    UIPadding.Parent = Frame2;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 5);
    UIListLayout.Parent = Frame2;
    local u141 = nil;
    local u142 = nil;

    local function placeSheet() -- Line: 497
        -- upvalues: u142 (ref), u139 (copy), u39 (copy), UIListLayout (copy)
        local v143 = u142;

        if not (u139.Visible and v143) then
            return;
        end;

        local AbsolutePosition = u39.AbsolutePosition;
        local AbsoluteSize = u39.AbsoluteSize;
        local math_min_ret = math.min(300, AbsoluteSize.X - 24);
        local v144 = UIListLayout.AbsoluteContentSize.Y + 10 + 18;
        u139.Size = UDim2.fromOffset(math_min_ret, v144);
        local v145 = v143:FindFirstAncestor("ToolSelectMenu");
        local v146;

        if v145 and v145:IsA("GuiObject") then
            v146 = v145.AbsolutePosition.Y;
        else
            v146 = v143.AbsolutePosition.Y;
        end;

        local v147 = v146 - AbsolutePosition.Y;
        local v148 = v143.AbsolutePosition.X - AbsolutePosition.X + v143.AbsoluteSize.X / 2;
        local math_max_ret = math.max(math_min_ret / 2 + 8, AbsoluteSize.X - math_min_ret / 2 - 8);
        local math_clamp_ret = math.clamp(v148, math_min_ret / 2 + 8, math_max_ret);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret = math.round(math_clamp_ret);
        local math_max_ret2 = math.max(v144 + 4, v147 - 6);
        u139.Position = UDim2_fromOffset(math_round_ret, (math.round(math_max_ret2)));
    end;

    UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(placeSheet);

    local function line(p149: number, p150: number) -- Line: 514
        -- upvalues: Frame2 (copy)
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Line" .. p149;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 21;
        Frame3.Parent = Frame2;
        Frame3.LayoutOrder = p149;
        Frame3.Size = UDim2.new(1, 0, 0, p150);

        return Frame3;
    end;

    local function fillSheet() -- Line: 521
        -- upvalues: Frame2 (copy), u43 (ref), u141 (ref), PetBattleConfig (ref), u58 (ref), text (ref), Color3_new_ret (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), PetUiKit (ref), frameBox (ref), Color3_fromRGB_ret3 (ref), FONT_MEDIUM (ref), Color3_fromRGB_ret8 (ref), grouped (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret9 (ref)
        for _, child in ipairs(Frame2:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        local v151 = u43;
        local v152;

        if v151 and typeof(v151.team) == "table" then
            v152 = v151.team;
        else
            v152 = nil;
        end;

        local v153;

        if v152 and u141 then
            v153 = v152[u141];
        else
            v153 = nil;
        end;

        if not v153 then
            return;
        end;

        local Pet = PetBattleConfig.GetPet(v153.petId);
        local v154 = u58 and 12 or 13;
        local v155 = v153.owned == false;
        local v156 = not v155 and v153.alive == false;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Line" .. 1;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 21;
        Frame3.Parent = Frame2;
        Frame3.LayoutOrder = 1;
        Frame3.Size = UDim2.new(1, 0, 0, 22);
        text(Frame3, "Name", tostring(v153.name or (Pet and (Pet.name or "Pet") or "Pet")), u58 and 14 or 16, Color3_new_ret, 22).Size = UDim2.new(1, -56, 1, 0);
        local string_format_ret = string.format("Lv %d", tonumber(v153.level) or 1);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Level";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = string_format_ret;
        TextLabel.TextSize = v154;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 22;
        TextLabel.Parent = Frame3;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.AnchorPoint = Vector2.new(1, 0);
        TextLabel.Position = UDim2.fromScale(1, 0);
        TextLabel.Size = UDim2.new(0, 54, 1, 0);

        if Pet then
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "Line" .. 2;
            Frame4.BackgroundTransparency = 1;
            Frame4.BorderSizePixel = 0;
            Frame4.ZIndex = 21;
            Frame4.Parent = Frame2;
            Frame4.LayoutOrder = 2;
            Frame4.Size = UDim2.new(1, 0, 0, 18);

            for i, v in ipairs({ Pet.element, Pet.role }) do
                local v157 = (i - 1) * 110;
                local v158 = PetUiKit.PetIcon(Frame4, v, 16);

                if v158 then
                    v158.ZIndex = 22;
                    v158.Position = UDim2.fromOffset(v157, 1);
                end;

                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Kind";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_SEMI;
                TextLabel2.Text = v;
                TextLabel2.TextSize = v154 - 1;
                TextLabel2.TextColor3 = Color3_fromRGB_ret;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.ZIndex = 22;
                TextLabel2.Parent = Frame4;
                TextLabel2.Position = UDim2.fromOffset(v157 + (v158 and 20 or 0), 0);
                TextLabel2.Size = UDim2.fromOffset(86, 18);
            end;
        end;

        local v159 = tonumber(v153.hp) or 0;
        local math_clamp_ret = math.clamp(v159, 0, 1);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Line" .. 3;
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 21;
        Frame4.Parent = Frame2;
        Frame4.LayoutOrder = 3;
        Frame4.Size = UDim2.new(1, 0, 0, 30);
        local v160, v161 = frameBox(Frame4, "Well", Color3_fromRGB_ret3, 0, 21, true);
        v160.Size = UDim2.fromScale(1, 1);

        if v155 then
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "State";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = "Traded away: it sits out the rest of this run.";
            TextLabel2.TextSize = v154 - 1;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 22;
            TextLabel2.Parent = v161;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        elseif v156 then
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "State";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = "Knocked out. The Rest room revives it.";
            TextLabel2.TextSize = v154 - 1;
            TextLabel2.TextColor3 = Color3_fromRGB_ret8;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 22;
            TextLabel2.Parent = v161;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        else
            local v162 = tonumber(v153.maxHp);
            local v163;

            if v162 then
                v163 = string.format("%s / %s HP", grouped((math.round(math_clamp_ret * v162))), grouped(v162));
            else
                v163 = string.format("%d%% HP", (math.floor(math_clamp_ret * 100 + 0.5)));
            end;

            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Hp";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.ZIndex = 22;
            Frame5.Parent = v161;
            Frame5.BackgroundTransparency = 0;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret10;
            Frame5.AnchorPoint = Vector2.new(0, 0.5);
            Frame5.Position = UDim2.new(0, 0, 0.5, 0);
            Frame5.Size = UDim2.new(0.45, 0, 0, 8);
            local v164;

            if math_clamp_ret < 0.3 then
                v164 = Color3_fromRGB_ret7;
            else
                v164 = Color3_fromRGB_ret6;
            end;

            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Fill";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.ZIndex = 23;
            Frame6.Parent = Frame5;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = v164;
            Frame6.Size = UDim2.new(math_clamp_ret, 0, 1, 0);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Hp";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = v163;
            TextLabel2.TextSize = v154 - 1;
            TextLabel2.TextColor3 = Color3_new_ret;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 22;
            TextLabel2.Parent = v161;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel2.Position = UDim2.fromScale(0.47, 0);
            TextLabel2.Size = UDim2.fromScale(0.53, 1);
        end;

        if not (v155 or v156) then
            local Pet2 = PetBattleConfig.GetPet(v153.petId);
            local v165 = not (Pet2 and (Pet2.maxEnergy and Pet2.maxEnergy > 0)) and 100 or Pet2.maxEnergy;
            local v166 = tonumber(v153.energy);
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Line" .. 4;
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.ZIndex = 21;
            Frame5.Parent = Frame2;
            Frame5.LayoutOrder = 4;
            Frame5.Size = UDim2.new(1, 0, 0, 18);
            local v167 = v166 == nil and "Energy: half full when the next fight starts." or (v165 <= v166 and "Ultimate ready." or string.format("Energy %d / %d", math.floor(v166), v165));
            local v168;

            if v166 and v165 <= v166 then
                v168 = Color3_fromRGB_ret2;
            else
                v168 = Color3_fromRGB_ret9;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Energy";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = v167;
            TextLabel2.TextSize = v154 - 1;
            TextLabel2.TextColor3 = v168;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 22;
            TextLabel2.Parent = Frame5;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        end;

        if v153.atk then
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Line" .. 5;
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.ZIndex = 21;
            Frame5.Parent = Frame2;
            Frame5.LayoutOrder = 5;
            Frame5.Size = UDim2.new(1, 0, 0, 18);
            local string_format_ret2 = string.format("ATK %s    DEF %s    SPD %s", grouped(tonumber(v153.atk) or 0), grouped(tonumber(v153.def) or 0), grouped(tonumber(v153.spd) or 0));
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Stats";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = string_format_ret2;
            TextLabel2.TextSize = v154;
            TextLabel2.TextColor3 = Color3_new_ret;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 22;
            TextLabel2.Parent = Frame5;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        end;

        if Pet then
            local v169 = typeof(v153.traces) ~= "table" and {} or v153.traces;

            for i, v in ipairs({
                { "Basic", Pet.basic.name, v169.basic },
                { "Skill", Pet.skill.name, v169.skill },
                { "Ultimate", Pet.ultimate.name, v169.ultimate },
                { "Talent", Pet.talentName, v169.passive }
            }) do
                local v170 = 5 + i;
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "Line" .. v170;
                Frame5.BackgroundTransparency = 1;
                Frame5.BorderSizePixel = 0;
                Frame5.ZIndex = 21;
                Frame5.Parent = Frame2;
                Frame5.LayoutOrder = v170;
                Frame5.Size = UDim2.new(1, 0, 0, 17);
                local v171 = v[1];
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Kind";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_MEDIUM;
                TextLabel2.Text = v171;
                TextLabel2.TextSize = v154 - 1;
                TextLabel2.TextColor3 = Color3_fromRGB_ret;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.ZIndex = 22;
                TextLabel2.Parent = Frame5;
                TextLabel2.Size = UDim2.new(0, 64, 1, 0);
                local v172;

                if v[3] then
                    v172 = string.format("%s · Lv %d", v[2], v[3]);
                else
                    v172 = v[2];
                end;

                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Name";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_SEMI;
                TextLabel3.Text = v172;
                TextLabel3.TextSize = v154 - 1;
                TextLabel3.TextColor3 = Color3_new_ret;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel3.ZIndex = 22;
                TextLabel3.Parent = Frame5;
                TextLabel3.Position = UDim2.fromOffset(66, 0);
                TextLabel3.Size = UDim2.new(1, -66, 1, 0);
            end;
        end;
    end;

    local function closeSheet() -- Line: 628
        -- upvalues: u141 (ref), u142 (ref), u139 (copy)
        u141 = nil;
        u142 = nil;
        u139.Visible = false;
    end;

    local function pick(p173: number?, p174: userdata?) -- Line: 634
        -- upvalues: u141 (ref), u42 (ref), u142 (ref), u139 (copy), u43 (ref), fillSheet (copy), placeSheet (copy), GameConsole (ref)
        if p173 == nil or (p173 == u141 or not u42) then
            u141 = nil;
            u142 = nil;
            u139.Visible = false;

            return;
        end;

        local v175 = u43;
        local v176;

        if v175 and typeof(v175.team) == "table" then
            v176 = v175.team;
        else
            v176 = nil;
        end;

        if not (v176 and v176[p173]) then
            u141 = nil;
            u142 = nil;
            u139.Visible = false;

            return;
        end;

        u141 = p173;
        u142 = p174;
        fillSheet();
        u139.Visible = true;
        placeSheet();
        GameConsole.Pop(u139, 1.06);
    end;

    local function ask() -- Line: 655
        -- upvalues: u46 (ref)
        local v177 = u46;

        if v177 then
            v177:FireServer("Get");
        end;
    end;

    local function watchLoading() -- Line: 660
        -- upvalues: u44 (ref), u42 (ref), u43 (ref), u46 (ref), u45 (ref), render (copy)
        local u178 = u44;
        task.delay(1.5, function() -- Line: 662
            -- upvalues: u42 (ref), u44 (ref), u178 (copy), u43 (ref), u46 (ref)
            local v179 = u42 and (u44 == u178 and (u43 == nil and u46));

            if v179 then
                v179:FireServer("Get");
            end;
        end);
        task.delay(6, function() -- Line: 665
            -- upvalues: u42 (ref), u44 (ref), u178 (copy), u43 (ref), u45 (ref), render (ref)
            if u42 and (u44 == u178 and u43 == nil) then
                u45 = true;
                render(false);
            end;
        end);
    end;

    u101 = function() -- Line: 673
        -- upvalues: u45 (ref), u44 (ref), u57 (ref), render (copy), u46 (ref), watchLoading (copy)
        u45 = false;
        u44 = os.clock();
        u57 = "";
        render(false);
        local v180 = u46;

        if v180 then
            v180:FireServer("Get");
        end;

        watchLoading();
    end;

    local function teamSignature() -- Line: 682
        -- upvalues: u43 (ref)
        local v181 = u43;
        local v182;

        if v181 and typeof(v181.team) == "table" then
            v182 = v181.team;
        else
            v182 = nil;
        end;

        if not v182 then
            return "";
        end;

        local v183 = {};

        for _, v in ipairs(v182) do
            local string_format = string.format;
            local v184 = tostring(v.petId);
            local v185 = tostring(v.level);
            local v186 = tostring(v.alive);
            local v187 = tostring(v.owned);
            table.insert(v183, string_format("%s:%s:%s:%s", v184, v185, v186, v187));
        end;

        return table.concat(v183, "|");
    end;

    local function setActive(p188: boolean) -- Line: 693
        -- upvalues: u42 (ref), u39 (copy), u45 (ref), u44 (ref), u43 (ref), watchLoading (copy), u141 (ref), u142 (ref), u139 (copy), BindableEvent (copy)
        if p188 == u42 then
            return;
        end;

        u42 = p188;
        u39:SetAttribute("RiftMode", p188 and true or nil);

        if p188 then
            u45 = false;
            u44 = os.clock();

            if u43 == nil then
                watchLoading();
            end;
        else
            u141 = nil;
            u142 = nil;
            u139.Visible = false;
        end;

        BindableEvent:Fire();
    end;

    local function inRoom() -- Line: 707
        -- upvalues: u40 (copy), WorldNames (ref)
        local Character = u40.Character;

        if Character then
            Character = Character:GetAttribute("WorldName");
        end;

        local IsRiftRoom = WorldNames.IsRiftRoom;

        if typeof(Character) ~= "string" then
            Character = nil;
        end;

        return IsRiftRoom(Character);
    end;

    local u189 = 0;

    local function watchWorld() -- Line: 714
        -- upvalues: u189 (ref), u40 (copy), WorldNames (ref), u42 (ref), u39 (copy), u45 (ref), u44 (ref), u43 (ref), watchLoading (copy), BindableEvent (copy), u141 (ref), u142 (ref), u139 (copy)
        u189 = u189 + 1;
        local Character = u40.Character;

        if Character then
            Character = Character:GetAttribute("WorldName");
        end;

        local IsRiftRoom = WorldNames.IsRiftRoom;

        if typeof(Character) ~= "string" then
            Character = nil;
        end;

        if not IsRiftRoom(Character) then
            if u42 then
                local u190 = u189;
                task.delay(2.5, function() -- Line: 720
                    -- upvalues: u190 (copy), u189 (ref), u40 (ref), WorldNames (ref), u42 (ref), u39 (ref), u141 (ref), u142 (ref), u139 (ref), BindableEvent (ref)
                    if u190 == u189 then
                        local Character2 = u40.Character;

                        if Character2 then
                            Character2 = Character2:GetAttribute("WorldName");
                        end;

                        local IsRiftRoom2 = WorldNames.IsRiftRoom;

                        if typeof(Character2) ~= "string" then
                            Character2 = nil;
                        end;

                        if not IsRiftRoom2(Character2) then
                            if u42 == false then
                                return;
                            end;

                            u42 = false;
                            u39:SetAttribute("RiftMode", nil);
                            u141 = nil;
                            u142 = nil;
                            u139.Visible = false;
                            BindableEvent:Fire();
                        end;
                    end;
                end);
            end;

            return;
        end;

        if u42 == true then
            return;
        end;

        u42 = true;
        u39:SetAttribute("RiftMode", true);
        u45 = false;
        u44 = os.clock();

        if u43 == nil then
            watchLoading();
        end;

        BindableEvent:Fire();
    end;

    local u191 = nil;

    local function hook(p192: userdata) -- Line: 726
        -- upvalues: u191 (ref), watchWorld (copy), u189 (ref), u40 (copy), WorldNames (ref), u42 (ref), u39 (copy), u45 (ref), u44 (ref), u43 (ref), watchLoading (copy), BindableEvent (copy), u141 (ref), u142 (ref), u139 (copy)
        if u191 then
            u191:Disconnect();
        end;

        u191 = p192:GetAttributeChangedSignal("WorldName"):Connect(watchWorld);
        u189 = u189 + 1;
        local Character = u40.Character;

        if Character then
            Character = Character:GetAttribute("WorldName");
        end;

        local IsRiftRoom = WorldNames.IsRiftRoom;

        if typeof(Character) ~= "string" then
            Character = nil;
        end;

        if not IsRiftRoom(Character) then
            if u42 then
                local u193 = u189;
                task.delay(2.5, function() -- Line: 720
                    -- upvalues: u193 (copy), u189 (ref), u40 (ref), WorldNames (ref), u42 (ref), u39 (ref), u141 (ref), u142 (ref), u139 (ref), BindableEvent (ref)
                    if u193 == u189 then
                        local Character2 = u40.Character;

                        if Character2 then
                            Character2 = Character2:GetAttribute("WorldName");
                        end;

                        local IsRiftRoom2 = WorldNames.IsRiftRoom;

                        if typeof(Character2) ~= "string" then
                            Character2 = nil;
                        end;

                        if not IsRiftRoom2(Character2) then
                            if u42 == false then
                                return;
                            end;

                            u42 = false;
                            u39:SetAttribute("RiftMode", nil);
                            u141 = nil;
                            u142 = nil;
                            u139.Visible = false;
                            BindableEvent:Fire();
                        end;
                    end;
                end);
            end;

            return;
        end;

        if u42 == true then
            return;
        end;

        u42 = true;
        u39:SetAttribute("RiftMode", true);
        u45 = false;
        u44 = os.clock();

        if u43 == nil then
            watchLoading();
        end;

        BindableEvent:Fire();
    end;

    task.spawn(function() -- Line: 732
        -- upvalues: ReplicatedStorage (ref), u46 (ref), u43 (ref), u45 (ref), render (copy), u139 (copy), u141 (ref), fillSheet (copy), u142 (ref), teamSignature (copy), u48 (ref), u42 (ref), BindableEvent (copy)
        local Rift = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Rift", 120);

        if not (Rift and Rift:IsA("RemoteEvent")) then
            return;
        end;

        u46 = Rift;
        Rift.OnClientEvent:Connect(function(p194, p195) -- Line: 737
            -- upvalues: u43 (ref), u45 (ref), render (ref), u139 (ref), u141 (ref), fillSheet (ref), u142 (ref), teamSignature (ref), u48 (ref), u42 (ref), BindableEvent (ref)
            if p194 ~= "State" or typeof(p195) ~= "table" then
                return;
            end;

            local v196;

            if typeof(p195.run) == "table" then
                v196 = p195.run;
            else
                v196 = nil;
            end;

            u43 = v196;

            if u43 then
                u45 = false;
            end;

            render(true);

            if u139.Visible then
                local v197 = u43;
                local v198;

                if v197 and typeof(v197.team) == "table" then
                    v198 = v197.team;
                else
                    v198 = nil;
                end;

                if v198 and u141 then
                    local v199 = u43;
                    local v200;

                    if v199 and typeof(v199.team) == "table" then
                        v200 = v199.team;
                    else
                        v200 = nil;
                    end;

                    if v200[u141] then
                        fillSheet();
                    else
                        u141 = nil;
                        u142 = nil;
                        u139.Visible = false;
                    end;
                else
                    u141 = nil;
                    u142 = nil;
                    u139.Visible = false;
                end;
            end;

            local v201 = teamSignature();

            if v201 ~= u48 then
                u48 = v201;

                if u42 then
                    BindableEvent:Fire();
                end;
            end;
        end);
        local v202 = u42 and (u43 == nil and u46);

        if v202 then
            v202:FireServer("Get");
        end;
    end);
    local u205 = {
        u39:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 755
            -- upvalues: render (copy), placeSheet (copy)
            render(false);
            placeSheet();
        end),
        GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function() -- Line: 759
            -- upvalues: render (copy)
            render(false);
        end),
        u39:GetAttributeChangedSignal("StoreOpen"):Connect(syncVisible),
        u39:GetAttributeChangedSignal("HudHidden"):Connect(syncVisible),
        u39:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 762
            -- upvalues: u39 (copy), u47 (ref), render (copy), u141 (ref), u142 (ref), u139 (copy)
            if u39.Enabled and u47 then
                render(true);
            end;

            if not u39.Enabled then
                u141 = nil;
                u142 = nil;
                u139.Visible = false;
            end;
        end),
        u49.Activated:Connect(function() -- Line: 766
            -- upvalues: u141 (ref), u142 (ref), u139 (copy), u41 (copy)
            u141 = nil;
            u142 = nil;
            u139.Visible = false;
            u41();
        end),
        UserInputService.InputBegan:Connect(function(p203, p204) -- Line: 771
            -- upvalues: u139 (copy), u141 (ref), u142 (ref)
            if not u139.Visible then
                return;
            end;

            local UserInputType = p203.UserInputType;

            if p204 or UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
                if p203.KeyCode == Enum.KeyCode.Escape or p203.KeyCode == Enum.KeyCode.ButtonB then
                    u141 = nil;
                    u142 = nil;
                    u139.Visible = false;
                end;

                return;
            end;

            u141 = nil;
            u142 = nil;
            u139.Visible = false;
        end),
        u40.CharacterAdded:Connect(hook)
    };
    u49.Destroying:Once(function() -- Line: 782
        -- upvalues: u205 (copy), u191 (ref), u39 (copy)
        for _, v in ipairs(u205) do
            v:Disconnect();
        end;

        if u191 then
            u191:Disconnect();
        end;

        u39:SetAttribute("RiftMode", nil);

        if u39:GetAttribute("HudProfileOwner") == "rift" then
            u39:SetAttribute("HudProfileOwner", nil);
            u39:SetAttribute("HudProfileLeft", nil);
            u39:SetAttribute("HudProfileRight", nil);
            u39:SetAttribute("HudProfileBottom", nil);
        end;
    end);

    if u40.Character then
        local Character = u40.Character;

        if u191 then
            u191:Disconnect();
        end;

        u191 = Character:GetAttributeChangedSignal("WorldName"):Connect(watchWorld);
        u189 = u189 + 1;
        local Character2 = u40.Character;

        if Character2 then
            Character2 = Character2:GetAttribute("WorldName");
        end;

        local IsRiftRoom = WorldNames.IsRiftRoom;

        if typeof(Character2) ~= "string" then
            Character2 = nil;
        end;

        if IsRiftRoom(Character2) then
            if u42 ~= true then
                u42 = true;
                u39:SetAttribute("RiftMode", true);
                u45 = false;
                u44 = os.clock();

                if u43 == nil then
                    watchLoading();
                end;

                BindableEvent:Fire();
            end;
        elseif u42 then
            local u206 = u189;
            task.delay(2.5, function() -- Line: 720
                -- upvalues: u206 (copy), u189 (ref), u40 (copy), WorldNames (ref), u42 (ref), u39 (copy), u141 (ref), u142 (ref), u139 (copy), BindableEvent (copy)
                if u206 == u189 then
                    local Character3 = u40.Character;

                    if Character3 then
                        Character3 = Character3:GetAttribute("WorldName");
                    end;

                    local IsRiftRoom2 = WorldNames.IsRiftRoom;

                    if typeof(Character3) ~= "string" then
                        Character3 = nil;
                    end;

                    if not IsRiftRoom2(Character3) then
                        if u42 == false then
                            return;
                        end;

                        u42 = false;
                        u39:SetAttribute("RiftMode", nil);
                        u141 = nil;
                        u142 = nil;
                        u139.Visible = false;
                        BindableEvent:Fire();
                    end;
                end;
            end);
        end;
    end;

    return {
        Active = function() -- Line: 796, Name: Active
            -- upvalues: u42 (ref)
            return u42;
        end,

        Team = team,
        Changed = BindableEvent.Event,
        Pick = pick,

        Apply = function() -- Line: 800, Name: Apply
            -- upvalues: u42 (ref), u52 (ref), render (copy), u57 (ref), u49 (copy), u39 (copy), slideIn (copy), publish (copy)
            local v207 = u42;

            if v207 == u52 then
                if v207 then
                    render(false);
                end;
            else
                u52 = v207;
                u57 = "";
                local v208 = u52;

                if v208 then
                    if u39:GetAttribute("StoreOpen") == true then
                        v208 = false;
                    else
                        v208 = u39:GetAttribute("HudHidden") ~= true;
                    end;
                end;

                u49.Visible = v208;

                if v207 then
                    render(false);

                    if u49.Visible and u39.Enabled then
                        slideIn();
                    end;
                end;

                publish();
            end;

            if u52 then
                render(false);
            end;

            publish();
        end
    };
end;

return v1;