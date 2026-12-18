-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local AssetImages = require(script_Parent.AssetImages);
local SurgeonLevels = require(script_Parent.SurgeonLevels);
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(176, 210, 224);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 236, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret5 = Color3.fromRGB(32, 84, 106);
local Color3_fromRGB_ret6 = Color3.fromRGB(50, 138, 170);
local Color3_fromRGB_ret7 = Color3.fromRGB(20, 52, 68);
local Color3_fromRGB_ret8 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret9 = Color3.fromRGB(168, 64, 60);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 104, 92);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret12 = Color3.fromRGB(96, 30, 28);
local Color3_fromRGB_ret13 = Color3.fromRGB(10, 44, 60);
local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local u1 = {
    {
        id = 4312,
        name = "Defib",
        help = "Defibrillator: restarts a stopped heart. Works even when you can\'t see."
    },
    {
        id = 1258,
        name = "Sponge",
        help = "Mops up the blood so you can see. Works even when nothing else does."
    },
    {
        id = 1262,
        name = "Anesthetic",
        help = "Puts the patient to sleep for about 10 turns. Too much at once is an overdose."
    },
    {
        id = 1270,
        name = "Stitches",
        help = "Closes an incision, or bandages bleeding."
    },
    {
        id = 1260,
        name = "Scalpel",
        help = "Makes an incision. Only cut a sleeping patient, and no more than the scan says."
    },
    {
        id = 4316,
        name = "Ultrasound",
        help = "Scans the patient: shows what\'s wrong, how many incisions and the bones."
    },
    {
        id = 1264,
        name = "Antiseptic",
        help = "Cleans the operation site, so fever stays away."
    },
    {
        id = 1296,
        name = "Fix It!",
        help = "The repair itself (free). Scan first, then make the incisions the scan asks for."
    },
    {
        id = 4318,
        name = "Lab Kit",
        help = "Lab work. Finds a flu, and readies Antibiotics."
    },
    {
        id = 1266,
        name = "Antibiotics",
        help = "Brings the fever down. Needs lab work first."
    },
    {
        id = 4310,
        name = "Transfusion",
        help = "Brings a weak pulse back up."
    },
    {
        id = 1268,
        name = "Splint",
        help = "Sets a broken bone."
    },
    {
        id = 4308,
        name = "Pins",
        help = "Pins a shattered bone into a broken one. Needs an incision; splint it after."
    },
    {
        id = 4314,
        name = "Clamp",
        help = "Slows the bleeding. Needs an open incision."
    }
};
local u2 = {};
local v3 = {};

for _, v in u1 do
    u2[v.id] = v;
end;

local u4 = {
    [4316] = "Beep",
    [4318] = "Squirt",
    [1262] = "Blorb",
    [1264] = "Squirt",
    [1260] = "Slash",
    [1270] = "Equip",
    [4314] = "MetalHit",
    [4308] = "MetalHit",
    [1268] = "TileHit",
    [1258] = "Squirt",
    [4310] = "Blorb",
    [1266] = "Eat",
    [4312] = "Laser",
    [1296] = "Repair"
};

local function moving() -- Line: 106
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function clock(p5: number) -- Line: 110
    local math_floor_ret = math.floor(p5);
    local math_max_ret = math.max(0, math_floor_ret);

    return string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
end;

local function grouped(p6: number) -- Line: 115
    return string.format("%d", (math.floor(p6))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function plural(p7: number, p8: string, p9: string) -- Line: 120
    if p7 ~= 1 then
        p8 = p9;
    end;

    return string.format("%d %s", p7, p8);
end;

local function blank(p10: userdata, p11: string, p12: number?, p13: number?, p14: number?, p15: number?) -- Line: 124
    local Frame = Instance.new("Frame");
    Frame.Name = p11;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;

    if p12 then
        Frame.Position = UDim2.fromOffset(p12, p13 or 0);
    end;

    if p14 then
        Frame.Size = UDim2.fromOffset(p14, p15 or 0);
    end;

    Frame.Parent = p10;

    return Frame;
end;

local function solid(p16: userdata, p17: string, p18, p19: number) -- Line: 135
    local Frame = Instance.new("Frame");
    Frame.Name = p17;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p16;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p18;
    Frame.ZIndex = p19;

    return Frame;
end;

local function text(p20: userdata, p21: string, p22: string, p23: number, p24, p25: number, p26: boolean?) -- Line: 143
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p21;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p22;
    TextLabel.TextSize = p23;
    TextLabel.TextColor3 = p24;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = p25;
    TextLabel.Parent = p20;

    if p26 ~= false then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function place(p27: userdata, p28: number, p29: number, p30: number, p31: number) -- Line: 161
    p27.Position = UDim2.fromOffset(p28, p29);
    p27.Size = UDim2.fromOffset(p30, p31);
end;

local function itemIcon(p32: userdata, p33: number, p34: number) -- Line: 166
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p32;
    Frame.ZIndex = p34;
    local v35 = ItemAtlas[p33];

    if v35 then
        ItemIcon.Draw(Frame, v35, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = p34;
        end;
    end;

    return Frame;
end;

local function setIcon(p36: userdata, p37: number) -- Line: 177
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    for _, child in ipairs(p36:GetChildren()) do
        child:Destroy();
    end;

    local v38 = ItemAtlas[p37];

    if v38 then
        ItemIcon.Draw(p36, v38, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(p36:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = p36.ZIndex;
        end;
    end;
end;

local function setIconFade(p39: userdata, p40: number) -- Line: 186
    for _, descendant in ipairs(p39:GetDescendants()) do
        if descendant:IsA("ImageLabel") then
            descendant.ImageTransparency = p40;
        end;
    end;
end;

local function gemIcon(p41: userdata, p42: number) -- Line: 192
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Gem";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("cash_icon_overlay.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.ZIndex = p42;
    ImageLabel.Parent = p41;

    return ImageLabel;
end;

local function cross(p43: userdata) -- Line: 204
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p43;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.ZIndex = 4;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.44, 0, 0, 4);
        Frame.Rotation = v;
    end;
end;

local function boxFill(p44: userdata) -- Line: 214
    return p44:FindFirstChild("ChatFill");
end;

local function setZ(p45: userdata, p46: number) -- Line: 218
    if p45:IsA("GuiObject") then
        p45.ZIndex = p46;
    end;

    for _, descendant in ipairs(p45:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = p46;
        end;
    end;
end;

local function pulseWord(p47: number) -- Line: 229
    -- upvalues: Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), Color3_new_ret (copy), ACCENT (copy)
    if p47 < 11 then
        return "Extremely Weak", Color3_fromRGB_ret10;
    end;

    if p47 < 21 then
        return "Weak", Color3_fromRGB_ret11;
    end;

    if p47 < 31 then
        return "Strong", Color3_new_ret;
    end;

    return "Steady", ACCENT;
end;

local function statusWord(p48) -- Line: 236
    -- upvalues: Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret11 (copy), ACCENT (copy)
    if p48.heart > 0 then
        return "Heart Stopped!", Color3_fromRGB_ret10;
    end;

    if p48.sleep ~= 0 then
        if p48.sleep < 3 then
            return "Coming To", Color3_fromRGB_ret11;
        end;

        return "Unconscious", ACCENT;
    end;

    local v49 = "Awake";

    if p48.incisions > 0 then
        return v49, Color3_fromRGB_ret10;
    end;

    return v49, Color3_fromRGB_ret2;
end;

local function tempColor(p50: number) -- Line: 243
    -- upvalues: ACCENT (copy), Color3_new_ret (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret10 (copy)
    if p50 < 100 then
        return ACCENT;
    end;

    if p50 < 104 then
        return Color3_new_ret;
    end;

    if p50 < 107.7 then
        return Color3_fromRGB_ret11;
    end;

    return Color3_fromRGB_ret10;
end;

local function siteWord(p51: number) -- Line: 250
    -- upvalues: Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret2 (copy), ACCENT (copy)
    if p51 < -3 then
        return "Unsanitary", Color3_fromRGB_ret10;
    end;

    if p51 < -1 then
        return "Unclean", Color3_fromRGB_ret11;
    end;

    if p51 < 1 then
        return "Not Sanitized", Color3_fromRGB_ret2;
    end;

    return "Clean", ACCENT;
end;

local function incisionWord(p52) -- Line: 257
    -- upvalues: ACCENT (copy), Color3_new_ret (copy)
    if not p52.needed then
        return tostring(p52.incisions), Color3_new_ret;
    end;

    local string_format_ret = string.format("%d of %d", p52.incisions, p52.needed);

    if p52.incisions == p52.needed then
        return string_format_ret, ACCENT;
    end;

    return string_format_ret, Color3_new_ret;
end;

local function bonesWord(p53) -- Line: 264
    -- upvalues: Color3_fromRGB_ret (copy), ACCENT (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy)
    if not p53.scanned then
        return "?", Color3_fromRGB_ret;
    end;

    local v54 = p53.broken or 0;
    local v55 = p53.shattered or 0;

    if v54 + v55 == 0 then
        return "None", ACCENT;
    end;

    local v56 = {};

    if v54 > 0 then
        table.insert(v56, v54 .. " broken");
    end;

    if v55 > 0 then
        table.insert(v56, v55 .. " shattered");
    end;

    local table_concat_ret = table.concat(v56, ", ");

    if v54 > 2 or v55 > 2 then
        return table_concat_ret, Color3_fromRGB_ret10;
    end;

    return table_concat_ret, Color3_fromRGB_ret11;
end;

local function notes(p57) -- Line: 275
    -- upvalues: Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret2 (copy)
    local v58 = {};

    if p57.mess >= 10 then
        table.insert(v58, {
            text = "You can\'t see what you are doing!",
            rank = 3,
            color = Color3_fromRGB_ret10
        });
    elseif p57.mess > 4 then
        table.insert(v58, {
            text = "It is becoming hard to see your work.",
            rank = 2,
            color = Color3_fromRGB_ret11
        });
    end;

    if p57.bleed > 0 then
        if p57.bleed == 1 then
            table.insert(v58, {
                text = "Patient is losing blood slowly.",
                rank = 1,
                color = Color3_fromRGB_ret2
            });
        elseif p57.bleed >= 4 then
            table.insert(v58, {
                text = "Patient is losing blood fast!",
                rank = 3,
                color = Color3_fromRGB_ret10
            });
        else
            table.insert(v58, {
                text = "Patient is losing blood.",
                rank = 2,
                color = Color3_fromRGB_ret11
            });
        end;
    end;

    if p57.fever > 0 and p57.temp > 100 then
        if p57.fever < 0.6 then
            table.insert(v58, {
                text = "Patient\'s fever is slowly rising.",
                rank = 1,
                color = Color3_fromRGB_ret2
            });
        elseif p57.fever > 1 then
            table.insert(v58, {
                text = "Patient\'s fever is climbing rapidly!",
                rank = 3,
                color = Color3_fromRGB_ret10
            });
        else
            table.insert(v58, {
                text = "Patient\'s fever is climbing!",
                rank = 2,
                color = Color3_fromRGB_ret11
            });
        end;
    end;

    table.sort(v58, function(p59, p60) -- Line: 300
        return p59.rank > p60.rank;
    end);

    return v58;
end;

local function advice(p61) -- Line: 306
    local vitals = p61.vitals;

    if vitals.heart > 0 then
        return "The heart has stopped! Use the Defibrillator now.", 4312, "bad";
    end;

    if vitals.mess >= 10 then
        return "You can\'t see a thing! Mop up with the Sponge.", 1258, "bad";
    end;

    if vitals.incisions > 0 and vitals.sleep == 0 then
        return "The patient woke up mid-surgery! Anesthetic, quick!", 1262, "bad";
    end;

    if vitals.pulse < 11 then
        return "The pulse is extremely weak. Give a Transfusion.", 4310, "bad";
    end;

    if vitals.temp >= 107 then
        if vitals.labbed then
            return "The fever is critical! Give Antibiotics.", 1266, "bad";
        end;

        return "The fever is critical! Lab Kit first, then Antibiotics.", 4318, "bad";
    end;

    local v62 = vitals.scanned and not vitals.fixed;

    if v62 then
        if vitals.needed == nil then
            v62 = false;
        else
            v62 = vitals.incisions < vitals.needed;
        end;
    end;

    local scanned = vitals.scanned;

    if scanned then
        if (vitals.shattered or 0) > 0 then
            scanned = vitals.incisions == 0;
        else
            scanned = false;
        end;
    end;

    local v63 = v62 or scanned;
    local v64 = vitals.sleep + 10 <= (tonumber(p61.overdose) or 15);

    if (v63 or vitals.incisions > 0) and (vitals.sleep < 3 and v64) then
        if vitals.sleep == 0 then
            return "Put the patient to sleep with Anesthetic before you cut.", 1262, "tip";
        end;

        return "The patient is waking up. Top up the Anesthetic.", 1262, "warn";
    end;

    if vitals.pulse < 20 then
        return "The pulse is weak. A Transfusion would help.", 4310, "warn";
    end;

    if not vitals.scanned then
        return "Scan the patient with the Ultrasound to see what\'s wrong.", 4316, "tip";
    end;

    if vitals.mess > 4 then
        return "It\'s getting messy. Use the Sponge.", 1258, "warn";
    end;

    if v63 and vitals.site < 1 then
        return "Clean the operation site with Antiseptic before you cut.", 1264, "tip";
    end;

    if vitals.bleed >= 3 and vitals.incisions > 0 then
        return "Heavy bleeding. Clamp it.", 4314, "warn";
    end;

    if (vitals.shattered or 0) > 0 and vitals.incisions > 0 then
        return "Pin the shattered bone together with Pins.", 4308, "tip";
    end;

    if v62 then
        return string.format("Make an incision with the Scalpel (%d of %d).", vitals.incisions + 1, vitals.needed), 1260, "tip";
    end;

    if scanned then
        return "Make an incision with the Scalpel to reach the shattered bone.", 1260, "tip";
    end;

    for _, v in ipairs(p61.tools or {}) do
        if v.id == 1296 and v.usable then
            return "You\'re in! Now press Fix It!", 1296, "tip";
        end;
    end;

    if (vitals.broken or 0) > 0 then
        return "Set the broken bone with a Splint.", 1268, "tip";
    end;

    if vitals.incisions > 0 then
        if vitals.bleed > 0 then
            return "Clamp the bleeding, then close up with Stitches.", 4314, "tip";
        end;

        return "Close the incisions with Stitches.", 1270, "tip";
    end;

    if vitals.bleed > 0 then
        return "Bandage the bleeding with Stitches.", 1270, "tip";
    end;

    if vitals.temp < 101 then
        return "Almost done. Keep the patient stable.", nil, "tip";
    end;

    if vitals.labbed then
        return "Bring the fever under 101 with Antibiotics.", 1266, "tip";
    end;

    return "Bring the fever under 101: Lab Kit, then Antibiotics.", 4318, "tip";
end;

function v3.mount(u65: userdata, p66: userdata, u67: function, u68: function?) -- Line: 356
    -- upvalues: Color3_fromRGB_ret13 (copy), GameConsole (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), setZ (copy), text (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret8 (copy), cross (copy), u1 (copy), Color3_fromRGB_ret6 (copy), itemIcon (copy), FONT (copy), InventoryChrome (copy), ACCENT (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret11 (copy), DialogMotion (copy), advice (copy), u2 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret7 (copy), setIconFade (copy), grouped (copy), bonesWord (copy), notes (copy), setIcon (copy), clock (copy), GameAudio (copy), GuiService (copy), AssetImages (copy), TweenService (copy), TweenInfo_new_ret (copy), SurgeonLevels (copy), u4 (copy), UserInputService (copy), RunService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "Surgery";
    ScreenGui.DisplayOrder = 19;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = u65;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.BackgroundTransparency = 0.5;
    Frame.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.Visible = false;
    local u69 = GameConsole.Box("ImageLabel", Frame, "Panel", Color3_fromRGB_ret3, 0.02);
    u69.AnchorPoint = Vector2.new(0.5, 0.5);
    u69.Position = UDim2.fromScale(0.5, 0.5);
    u69.Size = UDim2.fromOffset(784, 362);
    u69.Active = true;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = u69;
    local u70 = GameConsole.Box("ImageLabel", u69, "Patient", Color3_fromRGB_ret4, 0);
    u70.Position = UDim2.fromOffset(14, 14);
    u70.Size = UDim2.fromOffset(380, 284);
    setZ(u70, 2);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "PatientIcon";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Position = UDim2.fromOffset(14, 12);
    Frame2.Size = UDim2.fromOffset(40, 40);
    Frame2.Parent = u70;
    Frame2.ZIndex = 4;
    local u71 = text(u70, "Title", "", 19, Color3_new_ret, 4);
    u71.Position = UDim2.fromOffset(62, 12);
    u71.Size = UDim2.fromOffset(302, 22);
    local u72 = text(u70, "Diagnosis", "", 13, Color3_fromRGB_ret, 4);
    u72.Position = UDim2.fromOffset(62, 34);
    u72.Size = UDim2.fromOffset(302, 18);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Divider";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u70;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame3.ZIndex = 3;
    Frame3.Position = UDim2.fromOffset(12, 60);
    Frame3.Size = UDim2.fromOffset(356, 2);

    local function field(p73: string, p74: number, p75: number, p76: number, p77: number) -- Line: 398
        -- upvalues: text (ref), u70 (copy), Color3_fromRGB_ret (ref), Color3_new_ret (ref)
        local v78 = text(u70, p73 .. "Key", p73 .. ":", 14, Color3_fromRGB_ret, 4);
        v78.Position = UDim2.fromOffset(p74, p75);
        v78.Size = UDim2.fromOffset(p76, 22);
        local v79 = text(u70, p73, "", 15, Color3_new_ret, 4);
        v79.Position = UDim2.fromOffset(p74 + p76, p75);
        v79.Size = UDim2.fromOffset(p77 - p76, 22);

        return {
            key = v78,
            value = v79
        };
    end;

    local u80 = field("Pulse", 14, 68, 52, 172);
    local u81 = field("Status", 196, 68, 58, 172);
    local u82 = field("Temp", 14, 92, 52, 172);
    local u83 = field("Site", 196, 92, 58, 172);
    local u84 = field("Incisions", 14, 116, 78, 136);
    local u85 = field("Bones", 152, 116, 54, 214);
    local u86 = {};
    local v87 = text(u70, "Note" .. 1, "", 13, Color3_fromRGB_ret2, 4);
    v87.Position = UDim2.fromOffset(14, 142);
    v87.Size = UDim2.fromOffset(352, 18);
    u86[1] = v87;
    local v88 = text(u70, "Note" .. 2, "", 13, Color3_fromRGB_ret2, 4);
    v88.Position = UDim2.fromOffset(14, 162);
    v88.Size = UDim2.fromOffset(352, 18);
    u86[2] = v88;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Divider2";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = u70;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame4.ZIndex = 3;
    Frame4.Position = UDim2.fromOffset(12, 186);
    Frame4.Size = UDim2.fromOffset(356, 2);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "ActionIcon";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Position = UDim2.fromOffset(14, 196);
    Frame5.Size = UDim2.fromOffset(30, 30);
    Frame5.Parent = u70;
    Frame5.ZIndex = 4;
    local u89 = text(u70, "Action", "", 14, Color3_new_ret, 4);
    u89.Position = UDim2.fromOffset(52, 190);
    u89.Size = UDim2.fromOffset(314, 42);
    u89.TextWrapped = true;
    u89.TextTruncate = Enum.TextTruncate.None;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Next";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = u70;
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame6.ZIndex = 3;
    Frame6.Position = UDim2.fromOffset(10, 238);
    Frame6.Size = UDim2.fromOffset(360, 36);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame6;
    local u90 = text(Frame6, "Text", "", 13, Color3_fromRGB_ret2, 4);
    u90.Position = UDim2.fromOffset(10, 0);
    u90.Size = UDim2.fromOffset(340, 36);
    u90.TextWrapped = true;
    u90.TextTruncate = Enum.TextTruncate.None;
    local u91, u92 = GameConsole.PixelButton(u69, "Level", Color3_fromRGB_ret8);
    u91.Position = UDim2.fromOffset(404, 14);
    u91.Size = UDim2.fromOffset(230, 36);
    u92.TextSize = 14;
    local u93 = GameConsole.PixelButton(u69, "Close", Color3_fromRGB_ret8);
    u93.Position = UDim2.fromOffset(734, 14);
    u93.Size = UDim2.fromOffset(36, 36);
    cross(u93);
    local u94 = GameConsole.Box("ImageLabel", u69, "Tray", Color3_fromRGB_ret4, 0);
    u94.Position = UDim2.fromOffset(404, 56);
    u94.Size = UDim2.fromOffset(366, 242);
    setZ(u94, 2);
    local u95 = {};
    local u96 = {};
    local u97 = 1;

    for i, v in ipairs(u1) do
        local name = v.name;
        local v98 = (i - 1) % 5 * 70 + 8;
        local v99 = (i - 1) // 5 * 74 + 12;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = name;
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;

        if v98 then
            Frame7.Position = UDim2.fromOffset(v98, v99 or 0);
        end;

        Frame7.Size = UDim2.fromOffset(70, 74);
        Frame7.Parent = u94;
        Frame7.ZIndex = 3;
        local v100 = GameConsole.Box("ImageButton", Frame7, "Slot", Color3_fromRGB_ret6, 0);
        v100.Position = UDim2.fromOffset(9, 0);
        v100.Size = UDim2.fromOffset(52, 52);
        setZ(v100, 4);
        local v101 = itemIcon(v100, v.id, 5);
        v101.Position = UDim2.fromOffset(10, 9);
        v101.Size = UDim2.fromOffset(31, 31);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Count";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = "";
        TextLabel.TextSize = 13;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.Parent = v100;
        TextLabel.FontFace = InventoryChrome.COUNT_FONT;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.Position = UDim2.fromOffset(0, 0);
        TextLabel.Size = UDim2.fromOffset(43, 43);
        InventoryChrome.CountShadow(TextLabel);
        local v102 = text(Frame7, "Name", v.name, 11, Color3_fromRGB_ret, 4);
        v102.TextXAlignment = Enum.TextXAlignment.Center;
        v102.TextTruncate = Enum.TextTruncate.None;
        v102.Position = UDim2.fromOffset(-2, 53);
        v102.Size = UDim2.fromOffset(74, 14);
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Thickness = 3;
        UIStroke.Color = ACCENT;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Enabled = false;
        UIStroke.Parent = v100;
        local v103 = {
            usable = false,
            owned = 0,
            id = v.id,
            cell = Frame7,
            box = v100,
            icon = v101,
            count = TextLabel,
            name = v102,
            glow = UIStroke
        };
        table.insert(u95, v103);
        u96[v.id] = v103;
    end;

    local u104, u105 = GameConsole.PixelButton(u69, "GiveUp", Color3_fromRGB_ret9);
    u104.Position = UDim2.fromOffset(14, 308);
    u104.Size = UDim2.fromOffset(180, 40);
    u105.TextSize = 15;
    local Color3_fromRGB_ret14 = Color3.fromRGB(255, 140, 120);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Hold";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.Parent = u104;
    Frame7.BackgroundTransparency = 0;
    Frame7.BackgroundColor3 = Color3_fromRGB_ret14;
    Frame7.ZIndex = 1;
    Frame7.BackgroundTransparency = 0.55;
    Frame7.Position = UDim2.fromOffset(4, 4);
    local u106 = text(u69, "Stats", "", 14, Color3_fromRGB_ret, 3);
    u106.Position = UDim2.fromOffset(206, 308);
    u106.Size = UDim2.fromOffset(300, 40);
    local u107 = text(u69, "Idle", "", 14, Color3_fromRGB_ret11, 3);
    u107.TextXAlignment = Enum.TextXAlignment.Right;
    u107.Position = UDim2.fromOffset(510, 308);
    u107.Size = UDim2.fromOffset(260, 40);
    local u108 = GameConsole.Box("ImageLabel", u69, "Result", Color3_fromRGB_ret4, 0);
    u108.Position = UDim2.fromOffset(14, 14);
    u108.Size = UDim2.fromOffset(756, 284);
    setZ(u108, 10);
    u108.Visible = false;
    local u109 = text(u108, "Title", "", 30, ACCENT, 12);
    u109.TextXAlignment = Enum.TextXAlignment.Center;
    u109.Position = UDim2.fromOffset(20, 14);
    u109.Size = UDim2.fromOffset(716, 38);
    local u110 = text(u108, "Reason", "", 15, Color3_fromRGB_ret2, 12);
    u110.TextXAlignment = Enum.TextXAlignment.Center;
    u110.TextWrapped = true;
    u110.TextTruncate = Enum.TextTruncate.None;
    u110.Position = UDim2.fromOffset(40, 54);
    u110.Size = UDim2.fromOffset(676, 40);
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "Rewards";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.Position = UDim2.fromOffset(20, 100);
    Frame8.Size = UDim2.fromOffset(716, 76);
    Frame8.Parent = u108;
    Frame8.ZIndex = 11;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 10);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame8;
    local u111 = text(u108, "Line", "", 15, Color3_new_ret, 12);
    u111.TextXAlignment = Enum.TextXAlignment.Center;
    u111.TextWrapped = true;
    u111.TextTruncate = Enum.TextTruncate.None;
    u111.Position = UDim2.fromOffset(40, 180);
    u111.Size = UDim2.fromOffset(676, 40);
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "XpBar";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.Parent = u108;
    Frame9.BackgroundTransparency = 0;
    Frame9.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame9.ZIndex = 12;
    Frame9.Position = UDim2.fromOffset(198, 222);
    Frame9.Size = UDim2.fromOffset(360, 8);
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "Fill";
    Frame10.BackgroundTransparency = 1;
    Frame10.BorderSizePixel = 0;
    Frame10.Parent = Frame9;
    Frame10.BackgroundTransparency = 0;
    Frame10.BackgroundColor3 = ACCENT;
    Frame10.ZIndex = 13;
    Frame10.Size = UDim2.fromScale(0, 1);
    local u112 = text(u108, "Stats", "", 13, Color3_fromRGB_ret, 12);
    u112.TextXAlignment = Enum.TextXAlignment.Center;
    u112.Position = UDim2.fromOffset(40, 238);
    u112.Size = UDim2.fromOffset(676, 20);
    local u113, v114 = GameConsole.PixelButton(u69, "Done", Color3_fromRGB_ret8);
    u113.Position = UDim2.fromOffset(620, 308);
    u113.Size = UDim2.fromOffset(150, 40);
    v114.Text = "Done";
    v114.TextSize = 16;
    u113.Visible = false;
    local u115, u116 = GameConsole.PixelButton(u69, "Extra", ACCENT);
    u115.Position = UDim2.fromOffset(358, 308);
    u115.Size = UDim2.fromOffset(250, 40);
    u116.TextSize = 15;
    u115.Visible = false;
    local u117 = GameConsole.Box("ImageButton", ScreenGui, "Card", Color3_fromRGB_ret4, 0.05);
    u117.AnchorPoint = Vector2.new(0.5, 0);
    u117.Position = UDim2.new(0.5, 0, 0, 8);
    u117.Size = UDim2.fromOffset(400, 70);
    u117.Visible = false;
    local UIScale2 = Instance.new("UIScale");
    UIScale2.Parent = u117;
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "Icon";
    Frame11.BackgroundTransparency = 1;
    Frame11.BorderSizePixel = 0;
    Frame11.Position = UDim2.fromOffset(14, 15);
    Frame11.Size = UDim2.fromOffset(36, 36);
    Frame11.Parent = u117;
    Frame11.ZIndex = 5;
    local u118 = text(u117, "Title", "", 15, Color3_new_ret, 5);
    u118.Position = UDim2.fromOffset(58, 12);
    u118.Size = UDim2.fromOffset(210, 22);
    local u119 = text(u117, "Line", "", 13, Color3_fromRGB_ret, 5);
    u119.Position = UDim2.fromOffset(58, 34);
    u119.Size = UDim2.fromOffset(210, 20);
    local u120, u121 = GameConsole.PixelButton(u117, "Action", Color3_fromRGB_ret8);
    u120.Position = UDim2.fromOffset(276, 14);
    u120.Size = UDim2.fromOffset(110, 40);
    u121.TextSize = 15;
    local u122 = false;
    local u123 = false;
    local u124 = false;
    local u125 = nil;
    local u126 = nil;
    local u127 = nil;
    local u128 = nil;
    local u129 = 0;
    local u130 = false;
    local u131 = 0;
    local u132 = nil;
    local u133 = nil;
    local u134 = nil;
    local u135 = 0;
    local u136 = 0;
    local Vector2_zero = Vector2.zero;

    local function fit(p137: boolean?) -- Line: 581
        -- upvalues: ScreenGui (copy), Vector2_zero (ref), DialogMotion (ref), u69 (copy), fit (copy), u97 (ref), u123 (ref), UIScale (copy), UIScale2 (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(1280, 720);
            end;
        end;

        if p137 and AbsoluteSize == Vector2_zero then
            return;
        end;

        if p137 and DialogMotion.DeferLayout(u69, function() -- Line: 588
            -- upvalues: fit (ref)
            fit(true);
        end) then
            return;
        end;

        Vector2_zero = AbsoluteSize;
        local math_min_ret = math.min((AbsoluteSize.X - 16) / 784, (AbsoluteSize.Y - 16) / 362);
        u97 = math.clamp(math_min_ret, 0.4, 1.25);

        if not u123 then
            UIScale.Scale = u97;
        end;

        local math_min_ret2 = math.min((AbsoluteSize.X - 16) / 400, u97);
        UIScale2.Scale = math.clamp(math_min_ret2, 0.6, 1.1);
    end;

    local function paintHint(p138) -- Line: 595
        -- upvalues: advice (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret11 (ref), u132 (ref), u2 (ref), u133 (ref), Color3_new_ret (ref), Color3_fromRGB_ret12 (ref), u96 (copy), u90 (copy), Frame6 (copy), u95 (copy), u130 (ref), Color3_fromRGB_ret10 (ref), ACCENT (ref)
        local v139, v140, v141 = advice(p138);
        local v142 = Color3_fromRGB_ret2;
        local v143 = Color3_fromRGB_ret5;

        if p138.note then
            v139 = tostring(p138.note);
            v142 = Color3_fromRGB_ret11;
            v143 = Color3_fromRGB_ret5;
            v140 = nil;
        elseif u132 and u2[u132] then
            v139 = u2[u132].help;
            v140 = u133;
            v142 = Color3_new_ret;
        elseif v141 == "bad" then
            v142 = Color3.fromRGB(255, 196, 188);
            v143 = Color3_fromRGB_ret12;
        elseif v141 == "warn" then
            v142 = Color3_fromRGB_ret11;
        end;

        if v140 and not (u132 or p138.note) then
            local v144 = u96[v140];

            if v144 and (v144.owned <= 0 and v140 ~= 1296) then
                v139 = v139 .. " You don\'t have any.";
                v140 = nil;
            end;
        end;

        if not u132 then
            u133 = v140;
        end;

        u90.Text = v139;
        u90.TextColor3 = v142;
        Frame6.BackgroundColor3 = v143;

        for _, v in u95 do
            local v145;

            if v.id == u133 then
                v145 = v.usable and not u130;
            else
                v145 = false;
            end;

            v.glow.Enabled = v145;
            local v146;

            if v141 == "bad" then
                v146 = Color3_fromRGB_ret10;
            else
                v146 = ACCENT;
            end;

            v.glow.Color = v146;
        end;
    end;

    local function paintTools(p147) -- Line: 624
        -- upvalues: u95 (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref), Color3_new_ret (ref), setIconFade (ref), u130 (ref), grouped (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref)
        local v148 = {};

        for _, v in ipairs(p147.tools or {}) do
            v148[v.id] = v;
        end;

        for _, v in u95 do
            local v149 = v148[v.id];
            local v150;

            if v149 == nil then
                v150 = false;
            else
                v150 = v149.usable == true;
            end;

            v.usable = v150;
            v.owned = v149 and (tonumber(v149.count) or 0) or 0;
            local ChatFill = v.box:FindFirstChild("ChatFill");

            if ChatFill then
                local v151;

                if v.usable then
                    v151 = Color3_fromRGB_ret6;
                else
                    v151 = Color3_fromRGB_ret7;
                end;

                ChatFill.BackgroundColor3 = v151;
            end;

            local box = v.box;
            local v152;

            if v.usable then
                v152 = Color3_new_ret;
            else
                v152 = Color3.fromRGB(96, 120, 132);
            end;

            box.ImageColor3 = v152;
            setIconFade(v.icon, v.usable and (u130 and 0.35 or 0) or 0.72);
            v.count.Text = v.id == 1296 and "" or (v.owned <= 0 and "0" or grouped(v.owned));
            local v153;

            if v.owned > 0 or v.id == 1296 then
                v153 = Color3_new_ret;
            else
                v153 = Color3_fromRGB_ret10;
            end;

            v.count.TextColor3 = v153;
            v.count.TextTransparency = v.usable and 0 or 0.35;
            local v154;

            if v.usable then
                v154 = Color3_new_ret;
            else
                v154 = Color3_fromRGB_ret;
            end;

            v.name.TextColor3 = v154;
        end;
    end;

    local function paintVitals(p155) -- Line: 642
        -- upvalues: Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret11 (ref), Color3_new_ret (ref), ACCENT (ref), u80 (copy), Color3_fromRGB_ret2 (ref), u81 (copy), u82 (copy), u83 (copy), u84 (copy), bonesWord (ref), u85 (copy), notes (ref), u86 (copy)
        local vitals = p155.vitals;
        local pulse = vitals.pulse;
        local v156, v157;

        if pulse < 11 then
            v156 = Color3_fromRGB_ret10;
            v157 = "Extremely Weak";
        elseif pulse < 21 then
            v156 = Color3_fromRGB_ret11;
            v157 = "Weak";
        elseif pulse < 31 then
            v156 = Color3_new_ret;
            v157 = "Strong";
        else
            v156 = ACCENT;
            v157 = "Steady";
        end;

        local value = u80.value;
        u80.value.Text = v157;
        value.TextColor3 = v156;
        local v158, v159;

        if vitals.heart > 0 then
            v158 = Color3_fromRGB_ret10;
            v159 = "Heart Stopped!";
        elseif vitals.sleep == 0 then
            v159 = "Awake";

            if vitals.incisions > 0 then
                v158 = Color3_fromRGB_ret10;
            else
                v158 = Color3_fromRGB_ret2;
            end;
        elseif vitals.sleep < 3 then
            v158 = Color3_fromRGB_ret11;
            v159 = "Coming To";
        else
            v158 = ACCENT;
            v159 = "Unconscious";
        end;

        local value2 = u81.value;
        u81.value.Text = v159;
        value2.TextColor3 = v158;
        u82.value.Text = string.format("%.1f°F", vitals.temp);
        local temp = vitals.temp;
        local v160;

        if temp < 100 then
            v160 = ACCENT;
        elseif temp < 104 then
            v160 = Color3_new_ret;
        elseif temp < 107.7 then
            v160 = Color3_fromRGB_ret11;
        else
            v160 = Color3_fromRGB_ret10;
        end;

        u82.value.TextColor3 = v160;
        local site = vitals.site;
        local v161, v162;

        if site < -3 then
            v161 = Color3_fromRGB_ret10;
            v162 = "Unsanitary";
        elseif site < -1 then
            v161 = Color3_fromRGB_ret11;
            v162 = "Unclean";
        elseif site < 1 then
            v161 = Color3_fromRGB_ret2;
            v162 = "Not Sanitized";
        else
            v161 = ACCENT;
            v162 = "Clean";
        end;

        local value3 = u83.value;
        u83.value.Text = v162;
        value3.TextColor3 = v161;
        local v163, v164;

        if vitals.needed then
            v163 = string.format("%d of %d", vitals.incisions, vitals.needed);

            if vitals.incisions == vitals.needed then
                v164 = ACCENT;
            else
                v164 = Color3_new_ret;
            end;
        else
            v163 = tostring(vitals.incisions);
            v164 = Color3_new_ret;
        end;

        local value4 = u84.value;
        u84.value.Text = v163;
        value4.TextColor3 = v164;
        local v165, v166 = bonesWord(vitals);
        local value5 = u85.value;
        u85.value.Text = v165;
        value5.TextColor3 = v166;
        local v167 = notes(vitals);

        for i, v in ipairs(u86) do
            local v168 = v167[i];
            v.Text = not v168 and "" or v168.text;
            local v169;

            if v168 then
                v169 = v168.color;
            else
                v169 = Color3_fromRGB_ret2;
            end;

            v.TextColor3 = v169;
        end;
    end;

    local function paintAction(p170) -- Line: 664
        -- upvalues: setIcon (ref), Frame5 (copy), u89 (copy), Color3_fromRGB_ret11 (ref), Color3_new_ret (ref), Color3_fromRGB_ret (ref)
        local v171 = p170.log and p170.log[1];

        if not v171 then
            setIcon(Frame5, tonumber(p170.icon) or 4296);
            u89.Text = "The patient is prepped for surgery.";
            u89.TextColor3 = Color3_fromRGB_ret;

            return;
        end;

        setIcon(Frame5, v171.tool);

        if v171.slip then
            u89.Text = string.format("Slip! (%d%%) %s The tool was kept.", tonumber(p170.slip) or 0, (tostring(v171.text)));
            u89.TextColor3 = Color3_fromRGB_ret11;

            return;
        end;

        u89.Text = tostring(v171.text);
        u89.TextColor3 = Color3_new_ret;
    end;

    local function paintHeader(p172) -- Line: 682
        -- upvalues: Frame2 (copy), setIcon (ref), u71 (copy), u72 (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), u92 (copy), u106 (copy), clock (ref)
        local v173 = tonumber(p172.icon) or 4296;

        if Frame2:GetAttribute("Item") ~= v173 then
            Frame2:SetAttribute("Item", v173);
            setIcon(Frame2, v173);
        end;

        u71.Text = tostring(p172.patient or "Patient");
        local v174 = not p172.diagnosis and "Not diagnosed yet." or tostring(p172.diagnosis);

        if p172.practice then
            v174 = v174 .. "  (practice)";
        end;

        u72.Text = v174;
        local v175;

        if p172.diagnosis then
            v175 = Color3_fromRGB_ret2;
        else
            v175 = Color3_fromRGB_ret;
        end;

        u72.TextColor3 = v175;
        u92.Text = string.format("Lv %d  ·  %d%% slip", tonumber(p172.level) or 1, tonumber(p172.slip) or 0);
        local v176 = tonumber(p172.steps) or 0;
        local v177 = tonumber(p172.slips) or 0;
        u106.Text = string.format("%s · %s · %s", string.format("%d %s", v176, v176 == 1 and "tool" or "tools"), string.format("%d %s", v177, v177 == 1 and "slip" or "slips"), clock(tonumber(p172.elapsed) or 0));
    end;

    local function setCardIcon(p178: number) -- Line: 699
        -- upvalues: u136 (ref), setIcon (ref), Frame11 (copy)
        if u136 == p178 then
            return;
        end;

        u136 = p178;
        setIcon(Frame11, p178);
    end;

    local function paintCard() -- Line: 705
        -- upvalues: u129 (ref), u126 (ref), u117 (copy), u136 (ref), setIcon (ref), Frame11 (copy), u118 (copy), u119 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), u120 (copy), u121 (copy), InventoryChrome (ref), u125 (ref), u122 (ref), u127 (ref)
        if os.clock() < u129 then
            return;
        end;

        if not u126 then
            if not u125 or (u122 or u127) then
                u117.Visible = false;

                return;
            end;

            u117.Visible = true;
            local v179 = tonumber(u125.icon) or 4296;

            if u136 ~= v179 then
                u136 = v179;
                setIcon(Frame11, v179);
            end;

            u118.Text = "Operating on " .. tostring(u125.patient);
            u120.Visible = true;
            u121.Text = "Return";
            u120.ImageColor3 = InventoryChrome.ButtonColors.Disabled;

            return;
        end;

        local v180 = u126;
        u117.Visible = true;

        if u136 ~= 1256 then
            u136 = 1256;
            setIcon(Frame11, 1256);
        end;

        u118.Text = tostring(v180.surgeon) .. " is operating";
        local v181;

        if v180.diagnosis then
            v181 = tostring(v180.diagnosis);
        else
            local vitals = v180.vitals;

            if vitals.heart > 0 then
                v181 = "Heart Stopped!";
            elseif vitals.sleep == 0 then
                local _ = vitals.incisions > 0;
                v181 = "Awake";
            else
                v181 = vitals.sleep < 3 and "Coming To" or "Unconscious";
            end;
        end;

        u119.Text = v181;
        u119.TextColor3 = Color3_fromRGB_ret;
        u120.Visible = true;
        u121.Text = "Wake up";
        u120.ImageColor3 = InventoryChrome.ButtonColors.Secondary;
    end;

    local function paint() -- Line: 729
        -- upvalues: u125 (ref), paintHeader (copy), paintVitals (copy), paintTools (copy), paintAction (copy), paintHint (copy)
        local v182 = u125;

        if not v182 then
            return;
        end;

        paintHeader(v182);
        paintVitals(v182);
        paintTools(v182);
        paintAction(v182);
        paintHint(v182);
    end;

    local function showColumns(p183: boolean) -- Line: 739
        -- upvalues: u70 (copy), u94 (copy), u91 (copy), u104 (copy), u106 (copy), u107 (copy), u108 (copy), u113 (copy), u115 (copy), u128 (ref), u93 (copy)
        u70.Visible = p183;
        u94.Visible = p183;
        u91.Visible = p183;
        u104.Visible = p183;
        u106.Visible = p183;
        u107.Visible = p183;
        u108.Visible = not p183;
        u113.Visible = not p183;
        u115.Visible = not p183 and u128 ~= nil;
        u93.Visible = p183;
    end;

    local function setDialog(p184: boolean) -- Line: 756
        -- upvalues: u124 (ref), u65 (copy)
        if p184 then
            u124 = true;

            if u65:GetAttribute("DialogOpen") ~= true then
                u65:SetAttribute("DialogOpen", true);
            end;
        elseif u124 then
            u124 = false;
            local Lantern = u65:FindFirstChild("Lantern");
            local v185;

            if Lantern == nil then
                v185 = false;
            else
                v185 = Lantern:IsA("ScreenGui") and Lantern.Enabled;
            end;

            if not v185 and u65:GetAttribute("DialogVisible") ~= true then
                u65:SetAttribute("DialogOpen", nil);
            end;
        end;
    end;

    u65:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 770
        -- upvalues: u122 (ref), u123 (ref), u65 (copy), u124 (ref)
        if u122 and (not u123 and u65:GetAttribute("DialogOpen") ~= true) then
            u124 = true;
            u65:SetAttribute("DialogOpen", true);
        end;
    end);

    local function openPanel() -- Line: 777
        -- upvalues: u122 (ref), u123 (ref), DialogMotion (ref), u69 (copy), Frame (copy), u124 (ref), u65 (copy), GameAudio (ref), fit (copy), UIScale (copy), u97 (ref), paintCard (copy)
        if u122 and not u123 then
            return;
        end;

        u122 = true;
        u123 = false;
        DialogMotion.Stop(u69);
        Frame.Visible = true;
        u69.Visible = true;
        u124 = true;

        if u65:GetAttribute("DialogOpen") ~= true then
            u65:SetAttribute("DialogOpen", true);
        end;

        GameAudio.Play("DialogOpen");
        fit(false);
        UIScale.Scale = u97;
        DialogMotion.Open(u69, {
            shadeAlpha = 0.5,
            shade = Frame
        });
        paintCard();
    end;

    local function closePanel() -- Line: 792
        -- upvalues: u122 (ref), u123 (ref), GameAudio (ref), u132 (ref), u134 (ref), Frame (copy), UIScale (copy), u97 (ref), u124 (ref), u65 (copy), u127 (ref), u125 (ref), u128 (ref), u70 (copy), u94 (copy), u91 (copy), u104 (copy), u106 (copy), u107 (copy), u108 (copy), u113 (copy), u115 (copy), u93 (copy), paintCard (copy), DialogMotion (ref), u69 (copy)
        if not u122 or u123 then
            return;
        end;

        u123 = true;
        GameAudio.Play("DialogClose");
        u132 = nil;
        u134 = nil;
        DialogMotion.Close(u69, {
            shade = Frame
        }, function() -- Line: 798, Name: done
            -- upvalues: u123 (ref), u122 (ref), Frame (ref), UIScale (ref), u97 (ref), u124 (ref), u65 (ref), u127 (ref), u125 (ref), u128 (ref), u70 (ref), u94 (ref), u91 (ref), u104 (ref), u106 (ref), u107 (ref), u108 (ref), u113 (ref), u115 (ref), u93 (ref), paintCard (ref)
            if not u123 then
                return;
            end;

            u123 = false;
            u122 = false;
            Frame.Visible = false;
            UIScale.Scale = u97;

            if u124 then
                u124 = false;
                local Lantern = u65:FindFirstChild("Lantern");
                local v186;

                if Lantern == nil then
                    v186 = false;
                else
                    v186 = Lantern:IsA("ScreenGui") and Lantern.Enabled;
                end;

                if not v186 and u65:GetAttribute("DialogVisible") ~= true then
                    u65:SetAttribute("DialogOpen", nil);
                end;
            end;

            if u127 then
                u127 = nil;
                u125 = nil;
                u128 = nil;
                u70.Visible = true;
                u94.Visible = true;
                u91.Visible = true;
                u104.Visible = true;
                u106.Visible = true;
                u107.Visible = true;
                u108.Visible = false;
                u113.Visible = false;
                u115.Visible = false;
                u93.Visible = true;
            end;

            paintCard();
        end);
    end;

    local function shake() -- Line: 817
        -- upvalues: GuiService (ref), DialogMotion (ref), u69 (copy)
        if GuiService.ReducedMotionEnabled or DialogMotion.IsAnimating(u69) then
            return;
        end;

        local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
        task.spawn(function() -- Line: 820
            -- upvalues: DialogMotion (ref), u69 (ref), UDim2_fromScale_ret (copy)
            for _, v in ipairs({ -4, 4, -3, 3, -1, 0 }) do
                if DialogMotion.IsAnimating(u69) then
                    return;
                end;

                u69.Position = UDim2_fromScale_ret + UDim2.fromOffset(v, 0);
                task.wait(0.03);
            end;

            if not DialogMotion.IsAnimating(u69) then
                u69.Position = UDim2_fromScale_ret;
            end;
        end);
    end;

    local function onState(p187) -- Line: 833
        -- upvalues: u126 (ref), u129 (ref), paintCard (copy), u125 (ref), u127 (ref), u128 (ref), u70 (copy), u94 (copy), u91 (copy), u104 (copy), u106 (copy), u107 (copy), u108 (copy), u113 (copy), u115 (copy), u93 (copy), u130 (ref), u135 (ref), u122 (ref), openPanel (copy), paintHeader (copy), paintVitals (copy), paintTools (copy), paintAction (copy), paintHint (copy), u96 (copy), GameConsole (ref), shake (copy), GameAudio (ref)
        if typeof(p187) ~= "table" or typeof(p187.vitals) ~= "table" then
            return;
        end;

        if p187.role == "patient" then
            u126 = p187;
            u129 = 0;
            paintCard();

            return;
        end;

        local v188 = u125;
        local v189 = v188 == nil and true or v188.id ~= p187.id;

        if v189 then
            u127 = nil;
            u128 = nil;
            u70.Visible = true;
            u94.Visible = true;
            u91.Visible = true;
            u104.Visible = true;
            u106.Visible = true;
            u107.Visible = true;
            u108.Visible = false;
            u113.Visible = false;
            u115.Visible = false;
            u93.Visible = true;
        end;

        u125 = p187;
        u130 = false;
        u135 = os.clock() + (tonumber(p187.idleLeft) or 180);

        if not u122 then
            openPanel();
        end;

        local v190 = u125;

        if v190 then
            paintHeader(v190);
            paintVitals(v190);
            paintTools(v190);
            paintAction(v190);
            paintHint(v190);
        end;

        if not (v189 or (not v188 or p187.seq == v188.seq)) then
            local v191 = p187.log and p187.log[1];

            if v191 then
                local v192 = u96[v191.tool];

                if v192 then
                    GameConsole.Pop(v192.box, 1.15);
                end;

                if v191.slip then
                    shake();
                    GameAudio.Play("PunchLocked");
                end;
            end;

            if p187.vitals.heart > 0 and v188.vitals.heart <= 0 then
                GameAudio.Play("Beep");
            end;
        end;

        paintCard();
    end;

    local function rewardTile(p193: number, p194: number?, p195: string, p196: string) -- Line: 868
        -- upvalues: Frame8 (copy), GameConsole (ref), Color3_fromRGB_ret6 (ref), setZ (ref), itemIcon (ref), AssetImages (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), text (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret (ref), GuiService (ref), TweenService (ref), TweenInfo_new_ret (ref), GameAudio (ref)
        local Frame12 = Instance.new("Frame");
        Frame12.Name = "Reward" .. p193;
        Frame12.BackgroundTransparency = 1;
        Frame12.BorderSizePixel = 0;
        Frame12.Parent = Frame8;
        Frame12.LayoutOrder = p193;
        Frame12.Size = UDim2.fromOffset(72, 76);
        local v197 = GameConsole.Box("ImageLabel", Frame12, "Slot", Color3_fromRGB_ret6, 0);
        v197.Position = UDim2.fromOffset(10, 0);
        v197.Size = UDim2.fromOffset(52, 52);
        setZ(v197, 12);

        if p194 then
            local v198 = itemIcon(v197, p194, 13);
            v198.Position = UDim2.fromOffset(10, 9);
            v198.Size = UDim2.fromOffset(31, 31);
        else
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Gem";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = AssetImages.Get("cash_icon_overlay.png");
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ScaleType = Enum.ScaleType.Fit;
            ImageLabel.ZIndex = 13;
            ImageLabel.Parent = v197;
            ImageLabel.Position = UDim2.fromOffset(12, 11);
            ImageLabel.Size = UDim2.fromOffset(27, 27);
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Count";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = p195;
        TextLabel.TextSize = 12;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 14;
        TextLabel.Parent = v197;
        TextLabel.FontFace = InventoryChrome.COUNT_FONT;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.TextTruncate = Enum.TextTruncate.None;
        TextLabel.Position = UDim2.fromOffset(0, 0);
        TextLabel.Size = UDim2.fromOffset(43, 43);
        InventoryChrome.CountShadow(TextLabel);
        local v199;

        if p196 == "Bonus" or p196 == "Golden!" then
            v199 = Color3_fromRGB_ret11;
        else
            v199 = Color3_fromRGB_ret;
        end;

        local v200 = text(Frame12, "Label", p196, 12, v199, 12);
        v200.TextXAlignment = Enum.TextXAlignment.Center;
        v200.Position = UDim2.fromOffset(0, 56);
        v200.Size = UDim2.fromOffset(72, 16);

        if not GuiService.ReducedMotionEnabled then
            local UIScale3 = Instance.new("UIScale");
            UIScale3.Scale = 0.2;
            UIScale3.Parent = Frame12;
            task.delay(p193 * 0.12, function() -- Line: 896
                -- upvalues: TweenService (ref), UIScale3 (copy), TweenInfo_new_ret (ref), GameAudio (ref)
                TweenService:Create(UIScale3, TweenInfo_new_ret, {
                    Scale = 1
                }):Play();
                GameAudio.Play("ItemPickup");
            end);
        end;
    end;

    local function paintExtra() -- Line: 903
        -- upvalues: u127 (ref), u128 (ref), u115 (copy), InventoryChrome (ref), u116 (copy), grouped (ref)
        local v201 = u127;

        if not (v201 and u128) then
            u115.Visible = false;

            return;
        end;

        u115.Visible = true;

        if u128 == "rewards" then
            u115.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            u116.Text = "Surgeon rewards";

            return;
        end;

        u115.ImageColor3 = InventoryChrome.ButtonColors.Secondary;
        u116.Text = v201.settled and "Settled!" or string.format("Settle (%s Gems)", grouped(tonumber(v201.settle) or 0));
    end;

    local function onResult(p202) -- Line: 920
        -- upvalues: u126 (ref), u117 (copy), u120 (copy), u129 (ref), u136 (ref), setIcon (ref), Frame11 (copy), u118 (copy), u119 (copy), grouped (ref), ACCENT (ref), GameAudio (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret (ref), paintCard (copy), u127 (ref), u125 (ref), u130 (ref), u128 (ref), u68 (copy), u122 (ref), openPanel (copy), u70 (copy), u94 (copy), u91 (copy), u104 (copy), u106 (copy), u107 (copy), u108 (copy), u113 (copy), u115 (copy), u93 (copy), paintExtra (copy), Frame8 (copy), u109 (copy), u110 (copy), rewardTile (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret2 (ref), Frame9 (copy), u111 (copy), SurgeonLevels (ref), Frame10 (copy), GuiService (ref), TweenService (ref), u112 (copy), TweenInfo_new_ret (ref)
        if typeof(p202) ~= "table" then
            return;
        end;

        local outcome = p202.outcome;

        if p202.role == "patient" then
            u126 = nil;
            u117.Visible = true;
            u120.Visible = false;
            u129 = os.clock() + 6;

            if u136 ~= 1256 then
                u136 = 1256;
                setIcon(Frame11, 1256);
            end;

            if outcome == "saved" then
                u118.Text = "You\'re cured!";
                u119.Text = "+" .. grouped(tonumber(p202.gems) or 0) .. " Gems from " .. tostring(p202.surgeon);
                u119.TextColor3 = ACCENT;
                GameAudio.Play("SpliceSuccess");
            elseif outcome == "lost" then
                u118.Text = "The operation failed";
                u119.Text = tostring(p202.reason or "");
                u119.TextColor3 = Color3_fromRGB_ret11;
            else
                u118.Text = "Operation called off";
                u119.Text = tostring(p202.reason or "");
                u119.TextColor3 = Color3_fromRGB_ret;
            end;

            task.delay(6.1, paintCard);

            return;
        end;

        u127 = p202;
        u125 = nil;
        u130 = false;
        u128 = outcome == "saved" and u68 and "rewards" or (outcome == "lost" and (tonumber(p202.settle) or 0) > 0 and "settle" or nil);

        if not u122 then
            openPanel();
        end;

        u70.Visible = false;
        u94.Visible = false;
        u91.Visible = false;
        u104.Visible = false;
        u106.Visible = false;
        u107.Visible = false;
        u108.Visible = true;
        u113.Visible = true;
        u115.Visible = u128 ~= nil;
        u93.Visible = false;
        paintExtra();

        for _, child in ipairs(Frame8:GetChildren()) do
            if not child:IsA("UIListLayout") then
                child:Destroy();
            end;
        end;

        local v203 = tostring(p202.patient or "");

        if outcome == "saved" then
            u109.Text = p202.kind == "robot" and "Operation complete!" or "Patient saved!";
            u109.TextColor3 = ACCENT;
            local v204;

            if p202.practice then
                v204 = "Good practice. Training bots don\'t give prizes.";
            elseif p202.kind == "robot" then
                v204 = v203 .. " is in perfect working order (and used up).";
            else
                v204 = v203 .. " is cured and gets 100 Gems.";
            end;

            u110.Text = v204;
            GameAudio.Play("SpliceSuccess");
            local v205 = 0;

            if (tonumber(p202.caduceus) or 0) > 0 then
                v205 = v205 + 1;
                rewardTile(v205, p202.golden and 4300 or 4298, "1", p202.golden and "Golden!" or "Caduceus");
            end;

            if (tonumber(p202.gems) or 0) > 0 then
                v205 = v205 + 1;
                rewardTile(v205, nil, grouped(p202.gems), "Gems");
            end;

            for _, v in ipairs(p202.prizes or {}) do
                v205 = v205 + 1;
                rewardTile(v205, v.id, grouped(v.amount), v.bonus and "Bonus" or "Prize");
            end;
        elseif outcome == "lost" then
            u109.Text = p202.kind == "robot" and "The bot is wrecked" or "Patient lost";
            u109.TextColor3 = Color3_fromRGB_ret10;
            local v206 = tostring(p202.reason or "");

            if p202.kind ~= "robot" and v206 ~= "You left your patient!" then
                v206 = v206 .. " " .. v203 .. " was sent back to the door.";
            end;

            u110.Text = v206;
            GameAudio.Play("PunchLocked");
        else
            u109.Text = "Operation called off";
            u109.TextColor3 = Color3_fromRGB_ret2;
            u110.Text = tostring(p202.reason or "");
        end;

        local v207 = tonumber(p202.xp) or 0;
        local v208 = tonumber(p202.levelFrom) or 1;
        local v209 = tonumber(p202.levelTo) or 1;
        local v210 = tonumber(p202.levelInto) or 0;
        local v211 = tonumber(p202.levelNeed) or 0;
        Frame9.Visible = v207 > 0;

        if outcome == "lost" and p202.malpractice then
            local v212 = (tonumber(p202.malpractice) or 900) / 60;
            local math_floor_ret = math.floor(v212);
            local v213;

            if u128 == "settle" then
                v213 = string.format("Malpractice: no surgery for %d minutes. The Medical Board accepts Gems, no questions asked.", math_floor_ret);
            else
                v213 = string.format("Malpractice: no surgery for %d minutes.", math_floor_ret);
            end;

            u111.Text = v213;
            u111.TextColor3 = Color3_fromRGB_ret11;
        elseif v208 < v209 then
            local v214;

            if v209 == SurgeonLevels.TITLE_LEVEL then
                v214 = " The \'" .. SurgeonLevels.TITLE_NAME .. "\' title is yours!";
            else
                v214 = v209 == SurgeonLevels.MAX and " Angel of Mercy\'s Wings are waiting!" or " Your reward is waiting.";
            end;

            u111.Text = string.format("Surgeon level %d! +%d XP.%s", v209, v207, v214);
            u111.TextColor3 = Color3_fromRGB_ret11;
            GameAudio.Play("Achievement");
        elseif v207 > 0 then
            u111.Text = string.format("+%d Surgeon XP (level %d)", v207, v209);
            u111.TextColor3 = ACCENT;
        else
            u111.Text = "";
        end;

        if v207 > 0 then
            local u215 = v211 <= 0 and 1 or math.clamp(v210 / v211, 0, 1);
            local v216 = (v208 < v209 or v211 <= 0) and 0 or math.clamp((v210 - v207) / v211, 0, 1);
            Frame10.Size = UDim2.fromScale(v216, 1);

            if GuiService.ReducedMotionEnabled then
                Frame10.Size = UDim2.fromScale(u215, 1);
            else
                task.delay(0.35, function() -- Line: 1020
                    -- upvalues: TweenService (ref), Frame10 (ref), u215 (copy)
                    TweenService:Create(Frame10, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = UDim2.fromScale(u215, 1)
                    }):Play();
                end);
            end;
        end;

        local v217 = #Frame8:GetChildren() > 1 and 180 or 112;
        u111.Position = UDim2.fromOffset(40, v217);
        Frame9.Position = UDim2.fromOffset(198, v217 + 42);
        u112.Position = UDim2.fromOffset(40, v217 + (v207 > 0 and 58 or 48));
        local v218 = tonumber(p202.steps) or 0;
        local v219 = tonumber(p202.slips) or 0;
        local v220 = tonumber(p202.skillFrom);
        local v221 = tonumber(p202.skillTo);
        local v222 = (outcome ~= "saved" or not (v220 and (v221 and v220 < v221))) and "" or string.format(" · Surgery Skill %d (+%d)", v221, v221 - v220);
        local string_format = string.format;
        local string_format_ret = string.format("%d %s", v218, v218 == 1 and "tool" or "tools");
        local string_format_ret2 = string.format("%d %s", v219, v219 == 1 and "slip" or "slips");
        local v223 = tonumber(p202.elapsed) or 0;
        local math_floor_ret = math.floor(v223);
        local math_max_ret = math.max(0, math_floor_ret);
        u112.Text = string_format("%s · %s · %s%s", string_format_ret, string_format_ret2, string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60), v222);

        if not GuiService.ReducedMotionEnabled then
            local v224 = u109:FindFirstChildOfClass("UIScale") or Instance.new("UIScale");
            v224.Parent = u109;
            v224.Scale = 0.6;
            TweenService:Create(v224, TweenInfo_new_ret, {
                Scale = 1
            }):Play();
        end;

        paintCard();
        local v225;

        if GuiService.SelectedObject then
            v225 = u113;
        else
            v225 = nil;
        end;

        GuiService.SelectedObject = v225;
    end;

    local function onSettled(p226) -- Line: 1051
        -- upvalues: u127 (ref), GameAudio (ref), u128 (ref), u111 (copy), ACCENT (ref), paintExtra (copy), GameConsole (ref), u115 (copy), Color3_fromRGB_ret10 (ref), shake (copy)
        if typeof(p226) ~= "table" then
            return;
        end;

        local v227 = u127;

        if p226.ok then
            GameAudio.Play("SpliceSuccess");

            if v227 and u128 == "settle" then
                v227.settled = true;
                u111.Text = "Malpractice settled. Back to work, doctor!";
                u111.TextColor3 = ACCENT;
                paintExtra();
                GameConsole.Pop(u115, 1.1);
            end;
        else
            GameAudio.Play("PunchLocked");

            if v227 and u128 == "settle" then
                u111.Text = tostring(p226.message or "You can\'t settle right now.");
                u111.TextColor3 = Color3_fromRGB_ret10;
                shake();
            end;
        end;
    end;

    local function pick(p228: table) -- Line: 1074
        -- upvalues: u125 (ref), u130 (ref), u127 (ref), GameAudio (ref), u2 (ref), paintHint (copy), u131 (ref), u4 (ref), u67 (copy), paintTools (copy)
        local v229 = u125;

        if not v229 or (u130 or u127) then
            return;
        end;

        if p228.usable then
            u130 = true;
            u131 = os.clock();
            GameAudio.Play(u4[p228.id] or "InventorySelect");
            u67("Tool", p228.id, v229.seq);
            paintTools(v229);
            paintHint(v229);

            return;
        end;

        GameAudio.Play("PunchLocked");
        local v230 = u2[p228.id];
        local v231 = not v230 and "That" or v230.name;
        local v232;

        if p228.owned <= 0 and p228.id ~= 1296 then
            v232 = "You don\'t have any " .. v231 .. ".";
        else
            v232 = v231 .. " won\'t help right now.";
        end;

        v229.note = v232;
        paintHint(v229);
        v229.note = nil;
    end;

    for _, v in u95 do
        v.box.Activated:Connect(function() -- Line: 1095
            -- upvalues: pick (copy), v (copy)
            pick(v);
        end);

        local function enter() -- Line: 1096
            -- upvalues: u132 (ref), v (copy), u125 (ref), paintHint (copy)
            u132 = v.id;

            if u125 then
                paintHint(u125);
            end;
        end;

        local function leave() -- Line: 1100
            -- upvalues: u132 (ref), v (copy), u125 (ref), paintHint (copy)
            if u132 == v.id then
                u132 = nil;
            end;

            if u125 then
                paintHint(u125);
            end;
        end;

        v.box.MouseEnter:Connect(enter);
        v.box.MouseLeave:Connect(leave);
        v.box.SelectionGained:Connect(enter);
        v.box.SelectionLost:Connect(leave);
    end;

    u93.Activated:Connect(closePanel);
    u113.Activated:Connect(closePanel);
    u115.Activated:Connect(function() -- Line: 1111
        -- upvalues: u127 (ref), u128 (ref), u68 (copy), u67 (copy)
        local v233 = u127;

        if u128 == "rewards" then
            if u68 then
                u68();
            end;
        elseif u128 == "settle" and (v233 and not v233.settled) then
            u67("Settle");
        end;
    end);
    u91.Activated:Connect(function() -- Line: 1119
        -- upvalues: u68 (copy)
        if u68 then
            u68();
        end;
    end);
    u120.Activated:Connect(function() -- Line: 1122
        -- upvalues: u126 (ref), u67 (copy), u125 (ref)
        if u126 then
            u67("WakeUp");

            return;
        end;

        if u125 then
            u67("Sync");
        end;
    end);
    u117.Activated:Connect(function() -- Line: 1129
        -- upvalues: u125 (ref), u122 (ref), u126 (ref), u67 (copy)
        if u125 and not (u122 or u126) then
            u67("Sync");
        end;
    end);

    local function isPress(p234: userdata) -- Line: 1134
        local UserInputType = p234.UserInputType;

        return (UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.Touch or p234.KeyCode == Enum.KeyCode.ButtonA)) and true or p234.KeyCode == Enum.KeyCode.Return;
    end;

    u104.InputBegan:Connect(function(p235) -- Line: 1139
        -- upvalues: u125 (ref), u127 (ref), u134 (ref)
        local UserInputType = p235.UserInputType;

        if ((UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.Touch or p235.KeyCode == Enum.KeyCode.ButtonA)) and true or p235.KeyCode == Enum.KeyCode.Return) and (u125 and not u127) then
            u134 = os.clock();
        end;
    end);
    u104.InputEnded:Connect(function(p236) -- Line: 1142
        -- upvalues: u134 (ref)
        local UserInputType = p236.UserInputType;

        if (UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.Touch or p236.KeyCode == Enum.KeyCode.ButtonA)) and true or p236.KeyCode == Enum.KeyCode.Return then
            u134 = nil;
        end;
    end);
    u104.MouseLeave:Connect(function() -- Line: 1145
        -- upvalues: u134 (ref)
        u134 = nil;
    end);
    UserInputService.InputBegan:Connect(function(p237) -- Line: 1147
        -- upvalues: u122 (ref), closePanel (copy)
        if u122 and (p237.KeyCode == Enum.KeyCode.Escape or p237.KeyCode == Enum.KeyCode.ButtonB) then
            closePanel();
        end;
    end);
    local u238 = true;
    RunService.RenderStepped:Connect(function() -- Line: 1153
        -- upvalues: u122 (ref), u117 (copy), u130 (ref), u131 (ref), u125 (ref), paintTools (copy), paintHint (copy), u134 (ref), Frame7 (copy), u105 (copy), u67 (copy), u133 (ref), GuiService (ref), u238 (ref), u96 (copy), u127 (ref), u135 (ref), u107 (copy), u126 (ref), u119 (copy), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret (ref)
        if not (u122 or u117.Visible) then
            return;
        end;

        local os_clock_ret = os.clock();

        if u130 and os_clock_ret - u131 > 3 then
            u130 = false;

            if u125 then
                paintTools(u125);
                paintHint(u125);
            end;
        end;

        local v239 = not u134 and 0 or math.clamp((os_clock_ret - u134) / 0.9, 0, 1);
        Frame7.Size = UDim2.new(v239, -math.round(v239 * 8), 1, -10);
        Frame7.Visible = v239 > 0;
        u105.Text = v239 > 0 and "Keep holding..." or "Hold to give up";

        if v239 >= 1 and (u125 and not u130) then
            u134 = nil;
            u130 = true;
            u131 = os_clock_ret;
            u67("GiveUp");
        end;

        if u122 and (u133 and not GuiService.ReducedMotionEnabled) then
            local v240 = os_clock_ret % 1 < 0.6;

            if v240 ~= u238 then
                u238 = v240;
                local v241 = u96[u133];

                if v241 then
                    v241.glow.Transparency = v240 and 0 or 0.6;
                end;
            end;
        end;

        if u125 and not u127 then
            local v242 = u135 - os_clock_ret;
            local v243;

            if v242 < 60 then
                local math_floor_ret = math.floor(v242);
                local math_max_ret = math.max(0, math_floor_ret);
                v243 = "Patient waits " .. string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
            else
                v243 = "";
            end;

            u107.Text = v243;

            if u117.Visible and not (u122 or u126) then
                local math_floor_ret = math.floor(v242);
                local math_max_ret = math.max(0, math_floor_ret);
                u119.Text = "Patient waits " .. string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
                local v244;

                if v242 < 60 then
                    v244 = Color3_fromRGB_ret11;
                else
                    v244 = Color3_fromRGB_ret;
                end;

                u119.TextColor3 = v244;
            end;
        else
            u107.Text = "";
        end;
    end);
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1197
        -- upvalues: fit (copy)
        fit(true);
    end);
    ScreenGui.Destroying:Once(function() -- Line: 1200
        -- upvalues: DialogMotion (ref), u69 (copy)
        DialogMotion.Stop(u69);
    end);
    fit(false);

    return {
        State = onState,
        Result = onResult,
        Settled = onSettled,

        IsOpen = function() -- Line: 1209, Name: IsOpen
            -- upvalues: u122 (ref)
            return u122;
        end,

        Close = closePanel
    };
end;

return v3;