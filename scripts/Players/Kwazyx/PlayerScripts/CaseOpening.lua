-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local ButtonColors = require(Shared:WaitForChild("InventoryChrome")).ButtonColors;
local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));
local ItemIcon = require(Shared:WaitForChild("ItemIcon"));
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local DialogMotion = require(Shared:WaitForChild("DialogMotion"));
local Events = ReplicatedStorage:WaitForChild("Events");
local CaseShow = Events:WaitForChild("CaseShow");
local CaseOpen = Events:WaitForChild("CaseOpen");
local CaseInfo = Events:WaitForChild("CaseInfo");
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
local Color3_fromRGB_ret = Color3.fromRGB(39, 125, 159);
local Color3_fromRGB_ret2 = Color3.fromRGB(19, 44, 54);
local Color3_fromRGB_ret3 = Color3.fromRGB(13, 32, 41);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 231, 178);
local Color3_fromRGB_ret6 = Color3.fromRGB(17, 44, 57);
local Color3_fromRGB_ret7 = Color3.fromRGB(135, 184, 204);
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 202, 8);
local Color3_fromRGB_ret9 = Color3.fromRGB(44, 31, 8);
local Color3_fromRGB_ret10 = Color3.fromRGB(228, 174, 57);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 220, 118);
local Color3_fromRGB_ret12 = Color3.fromRGB(0, 0, 0);
local u1 = {
    common = Color3.fromRGB(75, 105, 255),
    rare = Color3.fromRGB(228, 174, 57)
};
local u2 = {
    common = Color3.fromRGB(24, 58, 118),
    rare = Color3.fromRGB(116, 74, 14)
};
local u3 = {
    common = Color3.fromRGB(12, 26, 54),
    rare = Color3.fromRGB(52, 32, 8)
};

local function clean(p4: string) -- Line: 104
    return string.gsub(p4, "`.", "");
end;

local function itemName(p5: number) -- Line: 108
    -- upvalues: ItemAtlas (copy)
    local v6 = ItemAtlas[p5];

    if v6 then
        return string.gsub(v6.name, "`.", "");
    end;

    return "Item " .. tostring(p5);
end;

local function make(p7: string, p8: table, p9: userdata?) -- Line: 113
    local Instance_new_ret = Instance.new(p7);

    for i, v in p8 do
        Instance_new_ret[i] = v;
    end;

    if p9 then
        Instance_new_ret.Parent = p9;
    end;

    return Instance_new_ret;
end;

local function label(p10: userdata, p11: string, p12: number, p13, p14: userdata?) -- Line: 124
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret4 (copy)
    local v15 = {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 1,
        Text = p11,
        TextSize = p12,
        FontFace = p14 or Font_new_ret,
        TextColor3 = p13 or Color3_fromRGB_ret4,
        TextXAlignment = Enum.TextXAlignment.Center
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in v15 do
        TextLabel[i] = v;
    end;

    if p10 then
        TextLabel.Parent = p10;
    end;

    return TextLabel;
end;

local v16 = {
    Name = "CaseOpening",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 40,
    Enabled = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
};
local ScreenGui = Instance.new("ScreenGui");
local v17 = { 1, 2, 3, 4, 5, 10 };

local function dialogButton(p18: userdata, p19: string, p20: string, p21, p22, p23: number) -- Line: 257
    -- upvalues: AssetImages (copy), Color3_fromRGB_ret6 (copy), Font_new_ret (copy), Color3_fromRGB_ret4 (copy), ButtonColors (copy)
    local v24 = {
        BackgroundTransparency = 1,
        Name = p19,
        Image = AssetImages.Get("gui_box_upwhite.png"),
        ImageColor3 = p21,
        ResampleMode = Enum.ResamplerMode.Pixelated,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(9, 9, 22, 22),
        Size = p22
    };
    local ImageButton = Instance.new("ImageButton");

    for i, v in v24 do
        ImageButton[i] = v;
    end;

    if p18 then
        ImageButton.Parent = p18;
    end;

    local v25 = {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 1,
        Text = p20,
        TextSize = p23,
        FontFace = Font_new_ret or Font_new_ret,
        TextColor3 = Color3_fromRGB_ret6 or Color3_fromRGB_ret4,
        TextXAlignment = Enum.TextXAlignment.Center
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in v25 do
        TextLabel[i] = v;
    end;

    if ImageButton then
        TextLabel.Parent = ImageButton;
    end;

    TextLabel.Name = "Shadow";
    TextLabel.Position = UDim2.fromOffset(1, 0);
    TextLabel.Size = UDim2.new(1, -4, 1, -4);
    TextLabel.TextTransparency = 0.64;
    TextLabel.ZIndex = 1;
    local v26 = {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 1,
        Text = p20,
        TextSize = p23,
        FontFace = Font_new_ret or Font_new_ret,
        TextColor3 = ButtonColors.Text or Color3_fromRGB_ret4,
        TextXAlignment = Enum.TextXAlignment.Center
    };
    local TextLabel2 = Instance.new("TextLabel");

    for i, v in v26 do
        TextLabel2[i] = v;
    end;

    if ImageButton then
        TextLabel2.Parent = ImageButton;
    end;

    TextLabel2.Name = "Caption";
    TextLabel2.Position = UDim2.fromOffset(0, -1);
    TextLabel2.Size = UDim2.new(1, -4, 1, -4);
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 2;

    return ImageButton;
end;

local function setCaption(p27: userdata, p28: string) -- Line: 293
    for _, child in p27:GetChildren() do
        if child:IsA("TextLabel") then
            child.Text = p28;
        end;
    end;
end;

local function setButtonTextSize(p29: userdata, p30: number) -- Line: 301
    for _, child in p29:GetChildren() do
        if child:IsA("TextLabel") then
            child.TextSize = p30;
        end;
    end;
end;

local function itemCard(p31: userdata, p32: number, p33: number, p34: string, p35, p36: boolean, p37: boolean?) -- Line: 137
    -- upvalues: u1 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret7 (copy), ItemAtlas (copy), ItemIcon (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), Font_new_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret12 (copy), Font_new_ret2 (copy), Font_new_ret2 (copy)
    local v38 = u1[p34] or u1.common;
    local v39 = {
        BorderSizePixel = 2,
        ClipsDescendants = true,
        BackgroundColor3 = Color3_fromRGB_ret2,
        BorderColor3 = Color3_fromRGB_ret7,
        BorderMode = Enum.BorderMode.Inset,
        Size = UDim2.fromOffset(p35.X, p35.Y)
    };
    local Frame = Instance.new("Frame");

    for i, v in v39 do
        Frame[i] = v;
    end;

    if p31 then
        Frame.Parent = p31;
    end;

    local v40 = {
        Name = "RarityBar",
        BorderSizePixel = 0,
        ZIndex = 2,
        BackgroundColor3 = v38,
        Size = UDim2.new(1, 0, 0, 4)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in v40 do
        Frame2[i] = v;
    end;

    if Frame then
        Frame2.Parent = Frame;
    end;

    local v41 = p36 and 0.47 or 0.54;
    local v42 = p36 and 0.42 or 0.5;
    local v43 = {
        Name = "Glow",
        BackgroundTransparency = 0.84,
        BorderSizePixel = 0,
        Rotation = 45,
        ZIndex = 1,
        BackgroundColor3 = v38,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, v41),
        Size = UDim2.fromScale(v42, v42),
        SizeConstraint = Enum.SizeConstraint.RelativeYY
    };
    local Frame3 = Instance.new("Frame");
    local v44 = p36 and 0.44 or 0.56;

    for i, v in v43 do
        Frame3[i] = v;
    end;

    if Frame then
        Frame3.Parent = Frame;
    end;

    local v45 = ItemAtlas[p32];

    if v45 then
        local v46 = {
            Name = "IconHolder",
            BackgroundTransparency = 1,
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, v41),
            Size = UDim2.fromScale(v44, v44),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        };
        local Frame4 = Instance.new("Frame");

        for i, v in v46 do
            Frame4[i] = v;
        end;

        if Frame then
            Frame4.Parent = Frame;
        end;

        ItemIcon.Draw(Frame4, v45, UDim2.fromScale(1, 1), true);
    end;

    if p37 then
        local v47 = p35.X < 130;
        local v48 = {
            Name = "BoundTag",
            BorderSizePixel = 1,
            ZIndex = 4,
            BackgroundColor3 = Color3_fromRGB_ret9,
            BorderColor3 = Color3_fromRGB_ret10,
            BorderMode = Enum.BorderMode.Inset,
            Position = UDim2.fromOffset(v47 and 5 or 7, v47 and 7 or 8),
            Size = UDim2.fromOffset(v47 and 44 or 54, v47 and 15 or 18)
        };
        local Frame4 = Instance.new("Frame");

        for i, v in v48 do
            Frame4[i] = v;
        end;

        if Frame then
            Frame4.Parent = Frame;
        end;

        local v49 = {
            BackgroundTransparency = 1,
            Text = "BOUND",
            TextStrokeTransparency = 1,
            TextSize = v47 and 9 or 11,
            FontFace = Font_new_ret or Font_new_ret,
            TextColor3 = Color3_fromRGB_ret11 or Color3_fromRGB_ret4,
            TextXAlignment = Enum.TextXAlignment.Center
        };
        local TextLabel = Instance.new("TextLabel");

        for i, v in v49 do
            TextLabel[i] = v;
        end;

        if Frame4 then
            TextLabel.Parent = Frame4;
        end;

        TextLabel.Name = "Caption";
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.ZIndex = 5;
    end;

    if p33 > 1 then
        local math_floor_ret = math.floor(p35.Y * 0.12);
        local math_clamp_ret = math.clamp(math_floor_ret, 11, 16);
        local v50 = "x" .. tostring(p33);
        local v51 = {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 1,
            Text = v50,
            TextSize = math_clamp_ret,
            FontFace = Font_new_ret2 or Font_new_ret,
            TextColor3 = Color3_fromRGB_ret12 or Color3_fromRGB_ret4,
            TextXAlignment = Enum.TextXAlignment.Center
        };
        local TextLabel = Instance.new("TextLabel");

        for i, v in v51 do
            TextLabel[i] = v;
        end;

        if Frame then
            TextLabel.Parent = Frame;
        end;

        TextLabel.Name = "CountShadow";
        TextLabel.AnchorPoint = Vector2.new(1, 0);
        TextLabel.Position = UDim2.new(1, -4, 0, 8);
        TextLabel.Size = UDim2.fromOffset(44, math_clamp_ret + 4);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextTransparency = 0.14;
        TextLabel.ZIndex = 3;
        local v52 = {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 1,
            Text = v50,
            TextSize = math_clamp_ret,
            FontFace = Font_new_ret2 or Font_new_ret,
            TextColor3 = Color3_fromRGB_ret4 or Color3_fromRGB_ret4,
            TextXAlignment = Enum.TextXAlignment.Center
        };
        local TextLabel2 = Instance.new("TextLabel");

        for i, v in v52 do
            TextLabel2[i] = v;
        end;

        if Frame then
            TextLabel2.Parent = Frame;
        end;

        TextLabel2.Name = "Count";
        TextLabel2.AnchorPoint = Vector2.new(1, 0);
        TextLabel2.Position = UDim2.new(1, -5, 0, 7);
        TextLabel2.Size = UDim2.fromOffset(44, math_clamp_ret + 4);
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel2.ZIndex = 4;
    end;

    if p36 then
        local math_floor_ret = math.floor(p35.Y * 0.105);
        local math_clamp_ret = math.clamp(math_floor_ret, 10, 14);
        local math_floor_ret2 = math.floor(p35.Y * 0.26);
        local math_max_ret = math.max(22, math_floor_ret2);
        local v53 = ItemAtlas[p32];
        local v54;

        if v53 then
            v54 = string.gsub(v53.name, "`.", "");
        else
            v54 = "Item " .. tostring(p32);
        end;

        local v55 = {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 1,
            Text = v54,
            TextSize = math_clamp_ret,
            FontFace = Font_new_ret2 or Font_new_ret,
            TextColor3 = Color3_fromRGB_ret4 or Color3_fromRGB_ret4,
            TextXAlignment = Enum.TextXAlignment.Center
        };
        local TextLabel = Instance.new("TextLabel");

        for i, v in v55 do
            TextLabel[i] = v;
        end;

        if Frame then
            TextLabel.Parent = Frame;
        end;

        TextLabel.Name = "ItemName";
        TextLabel.AnchorPoint = Vector2.new(0.5, 1);
        TextLabel.Position = UDim2.new(0.5, 0, 1, -4);
        TextLabel.Size = UDim2.new(1, -8, 0, math_max_ret);
        TextLabel.TextWrapped = true;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.ZIndex = 3;
    end;

    return Frame;
end;

for i, v in v16 do
    ScreenGui[i] = v;
end;

if PlayerGui then
    ScreenGui.Parent = PlayerGui;
end;

ScreenGui:SetAttribute("TransientModal", true);
local v56 = {
    Name = "Backdrop",
    Text = "",
    AutoButtonColor = false,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    ZIndex = 1,
    BackgroundColor3 = Color3.new(0, 0, 0),
    Size = UDim2.fromScale(1, 1)
};
local TextButton = Instance.new("TextButton");

for i, v in v56 do
    TextButton[i] = v;
end;

if ScreenGui then
    TextButton.Parent = ScreenGui;
end;

local v57 = {
    Name = "Panel",
    Active = true,
    BackgroundTransparency = 1,
    ZIndex = 2,
    Image = AssetImages.Get("gui_box.png"),
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(8, 8, 21, 21),
    ResampleMode = Enum.ResamplerMode.Pixelated,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(920, 600)
};
local ImageLabel = Instance.new("ImageLabel");

for i, v in v57 do
    ImageLabel[i] = v;
end;

if ScreenGui then
    ImageLabel.Parent = ScreenGui;
end;

local v58 = {
    Name = "Fill",
    BackgroundTransparency = 0.42,
    BorderSizePixel = 0,
    ZIndex = 1,
    BackgroundColor3 = Color3_fromRGB_ret,
    Position = UDim2.fromOffset(4, 4),
    Size = UDim2.new(1, -9, 1, -9)
};
local Frame = Instance.new("Frame");

for i, v in v58 do
    Frame[i] = v;
end;

if ImageLabel then
    Frame.Parent = ImageLabel;
end;

local UIScale = Instance.new("UIScale");

for i, v in {
    Scale = 1
} do
    UIScale[i] = v;
end;

if ImageLabel then
    UIScale.Parent = ImageLabel;
end;

local v59 = {
    BackgroundTransparency = 1,
    Text = "Unlock Container",
    TextSize = 34,
    TextStrokeTransparency = 1,
    FontFace = Font_new_ret,
    TextColor3 = Color3_fromRGB_ret6 or Color3_fromRGB_ret4,
    TextXAlignment = Enum.TextXAlignment.Center
};
local TextLabel = Instance.new("TextLabel");

for i, v in v59 do
    TextLabel[i] = v;
end;

if ImageLabel then
    TextLabel.Parent = ImageLabel;
end;

TextLabel.Name = "TitleShadow";
TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel.TextTransparency = 0.55;
TextLabel.ZIndex = 2;
local v60 = {
    BackgroundTransparency = 1,
    Text = "Unlock Container",
    TextSize = 34,
    TextStrokeTransparency = 1,
    FontFace = Font_new_ret,
    TextColor3 = Color3_fromRGB_ret4,
    TextXAlignment = Enum.TextXAlignment.Center
};
local TextLabel2 = Instance.new("TextLabel");

for i, v in v60 do
    TextLabel2[i] = v;
end;

if ImageLabel then
    TextLabel2.Parent = ImageLabel;
end;

TextLabel2.Name = "Title";
TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel2.ZIndex = 3;
local v61 = {
    BackgroundTransparency = 1,
    Text = "",
    TextSize = 18,
    TextStrokeTransparency = 1,
    FontFace = Font_new_ret2 or Font_new_ret,
    TextColor3 = Color3_fromRGB_ret5 or Color3_fromRGB_ret4,
    TextXAlignment = Enum.TextXAlignment.Center
};
local TextLabel3 = Instance.new("TextLabel");

for i, v in v61 do
    TextLabel3[i] = v;
end;

if ImageLabel then
    TextLabel3.Parent = ImageLabel;
end;

TextLabel3.Name = "Subtitle";
TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel3.ZIndex = 3;
local v62 = {
    BackgroundTransparency = 1,
    Text = "",
    TextSize = 14,
    TextStrokeTransparency = 1,
    FontFace = Font_new_ret2 or Font_new_ret,
    TextColor3 = Color3_fromRGB_ret5 or Color3_fromRGB_ret4,
    TextXAlignment = Enum.TextXAlignment.Center
};
local TextLabel4 = Instance.new("TextLabel");

for i, v in v62 do
    TextLabel4[i] = v;
end;

if ImageLabel then
    TextLabel4.Parent = ImageLabel;
end;

TextLabel4.Name = "OwnedLabel";
TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel4.ZIndex = 3;
local v63 = {
    Name = "Close",
    BackgroundTransparency = 1,
    ZIndex = 5,
    Image = AssetImages.Get("cross.png"),
    ImageRectSize = Vector2.new(46, 44),
    ResampleMode = Enum.ResamplerMode.Pixelated,
    Position = UDim2.new(1, -34, 0, -11),
    Size = UDim2.fromOffset(44, 44)
};
local ImageButton = Instance.new("ImageButton");

for i, v in v63 do
    ImageButton[i] = v;
end;

if ImageLabel then
    ImageButton.Parent = ImageLabel;
end;

local Frame2 = Instance.new("Frame");

for i, v in {
    Name = "Stage",
    BackgroundTransparency = 1,
    ZIndex = 2
} do
    Frame2[i] = v;
end;

if ImageLabel then
    Frame2.Parent = ImageLabel;
end;

local v64 = {
    Name = "BoxView",
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1)
};
local Frame3 = Instance.new("Frame");

for i, v in v64 do
    Frame3[i] = v;
end;

if Frame2 then
    Frame3.Parent = Frame2;
end;

local v65 = {
    Name = "BoxGlow",
    BackgroundTransparency = 0.86,
    BorderSizePixel = 0,
    Rotation = 45,
    BackgroundColor3 = Color3.new(1, 1, 1),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(180, 180)
};
local Frame4 = Instance.new("Frame");

for i, v in v65 do
    Frame4[i] = v;
end;

if Frame3 then
    Frame4.Parent = Frame3;
end;

local v66 = {
    Name = "BoxIcon",
    BackgroundTransparency = 1,
    ZIndex = 2,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(160, 160)
};
local Frame5 = Instance.new("Frame");

for i, v in v66 do
    Frame5[i] = v;
end;

if Frame3 then
    Frame5.Parent = Frame3;
end;

local v67 = {
    Name = "ReelsView",
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    Visible = false,
    Size = UDim2.fromScale(1, 1)
};
local Frame6 = Instance.new("Frame");

for i, v in v67 do
    Frame6[i] = v;
end;

if Frame2 then
    Frame6.Parent = Frame2;
end;

local v68 = {
    BackgroundTransparency = 1,
    Text = "Contains one of the following:",
    TextSize = 15,
    TextStrokeTransparency = 1,
    FontFace = Font_new_ret2 or Font_new_ret,
    TextColor3 = Color3_fromRGB_ret5 or Color3_fromRGB_ret4,
    TextXAlignment = Enum.TextXAlignment.Center
};
local TextLabel5 = Instance.new("TextLabel");

for i, v in v68 do
    TextLabel5[i] = v;
end;

if ImageLabel then
    TextLabel5.Parent = ImageLabel;
end;

TextLabel5.Name = "ContentsLabel";
TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel5.ZIndex = 2;
local v69 = {
    Name = "Contents",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ScrollBarThickness = 5,
    ZIndex = 2,
    ScrollBarImageColor3 = Color3_fromRGB_ret7,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y
};
local ScrollingFrame = Instance.new("ScrollingFrame");

for i, v in v69 do
    ScrollingFrame[i] = v;
end;

if ImageLabel then
    ScrollingFrame.Parent = ImageLabel;
end;

local v70 = {
    PaddingTop = UDim.new(0, 2),
    PaddingBottom = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 6)
};
local UIPadding = Instance.new("UIPadding");

for i, v in v70 do
    UIPadding[i] = v;
end;

if ScrollingFrame then
    UIPadding.Parent = ScrollingFrame;
end;

local v71 = {
    CellSize = UDim2.fromOffset(98, 104),
    CellPadding = UDim2.fromOffset(8, 8),
    SortOrder = Enum.SortOrder.LayoutOrder
};
local UIGridLayout = Instance.new("UIGridLayout");

for i, v in v71 do
    UIGridLayout[i] = v;
end;

if ScrollingFrame then
    UIGridLayout.Parent = ScrollingFrame;
end;

local v72 = {
    Name = "IdleBar",
    BackgroundTransparency = 1,
    ZIndex = 3,
    AnchorPoint = Vector2.new(0.5, 1)
};
local Frame7 = Instance.new("Frame");

for i, v in v72 do
    Frame7[i] = v;
end;

if ImageLabel then
    Frame7.Parent = ImageLabel;
end;

local Frame8 = Instance.new("Frame");

for i, v in {
    Name = "CountRow",
    BackgroundTransparency = 1
} do
    Frame8[i] = v;
end;

if Frame7 then
    Frame8.Parent = Frame7;
end;

local v73 = {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 8),
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder
};
local UIListLayout = Instance.new("UIListLayout");

for i, v in v73 do
    UIListLayout[i] = v;
end;

if Frame8 then
    UIListLayout.Parent = Frame8;
end;

local u74 = {};

for i, v in v17 do
    local v75 = dialogButton(Frame8, "Count" .. tostring(v), tostring(v), ButtonColors.Secondary, UDim2.fromOffset(48, 44), 20);
    v75.LayoutOrder = i;
    u74[v] = v75;
end;

local u76 = dialogButton(Frame7, "Open", "Open Case", ButtonColors.Primary, UDim2.fromOffset(250, 44), 20);
local v77 = {
    Name = "SkipBar",
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 3,
    AnchorPoint = Vector2.new(0.5, 1)
};
local Frame9 = Instance.new("Frame");

for i, v in v77 do
    Frame9[i] = v;
end;

if ImageLabel then
    Frame9.Parent = ImageLabel;
end;

local u78 = dialogButton(Frame9, "Skip", "Skip", ButtonColors.Secondary, UDim2.fromOffset(200, 44), 20);
u78.AnchorPoint = Vector2.new(0.5, 0.5);
u78.Position = UDim2.fromScale(0.5, 0.5);
u78.Visible = false;
local v79 = {
    Name = "Reveal",
    Active = true,
    BackgroundTransparency = 0.22,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 10,
    BackgroundColor3 = Color3.fromRGB(4, 16, 24),
    Position = UDim2.fromOffset(4, 4),
    Size = UDim2.new(1, -9, 1, -9)
};
local Frame10 = Instance.new("Frame");

for i, v in v79 do
    Frame10[i] = v;
end;

if ImageLabel then
    Frame10.Parent = ImageLabel;
end;

local v80 = {
    Name = "Card",
    Active = true,
    BackgroundTransparency = 1,
    ZIndex = 11,
    Image = AssetImages.Get("gui_box.png"),
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(8, 8, 21, 21),
    ResampleMode = Enum.ResamplerMode.Pixelated,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(640, 410)
};
local ImageLabel2 = Instance.new("ImageLabel");

for i, v in v80 do
    ImageLabel2[i] = v;
end;

if Frame10 then
    ImageLabel2.Parent = Frame10;
end;

local v81 = {
    Name = "CardFill",
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 1,
    BackgroundColor3 = u2.common,
    Position = UDim2.fromOffset(4, 4),
    Size = UDim2.new(1, -9, 1, -9)
};
local Frame11 = Instance.new("Frame");

for i, v in v81 do
    Frame11[i] = v;
end;

if ImageLabel2 then
    Frame11.Parent = ImageLabel2;
end;

local UIGradient = Instance.new("UIGradient");

for i, v in {
    Rotation = 90
} do
    UIGradient[i] = v;
end;

if Frame11 then
    UIGradient.Parent = Frame11;
end;

local v82 = {
    Name = "AccentBar",
    BorderSizePixel = 0,
    ZIndex = 2,
    BackgroundColor3 = u1.common,
    Size = UDim2.new(1, 0, 0, 4)
};
local Frame12 = Instance.new("Frame");

for i, v in v82 do
    Frame12[i] = v;
end;

if Frame11 then
    Frame12.Parent = Frame11;
end;

local v83 = {
    BackgroundTransparency = 1,
    Text = "NEW ITEM",
    TextSize = 30,
    TextStrokeTransparency = 1,
    FontFace = Font_new_ret,
    TextColor3 = Color3_fromRGB_ret4,
    TextXAlignment = Enum.TextXAlignment.Center
};
local TextLabel6 = Instance.new("TextLabel");

for i, v in v83 do
    TextLabel6[i] = v;
end;

if ImageLabel2 then
    TextLabel6.Parent = ImageLabel2;
end;

TextLabel6.Name = "RevealTitle";
TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel6.ZIndex = 3;
local v84 = {
    Name = "RevealItems",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ScrollBarThickness = 5,
    ZIndex = 3,
    ScrollBarImageColor3 = Color3_fromRGB_ret7,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y
};
local ScrollingFrame2 = Instance.new("ScrollingFrame");

for i, v in v84 do
    ScrollingFrame2[i] = v;
end;

if ImageLabel2 then
    ScrollingFrame2.Parent = ImageLabel2;
end;

local v85 = {
    PaddingTop = UDim.new(0, 2),
    PaddingBottom = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 6)
};
local UIPadding2 = Instance.new("UIPadding");

for i, v in v85 do
    UIPadding2[i] = v;
end;

if ScrollingFrame2 then
    UIPadding2.Parent = ScrollingFrame2;
end;

local v86 = {
    CellSize = UDim2.fromOffset(150, 160),
    CellPadding = UDim2.fromOffset(8, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    VerticalAlignment = Enum.VerticalAlignment.Center
};
local UIGridLayout2 = Instance.new("UIGridLayout");

for i, v in v86 do
    UIGridLayout2[i] = v;
end;

if ScrollingFrame2 then
    UIGridLayout2.Parent = ScrollingFrame2;
end;

local v87 = {
    BackgroundTransparency = 1,
    Text = "",
    TextSize = 20,
    TextStrokeTransparency = 1,
    FontFace = Font_new_ret2 or Font_new_ret,
    TextColor3 = Color3_fromRGB_ret4,
    TextXAlignment = Enum.TextXAlignment.Center
};
local TextLabel7 = Instance.new("TextLabel");

for i, v in v87 do
    TextLabel7[i] = v;
end;

if ImageLabel2 then
    TextLabel7.Parent = ImageLabel2;
end;

TextLabel7.Name = "RevealName";
TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel7.ZIndex = 3;
local Frame13 = Instance.new("Frame");

for i, v in {
    Name = "Actions",
    BackgroundTransparency = 1,
    ZIndex = 3
} do
    Frame13[i] = v;
end;

if ImageLabel2 then
    Frame13.Parent = ImageLabel2;
end;

local u88 = dialogButton(Frame13, "Continue", "Continue", ButtonColors.Secondary, UDim2.fromOffset(144, 44), 17);
local u89 = dialogButton(Frame13, "OpenAgain", "Open Again", ButtonColors.Primary, UDim2.fromOffset(162, 44), 16);
local u90 = nil;
local u91 = 1;
local u92 = false;
local u93 = false;
local u94 = false;
local u95 = 0;
local u96 = 0;
local u97 = true;
local u98 = nil;
local u99 = nil;
local u100 = nil;
local u101 = nil;
local u102 = 920;
local u103 = 600;
local Vector2_new_ret = Vector2.new(880, 275);
local u104 = "";

local function getViewport() -- Line: 630
    -- upvalues: ScreenGui (copy), GuiService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v105;

    if workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X > 0 and workspace_CurrentCamera.ViewportSize.Y > 0) then
        v105 = workspace_CurrentCamera.ViewportSize;
    elseif ScreenGui.AbsoluteSize.X > 0 and ScreenGui.AbsoluteSize.Y > 0 then
        v105 = ScreenGui.AbsoluteSize;
    else
        v105 = Vector2.new(1280, 720);
    end;

    local Y = GuiService:GetGuiInset().Y;
    local math_floor_ret = math.floor(Y);

    return v105, math.max(0, math_floor_ret);
end;

local function computeRevealCardSize() -- Line: 640
    -- upvalues: u102 (ref), u103 (ref)
    if u102 < 540 then
        return Vector2.new(math.clamp(u102 - 24, 296, 640), (math.clamp(u103 - 36, 268, 440)));
    end;

    if u103 < 440 then
        return Vector2.new(math.clamp(u102 - 36, 480, 680), (math.clamp(u103 - 20, 268, 380)));
    end;

    return Vector2.new(math.min(640, u102 - 40), (math.min(410, u103 - 40)));
end;

local function computeRevealCell(p106, p107: number) -- Line: 659
    local v108 = p106.X < 460;
    local v109 = p106.X - (v108 and 16 or 22) * 2 - 8;
    local math_max_ret = math.max(100, p106.Y - ((v108 and 28 or (p106.Y < 320 and 28 or 36)) + 14 + 6) - (v108 and 96 or 68));

    if p107 <= 1 then
        if v108 then
            local math_min_ret = math.min(v109 - 24, math_max_ret - 16);
            local math_clamp_ret = math.clamp(math_min_ret, 140, 200);

            return Vector2.new(math_clamp_ret, (math.min(math_max_ret - 8, math_clamp_ret + 14))), math_max_ret;
        end;

        if p106.Y >= 320 then
            return Vector2.new(220, (math.min(236, math_max_ret - 12))), math_max_ret;
        end;

        local math_clamp_ret = math.clamp(math_max_ret - 10, 120, 158);

        return Vector2.new(math_clamp_ret, math_clamp_ret), math_max_ret;
    end;

    if v108 then
        local v110 = p107 <= 4 and 2 or 3;
        local math_floor_ret = math.floor((v109 - (v110 - 1) * 8) / v110);
        local v111;

        if v110 == 2 then
            local math_floor_ret2 = math.floor((math_max_ret - 8) / 2);
            v111 = math.min(136, math_floor_ret2);
        else
            v111 = 108;
        end;

        return Vector2.new(math.max(84, math_floor_ret), (math.max(96, v111))), math_max_ret;
    end;

    if p106.Y < 320 then
        local math_min_ret = math.min(p107, 5);
        local math_floor_ret = math.floor((v109 - (math_min_ret - 1) * 8) / math_min_ret);
        local math_clamp_ret = math.clamp(math_floor_ret, 98, 136);
        local v112 = p107 > 5 and 112 or math.min(148, math_max_ret - 8);

        return Vector2.new(math_clamp_ret, (math.max(96, v112))), math_max_ret;
    end;

    if p107 <= 3 then
        local math_floor_ret = math.floor((v109 - (p107 - 1) * 8) / p107);
        local math_min_ret = math.min(168, math_floor_ret);

        return Vector2.new(math_min_ret, (math.min(186, math_max_ret - 12))), math_max_ret;
    end;

    if p107 > 6 then
        local math_floor_ret = math.floor((v109 - 32) / 5);
        local math_floor_ret2 = math.floor((math_max_ret - 8) / 2);
        local math_min_ret = math.min(124, math_floor_ret2);

        return Vector2.new(math.max(96, math_floor_ret), (math.max(106, math_min_ret))), math_max_ret;
    end;

    local math_floor_ret = math.floor((v109 - 16) / 3);
    local math_min_ret = math.min(156, math_floor_ret);
    local math_floor_ret2 = math.floor((math_max_ret - 8) / 2);
    local math_min_ret2 = math.min(134, math_floor_ret2);

    return Vector2.new(math_min_ret, (math.max(106, math_min_ret2))), math_max_ret;
end;

local function layoutReveal(p113: boolean) -- Line: 709
    -- upvalues: u99 (ref), computeRevealCardSize (copy), TextLabel6 (copy), u90 (ref), u89 (copy), u91 (ref), setCaption (copy), Frame13 (copy), u88 (copy), setButtonTextSize (copy), TextLabel7 (copy), computeRevealCell (copy), ScrollingFrame2 (copy), UIGridLayout2 (copy), u100 (ref), GuiService (copy), ImageLabel2 (copy), TweenService (copy)
    local v114 = u99;

    if not v114 or #v114 == 0 then
        return;
    end;

    local v115 = computeRevealCardSize();
    local v116 = v115.X < 460;
    local v117 = v116 and 16 or 22;
    local v118 = v115.X - v117 * 2;
    local v119 = v116 and 28 or (v115.Y < 320 and 28 or 36);
    TextLabel6.TextSize = v116 and 22 or (v115.Y < 320 and 22 or 30);
    TextLabel6.Position = UDim2.fromOffset(v117, 14);
    TextLabel6.Size = UDim2.fromOffset(v118, v119);
    local v120 = u90;
    local v121;

    if v120 == nil then
        v121 = false;
    else
        v121 = v120.owned > 0;
    end;

    u89.Visible = v121;

    if v121 and v120 then
        local math_min_ret = math.min(v120.owned, v120.max);
        local math_max_ret = math.max(1, math_min_ret);
        local math_clamp_ret = math.clamp(u91, 1, math_max_ret);
        setCaption(u89, math_clamp_ret <= 1 and "Open Again" or "Open " .. tostring(math_clamp_ret) .. "x Again");
    end;

    if v116 then
        Frame13.AnchorPoint = Vector2.new(0.5, 1);
        Frame13.Position = UDim2.new(0.5, 0, 1, -16);
        Frame13.Size = UDim2.fromOffset(v118, 44);

        if v121 then
            local math_floor_ret = math.floor((v118 - 10) / 2);
            u88.AnchorPoint = Vector2.new(0, 0);
            u88.Position = UDim2.fromOffset(0, 0);
            u88.Size = UDim2.fromOffset(math_floor_ret, 44);
            setButtonTextSize(u88, 16);
            u89.AnchorPoint = Vector2.new(1, 0);
            u89.Position = UDim2.new(1, 0, 0, 0);
            u89.Size = UDim2.fromOffset(v118 - math_floor_ret - 10, 44);
            setButtonTextSize(u89, 15);
        else
            u88.AnchorPoint = Vector2.new(0.5, 0);
            u88.Position = UDim2.fromScale(0.5, 0);
            u88.Size = UDim2.fromOffset(math.min(188, v118), 44);
            setButtonTextSize(u88, 17);
        end;

        TextLabel7.AnchorPoint = Vector2.new(0.5, 1);
        TextLabel7.Position = UDim2.new(0.5, 0, 1, -66);
        TextLabel7.Size = UDim2.fromOffset(v118, 24);
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel7.TextSize = 16;
    else
        local v122 = v121 and 314 or 142;
        Frame13.AnchorPoint = Vector2.new(1, 1);
        Frame13.Position = UDim2.new(1, -v117, 1, -16);
        Frame13.Size = UDim2.fromOffset(v122, 44);
        u88.AnchorPoint = Vector2.new(0, 0);
        u88.Position = UDim2.fromOffset(0, 0);
        u88.Size = UDim2.fromOffset(142, 44);
        setButtonTextSize(u88, 17);

        if v121 then
            u89.AnchorPoint = Vector2.new(1, 0);
            u89.Position = UDim2.new(1, 0, 0, 0);
            u89.Size = UDim2.fromOffset(162, 44);
            setButtonTextSize(u89, 16);
        end;

        TextLabel7.AnchorPoint = Vector2.new(0, 1);
        TextLabel7.Position = UDim2.new(0, v117, 1, -24);
        TextLabel7.Size = UDim2.fromOffset(math.max(120, v118 - v122 - 14), 28);
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextSize = v115.Y < 320 and 17 or 20;
    end;

    local v123, v124 = computeRevealCell(v115, #v114);
    ScrollingFrame2.Position = UDim2.fromOffset(v117, v119 + 14 + 6);
    ScrollingFrame2.Size = UDim2.fromOffset(v118, v124);
    UIGridLayout2.CellSize = UDim2.fromOffset(v123.X, v123.Y);
    local math_floor_ret = math.floor((v118 - 8 + 8) / (v123.X + 8));
    local math_max_ret = math.max(1, math_floor_ret);
    local math_ceil_ret = math.ceil(#v114 / math_max_ret);
    local v125 = math_ceil_ret * v123.Y + math.max(0, math_ceil_ret - 1) * 8 + 6;
    local v126;

    if v124 < v125 then
        v126 = Enum.VerticalAlignment.Top;
    else
        v126 = Enum.VerticalAlignment.Center;
    end;

    UIGridLayout2.VerticalAlignment = v126;
    ScrollingFrame2.CanvasPosition = Vector2.zero;

    if u100 then
        u100:Cancel();
        u100 = nil;
    end;

    if not p113 or GuiService.ReducedMotionEnabled then
        ImageLabel2.Size = UDim2.fromOffset(v115.X, v115.Y);

        return;
    end;

    ImageLabel2.Size = UDim2.fromOffset(math.max(240, v115.X - 48), (math.max(220, v115.Y - 32)));
    local v127 = TweenService:Create(ImageLabel2, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(v115.X, v115.Y)
    });
    u100 = v127;
    v127:Play();
end;

local function layout(p128: boolean?) -- Line: 818
    -- upvalues: getViewport (copy), u93 (ref), Frame6 (copy), u104 (ref), DialogMotion (copy), ImageLabel (copy), layout (copy), u102 (ref), u103 (ref), UIScale (copy), ImageButton (copy), TextLabel2 (copy), TextLabel (copy), TextLabel3 (copy), Frame9 (copy), u78 (copy), setButtonTextSize (copy), Frame7 (copy), UIListLayout (copy), Frame8 (copy), u74 (copy), u76 (copy), TextLabel4 (copy), Frame2 (copy), Vector2_new_ret (ref), Frame5 (copy), Frame4 (copy), TextLabel5 (copy), ScrollingFrame (copy), UIGridLayout (copy), Frame10 (copy), layoutReveal (copy)
    local v129, v130 = getViewport();
    local v131 = u93 or Frame6.Visible;
    local string_format_ret = string.format("%dx%d:%d:%s", math.floor(v129.X), math.floor(v129.Y), v130, (tostring(v131)));

    if not p128 and string_format_ret == u104 then
        return;
    end;

    if DialogMotion.DeferLayout(ImageLabel, function() -- Line: 823
        -- upvalues: layout (ref)
        layout(true);
    end) then
        return;
    end;

    u104 = string_format_ret;

    if v129.X < 700 and true or v129.Y < 460 then
        local math_floor_ret = math.floor(v129.X - 20);
        u102 = math.clamp(math_floor_ret, 320, 900);
        local math_floor_ret2 = math.floor(v129.Y - v130 - 20);
        u103 = math.clamp(math_floor_ret2, 300, 580);
        UIScale.Scale = 1;
    elseif v129.X >= 944 and v129.Y - v130 >= 624 then
        u102 = 920;
        u103 = 600;
        UIScale.Scale = 1;
    else
        local math_floor_ret = math.floor(v129.X - 24);
        u102 = math.clamp(math_floor_ret, 660, 920);
        local math_floor_ret2 = math.floor(v129.Y - v130 - 24);
        u103 = math.clamp(math_floor_ret2, 420, 600);
        UIScale.Scale = 1;
    end;

    if v129.X < u102 + 8 or v129.Y < u103 + 8 then
        UIScale.Scale = math.min(1, (v129.X - 8) / u102, (v129.Y - 8) / u103);
    end;

    ImageLabel.Size = UDim2.fromOffset(u102, u103);
    local v132 = u103 * UIScale.Scale;
    local v133 = v130 + math.max(0, (v129.Y - v130 - v132) * 0.5);
    local math_floor_ret = math.floor(v133);
    local math_floor_ret2 = math.floor(v129.Y - v132 - 6);
    local math_max_ret = math.max(6, math_floor_ret2);
    local v134 = math.clamp(math_floor_ret, 6, math_max_ret) + v132 * 0.5 - v129.Y * 0.5;
    local math_round_ret = math.round(v134);
    ImageLabel.Position = UDim2.new(0.5, 0, 0.5, math_round_ret);
    local v135 = u102 < 540;
    local v136 = not v135 and u103 < 440;

    if v135 then
        local v137 = u102 - 28;
        ImageButton.Position = UDim2.new(1, -50, 0, 8);
        ImageButton.Size = UDim2.fromOffset(44, 44);
        TextLabel2.TextSize = 22;
        TextLabel2.Position = UDim2.fromOffset(14, 10);
        TextLabel2.Size = UDim2.fromOffset(u102 - 72, 26);
        TextLabel.TextSize = 22;
        TextLabel.Position = UDim2.fromOffset(15, 11);
        TextLabel.Size = TextLabel2.Size;
        TextLabel3.TextSize = 14;
        TextLabel3.Position = UDim2.fromOffset(14, 36);
        TextLabel3.Size = UDim2.fromOffset(u102 - 72, 18);
        Frame9.Position = UDim2.new(0.5, 0, 1, -14);
        Frame9.Size = UDim2.fromOffset(v137, 44);
        u78.Size = UDim2.fromOffset(math.min(200, v137), 44);
        setButtonTextSize(u78, 18);
        Frame7.Position = UDim2.new(0.5, 0, 1, -14);
        Frame7.Size = UDim2.fromOffset(v137, 94);
        local math_floor_ret3 = math.floor((v137 - 25) / 6);
        local math_clamp_ret = math.clamp(math_floor_ret3, 44, 52);
        UIListLayout.Padding = UDim.new(0, 5);
        Frame8.AnchorPoint = Vector2.new(0.5, 0);
        Frame8.Position = UDim2.fromScale(0.5, 0);
        Frame8.Size = UDim2.fromOffset(v137, 44);

        for _, v in u74 do
            v.Size = UDim2.fromOffset(math_clamp_ret, 44);
            setButtonTextSize(v, 18);
        end;

        u76.AnchorPoint = Vector2.new(0.5, 1);
        u76.Position = UDim2.new(0.5, 0, 1, 0);
        u76.Size = UDim2.fromOffset(v137, 44);
        setButtonTextSize(u76, 18);
        TextLabel4.AnchorPoint = Vector2.new(0.5, 1);
        TextLabel4.Position = UDim2.new(0.5, 0, 1, -112);
        TextLabel4.Size = UDim2.fromOffset(v137, 18);
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel4.TextSize = 13;

        if v131 then
            local math_max_ret2 = math.max(140, u103 - 58 - 14 - 44 - 8);
            Frame2.Position = UDim2.fromOffset(14, 58);
            Frame2.Size = UDim2.fromOffset(v137, math_max_ret2);
            Vector2_new_ret = Vector2.new(v137, math_max_ret2);
        else
            local v138 = u103 - 14 - 94 - 26;
            local v139 = math.max(150, v138 - 58) * 0.34;
            local math_floor_ret4 = math.floor(v139);
            local math_clamp_ret2 = math.clamp(math_floor_ret4, 84, 148);
            Frame2.Position = UDim2.fromOffset(14, 58);
            Frame2.Size = UDim2.fromOffset(v137, math_clamp_ret2);
            Vector2_new_ret = Vector2.new(v137, math_clamp_ret2);
            local math_clamp_ret3 = math.clamp(math_clamp_ret2 - 24, 60, 108);
            Frame5.Size = UDim2.fromOffset(math_clamp_ret3, math_clamp_ret3);
            local math_clamp_ret4 = math.clamp(math_clamp_ret2 - 16, 68, 118);
            Frame4.Size = UDim2.fromOffset(math_clamp_ret4, math_clamp_ret4);
            local v140 = math_clamp_ret2 + 58 + 4;
            TextLabel5.TextSize = 14;
            TextLabel5.Position = UDim2.fromOffset(14, v140);
            TextLabel5.Size = UDim2.fromOffset(v137, 18);
            local v141 = v140 + 20;
            local math_max_ret2 = math.max(76, v138 - v141);
            ScrollingFrame.Position = UDim2.fromOffset(14, v141);
            ScrollingFrame.Size = UDim2.fromOffset(v137, math_max_ret2);
            local v142 = v137 - 8;
            local math_floor_ret5 = math.floor((v142 + 8) / 106);
            local math_max_ret3 = math.max(2, math_floor_ret5);
            local math_floor_ret6 = math.floor((v142 - (math_max_ret3 - 1) * 8) / math_max_ret3);
            UIGridLayout.CellSize = UDim2.fromOffset(math.max(86, math_floor_ret6), 104);
        end;
    elseif v136 then
        local v143 = u102 - 28;
        ImageButton.Position = UDim2.new(1, -50, 0, 6);
        ImageButton.Size = UDim2.fromOffset(44, 44);
        local v144 = u102 - 72;
        local math_floor_ret3 = math.floor(v144 * 0.56);
        TextLabel2.TextSize = 20;
        TextLabel2.Position = UDim2.fromOffset(14, 7);
        TextLabel2.Size = UDim2.fromOffset(math_floor_ret3, 24);
        TextLabel.TextSize = 20;
        TextLabel.Position = UDim2.fromOffset(15, 8);
        TextLabel.Size = TextLabel2.Size;
        TextLabel3.TextSize = 13;
        TextLabel3.Position = UDim2.fromOffset(14, 30);
        TextLabel3.Size = UDim2.fromOffset(math_floor_ret3, 18);
        TextLabel4.AnchorPoint = Vector2.new(1, 0);
        TextLabel4.Position = UDim2.new(1, -58, 0, 14);
        TextLabel4.Size = UDim2.fromOffset(math.max(120, v144 - math_floor_ret3 - 10), 22);
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel4.TextSize = 13;
        Frame9.Position = UDim2.new(0.5, 0, 1, -12);
        Frame9.Size = UDim2.fromOffset(v143, 44);
        u78.Size = UDim2.fromOffset(180, 44);
        setButtonTextSize(u78, 18);
        Frame7.Position = UDim2.new(0.5, 0, 1, -12);
        Frame7.Size = UDim2.fromOffset(v143, 44);
        local v145 = v143 < 560 and 5 or 6;
        local v146 = v143 < 560 and 44 or 46;
        local v147 = v146 * 6 + v145 * 5;
        local math_clamp_ret = math.clamp(v143 - v147 - 10, 170, 224);
        local math_floor_ret4 = math.floor((v143 - (v147 + 10 + math_clamp_ret)) * 0.5);
        local math_max_ret2 = math.max(0, math_floor_ret4);
        UIListLayout.Padding = UDim.new(0, v145);
        Frame8.AnchorPoint = Vector2.new(0, 0);
        Frame8.Position = UDim2.fromOffset(math_max_ret2, 0);
        Frame8.Size = UDim2.fromOffset(v147, 44);

        for _, v in u74 do
            v.Size = UDim2.fromOffset(v146, 44);
            setButtonTextSize(v, 18);
        end;

        u76.AnchorPoint = Vector2.new(0, 0);
        u76.Position = UDim2.fromOffset(math_max_ret2 + v147 + 10, 0);
        u76.Size = UDim2.fromOffset(math_clamp_ret, 44);
        setButtonTextSize(u76, 18);
        local math_max_ret3 = math.max(140, u103 - 52 - 12 - 44 - 8);

        if v131 then
            Frame2.Position = UDim2.fromOffset(14, 52);
            Frame2.Size = UDim2.fromOffset(v143, math_max_ret3);
            Vector2_new_ret = Vector2.new(v143, math_max_ret3);
        else
            local math_floor_ret5 = math.floor(v143 * 0.22);
            local math_clamp_ret2 = math.clamp(math_floor_ret5, 130, 172);
            local v148 = math_clamp_ret2 + 14 + 10;
            local v149 = v143 - math_clamp_ret2 - 10;
            Frame2.Position = UDim2.fromOffset(14, 52);
            Frame2.Size = UDim2.fromOffset(math_clamp_ret2, math_max_ret3);
            Vector2_new_ret = Vector2.new(math_clamp_ret2, math_max_ret3);
            local math_min_ret = math.min(math_clamp_ret2 - 22, math_max_ret3 - 36);
            local math_clamp_ret3 = math.clamp(math_min_ret, 80, 120);
            Frame5.Size = UDim2.fromOffset(math_clamp_ret3, math_clamp_ret3);
            local math_min_ret2 = math.min(math_clamp_ret2 - 14, math_max_ret3 - 22);
            local math_clamp_ret4 = math.clamp(math_min_ret2, 88, 134);
            Frame4.Size = UDim2.fromOffset(math_clamp_ret4, math_clamp_ret4);
            TextLabel5.TextSize = 14;
            TextLabel5.Position = UDim2.fromOffset(v148, 52);
            TextLabel5.Size = UDim2.fromOffset(v149, 18);
            ScrollingFrame.Position = UDim2.fromOffset(v148, 72);
            ScrollingFrame.Size = UDim2.fromOffset(v149, (math.max(96, math_max_ret3 - 20)));
            local v150 = v149 - 8;
            local math_floor_ret6 = math.floor((v150 + 8) / 106);
            local math_max_ret4 = math.max(3, math_floor_ret6);
            local math_floor_ret7 = math.floor((v150 - (math_max_ret4 - 1) * 8) / math_max_ret4);
            UIGridLayout.CellSize = UDim2.fromOffset(math.max(90, math_floor_ret7), 98);
        end;
    else
        local v151 = u102 - 40;
        ImageButton.Position = UDim2.new(1, -34, 0, -11);
        ImageButton.Size = UDim2.fromOffset(44, 44);
        TextLabel2.TextSize = 34;
        TextLabel2.Position = UDim2.fromOffset(24, 14);
        TextLabel2.Size = UDim2.fromOffset(u102 - 84, 40);
        TextLabel.TextSize = 34;
        TextLabel.Position = UDim2.fromOffset(25, 15);
        TextLabel.Size = TextLabel2.Size;
        TextLabel3.TextSize = 18;
        TextLabel3.Position = UDim2.fromOffset(24, 54);
        TextLabel3.Size = UDim2.fromOffset(u102 - 48, 22);
        Frame9.Position = UDim2.new(0.5, 0, 1, -16);
        Frame9.Size = UDim2.fromOffset(v151, 44);
        u78.Size = UDim2.fromOffset(200, 44);
        setButtonTextSize(u78, 20);
        Frame7.Position = UDim2.new(0.5, 0, 1, -16);
        Frame7.Size = UDim2.fromOffset(v151, 44);
        local math_min_ret = math.min(250, v151 - 328 - 12);
        local math_floor_ret3 = math.floor((v151 - (math_min_ret + 340)) * 0.5);
        local math_max_ret2 = math.max(0, math_floor_ret3);
        UIListLayout.Padding = UDim.new(0, 8);
        Frame8.AnchorPoint = Vector2.new(0, 0);
        Frame8.Position = UDim2.fromOffset(math_max_ret2, 0);
        Frame8.Size = UDim2.fromOffset(328, 44);

        for _, v in u74 do
            v.Size = UDim2.fromOffset(48, 44);
            setButtonTextSize(v, 20);
        end;

        u76.AnchorPoint = Vector2.new(0, 0);
        u76.Position = UDim2.fromOffset(math_max_ret2 + 328 + 12, 0);
        u76.Size = UDim2.fromOffset(math_min_ret, 44);
        setButtonTextSize(u76, 20);
        TextLabel4.AnchorPoint = Vector2.new(0.5, 1);
        TextLabel4.Position = UDim2.new(0.5, 0, 1, -66);
        TextLabel4.Size = UDim2.fromOffset(math.min(520, v151), 18);
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel4.TextSize = 14;

        if v131 then
            local math_max_ret3 = math.max(220, u103 - 82 - 16 - 44 - 12);
            Frame2.Position = UDim2.fromOffset(20, 82);
            Frame2.Size = UDim2.fromOffset(v151, math_max_ret3);
            Vector2_new_ret = Vector2.new(v151, math_max_ret3);
        else
            local v152 = u103 - 16 - 44 - 28;
            local math_max_ret3 = math.max(240, v152 - 82);
            local math_floor_ret4 = math.floor(math_max_ret3 * 0.3);
            local v153 = math_max_ret3 - math.clamp(math_floor_ret4, 112, 134) - 28;
            local math_max_ret4 = math.max(110, v153);
            Frame2.Position = UDim2.fromOffset(20, 82);
            Frame2.Size = UDim2.fromOffset(v151, math_max_ret4);
            Vector2_new_ret = Vector2.new(v151, math_max_ret4);
            local math_clamp_ret = math.clamp(math_max_ret4 - 56, 100, 184);
            Frame5.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
            local math_clamp_ret2 = math.clamp(math_max_ret4 - 24, 120, 210);
            Frame4.Size = UDim2.fromOffset(math_clamp_ret2, math_clamp_ret2);
            local v154 = math_max_ret4 + 82 + 6;
            TextLabel5.TextSize = 15;
            TextLabel5.Position = UDim2.fromOffset(20, v154);
            TextLabel5.Size = UDim2.fromOffset(v151, 20);
            ScrollingFrame.Position = UDim2.fromOffset(20, v154 + 22);
            ScrollingFrame.Size = UDim2.fromOffset(v151, (math.max(108, v152 - (v154 + 22))));
            local v155 = v151 - 8;
            local math_floor_ret5 = math.floor((v155 + 8) / 106);
            local math_max_ret5 = math.max(5, math_floor_ret5);
            local math_floor_ret6 = math.floor((v155 - (math_max_ret5 - 1) * 8) / math_max_ret5);
            UIGridLayout.CellSize = UDim2.fromOffset(math.max(94, math_floor_ret6), 104);
        end;
    end;

    if Frame10.Visible then
        layoutReveal(false);
    end;
end;

local u156 = nil;

local function watchCamera() -- Line: 1131
    -- upvalues: u156 (ref), layout (copy)
    if u156 then
        u156:Disconnect();
        u156 = nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        u156 = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- Line: 1138
            -- upvalues: layout (ref)
            layout();
        end);
    end;

    layout();
end;

watchCamera();
local u157 = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera);
local u158 = ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1146
    -- upvalues: layout (copy)
    layout();
end);

local function refreshButtons() -- Line: 1154
    -- upvalues: u90 (ref), u74 (copy), u91 (ref), ButtonColors (copy), u92 (ref), setCaption (copy), u76 (copy), Frame7 (copy), u93 (ref), Frame9 (copy), u78 (copy), TextLabel4 (copy), ImageButton (copy), Frame10 (copy), ItemAtlas (copy)
    local v159 = u90;
    local v160 = not v159 and 0 or v159.owned;

    for i, v in u74 do
        local v161;

        if i <= v160 then
            v161 = v159 == nil and true or i <= v159.max;
        else
            v161 = false;
        end;

        local v162;

        if i == u91 then
            v162 = ButtonColors.Primary;
        elseif v161 then
            v162 = ButtonColors.Secondary;
        else
            v162 = ButtonColors.Disabled;
        end;

        v.ImageColor3 = v162;
    end;

    setCaption(u76, u92 and "Opening..." or (u91 <= 1 and "Open Case" or "Open " .. tostring(u91) .. " Cases"));
    local v163;

    if u92 or v160 < u91 then
        v163 = ButtonColors.Disabled;
    else
        v163 = ButtonColors.Primary;
    end;

    u76.ImageColor3 = v163;
    Frame7.Visible = not u93;
    Frame9.Visible = u93;
    u78.Visible = u93;
    TextLabel4.Visible = not u93;
    ImageButton.ImageTransparency = u92 and not Frame10.Visible and 0.6 or 0;

    if not v159 then
        TextLabel4.Text = "";

        return;
    end;

    local string_format = string.format;
    local itemId = v159.itemId;
    local v164 = ItemAtlas[itemId];
    local v165;

    if v164 then
        v165 = string.gsub(v164.name, "`.", "");
    else
        v165 = "Item " .. tostring(itemId);
    end;

    TextLabel4.Text = string_format("You have %d %s", v160, v165);
end;

local function showContents() -- Line: 1179
    -- upvalues: ScrollingFrame (copy), u90 (ref), itemCard (copy), u1 (copy), Color3_fromRGB_ret8 (copy), Font_new_ret (copy), Color3_fromRGB_ret4 (copy)
    for _, child in ScrollingFrame:GetChildren() do
        if child:IsA("Frame") then
            child:Destroy();
        end;
    end;

    ScrollingFrame.CanvasPosition = Vector2.zero;
    local v166 = u90;

    if not v166 then
        return;
    end;

    for i, v in v166.common do
        itemCard(ScrollingFrame, v.id, v.count, "common", Vector2.new(98, 104), true, v.bound == true).LayoutOrder = i;
    end;

    if #v166.rare > 0 then
        local v167 = {
            BorderSizePixel = 2,
            LayoutOrder = 9999,
            BackgroundColor3 = u1.rare,
            BorderColor3 = Color3_fromRGB_ret8,
            BorderMode = Enum.BorderMode.Inset
        };
        local v168 = ScrollingFrame;
        local Frame14 = Instance.new("Frame");

        for i, v in v167 do
            Frame14[i] = v;
        end;

        if v168 then
            Frame14.Parent = v168;
        end;

        local v169 = {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromRGB(255, 226, 120), Color3.fromRGB(204, 146, 28))
        };
        local UIGradient2 = Instance.new("UIGradient");

        for i, v in v169 do
            UIGradient2[i] = v;
        end;

        if Frame14 then
            UIGradient2.Parent = Frame14;
        end;

        local v170 = {
            BackgroundTransparency = 1,
            Text = "★",
            TextSize = 36,
            TextStrokeTransparency = 1,
            FontFace = Font_new_ret or Font_new_ret,
            TextColor3 = Color3.fromRGB(92, 58, 6) or Color3_fromRGB_ret4,
            TextXAlignment = Enum.TextXAlignment.Center
        };
        local TextLabel8 = Instance.new("TextLabel");

        for i, v in v170 do
            TextLabel8[i] = v;
        end;

        if Frame14 then
            TextLabel8.Parent = Frame14;
        end;

        TextLabel8.Position = UDim2.fromOffset(1, 2);
        TextLabel8.Size = UDim2.fromScale(1, 0.58);
        TextLabel8.TextTransparency = 0.45;
        TextLabel8.ZIndex = 1;
        local v171 = {
            BackgroundTransparency = 1,
            Text = "★",
            TextSize = 36,
            TextStrokeTransparency = 1,
            FontFace = Font_new_ret or Font_new_ret,
            TextColor3 = Color3.fromRGB(255, 250, 224) or Color3_fromRGB_ret4,
            TextXAlignment = Enum.TextXAlignment.Center
        };
        local TextLabel9 = Instance.new("TextLabel");

        for i, v in v171 do
            TextLabel9[i] = v;
        end;

        if Frame14 then
            TextLabel9.Parent = Frame14;
        end;

        TextLabel9.Size = UDim2.fromScale(1, 0.58);
        TextLabel9.ZIndex = 2;
        local v172 = {
            BackgroundTransparency = 1,
            Text = "Rare Special Item",
            TextSize = 11,
            TextStrokeTransparency = 1,
            FontFace = Font_new_ret or Font_new_ret,
            TextColor3 = Color3.fromRGB(42, 26, 0) or Color3_fromRGB_ret4,
            TextXAlignment = Enum.TextXAlignment.Center
        };
        local TextLabel10 = Instance.new("TextLabel");

        for i, v in v172 do
            TextLabel10[i] = v;
        end;

        if Frame14 then
            TextLabel10.Parent = Frame14;
        end;

        TextLabel10.Position = UDim2.new(0, 4, 0.58, 0);
        TextLabel10.Size = UDim2.new(1, -8, 0.38, 0);
        TextLabel10.TextWrapped = true;
        TextLabel10.ZIndex = 2;
    end;
end;

local function showBox() -- Line: 1221
    -- upvalues: Frame6 (copy), Frame3 (copy), TextLabel5 (copy), ScrollingFrame (copy), Frame5 (copy), u90 (ref), ItemAtlas (copy), ItemIcon (copy)
    Frame6.Visible = false;
    Frame3.Visible = true;
    TextLabel5.Visible = true;
    ScrollingFrame.Visible = true;

    for _, child in Frame5:GetChildren() do
        child:Destroy();
    end;

    local v173 = u90;

    if v173 then
        v173 = ItemAtlas[v173.itemId];
    end;

    if v173 then
        ItemIcon.Draw(Frame5, v173, UDim2.fromScale(1, 1), true);
    end;
end;

local function filler(p174: table) -- Line: 1237
    local math_random_ret = math.random();

    if #p174.rare > 0 and math_random_ret < math.max(p174.rareChance, 0.04) then
        return p174.rare[math.random(#p174.rare)], "rare";
    end;

    return p174.common[math.random(#p174.common)], "common";
end;

local function buildReels(p175: table) -- Line: 1245
    -- upvalues: Frame6 (copy), u90 (ref), Vector2_new_ret (ref), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret7 (copy), filler (copy), itemCard (copy), Color3_fromRGB_ret8 (copy), Font_new_ret (copy), Color3_fromRGB_ret4 (copy)
    for _, child in Frame6:GetChildren() do
        child:Destroy();
    end;

    local v176 = u90;
    local v177 = #p175;
    local math_max_ret = math.max(240, Vector2_new_ret.X);
    local math_max_ret2 = math.max(120, Vector2_new_ret.Y);
    local v178 = v177 > 5 and (math_max_ret2 < 230 and math_max_ret >= 640) and 3 or ((v177 > 5 or math_max_ret2 < 210 and v177 >= 3) and 2 or 1);
    local math_ceil_ret = math.ceil(v177 / v178);
    local v179 = math_ceil_ret >= 4 and 6 or 8;
    local v180 = v178 >= 3 and 8 or (math_max_ret < 420 and 8 or 12);
    local math_floor_ret = math.floor((math_max_ret2 - (math_ceil_ret - 1) * v179) / math_ceil_ret);
    local math_min_ret = math.min(148, math_floor_ret);
    local math_max_ret3 = math.max(38, math_min_ret);
    local math_floor_ret2 = math.floor((math_max_ret - (v178 - 1) * v180) / v178);
    local math_floor_ret3 = math.floor(math_max_ret3 * 1.08);
    local math_floor_ret4 = math.floor(math_floor_ret2 * 0.58);
    local math_max_ret4 = math.max(44, math_floor_ret4);
    local math_clamp_ret = math.clamp(math_floor_ret3, 40, math_max_ret4);
    local v181 = math_clamp_ret < 60 and 4 or 6;
    local math_floor_ret5 = math.floor((math_max_ret2 - (math_ceil_ret * math_max_ret3 + (math_ceil_ret - 1) * v179)) * 0.5);
    local math_max_ret5 = math.max(0, math_floor_ret5);
    local v182 = {};

    for i, v in p175 do
        local v183 = {
            BorderSizePixel = 2,
            ClipsDescendants = true,
            BackgroundColor3 = Color3_fromRGB_ret3,
            BorderColor3 = Color3_fromRGB_ret7,
            BorderMode = Enum.BorderMode.Inset,
            Position = UDim2.fromOffset((i - 1) % v178 * (math_floor_ret2 + v180), math_max_ret5 + (i - 1) // v178 * (math_max_ret3 + v179)),
            Size = UDim2.fromOffset(math_floor_ret2, math_max_ret3)
        };
        local v184 = Frame6;
        local Frame14 = Instance.new("Frame");
        local v185 = v;

        for i2, v2 in v183 do
            Frame14[i2] = v2;
        end;

        if v184 then
            Frame14.Parent = v184;
        end;

        local v186 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset((math_clamp_ret + v181) * 48, math_max_ret3)
        };
        local Frame15 = Instance.new("Frame");

        for i2, v2 in v186 do
            Frame15[i2] = v2;
        end;

        if Frame14 then
            Frame15.Parent = Frame14;
        end;

        local v187 = nil;

        for i2 = 1, 48 do
            local v188 = false;
            local v189, v190;

            if i2 == 42 then
                v189 = {
                    odds = 0,
                    id = v185.id,
                    count = v185.count
                };
                v190 = v185.rare and "rare" or "common";

                if v185.bound == true then
                    v188 = math_max_ret3 >= 76;
                else
                    v188 = false;
                end;
            else
                v189, v190 = filler(v176);
            end;

            local v191 = itemCard(Frame15, v189.id, v189.count, v190, Vector2.new(math_clamp_ret, math_max_ret3), math_max_ret3 >= 90, v188);
            v191.Position = UDim2.fromOffset((i2 - 1) * (math_clamp_ret + v181), 0);
            local v192;

            if i2 == 42 then
                v187 = v191;
                v192 = i2;
            else
                v192 = i2;
            end;
        end;

        for i2 = 0, 1 do
            local v193 = {
                BorderSizePixel = 0,
                ZIndex = 3,
                BackgroundColor3 = Color3_fromRGB_ret3,
                AnchorPoint = Vector2.new(i2, 0),
                Position = UDim2.fromScale(i2, 0),
                Size = UDim2.new(0.18, 0, 1, 0)
            };
            local Frame16 = Instance.new("Frame");

            for i3, v2 in v193 do
                Frame16[i3] = v2;
            end;

            if Frame14 then
                Frame16.Parent = Frame14;
            end;

            local v194 = {
                Rotation = i2 == 0 and 0 or 180,
                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
            };
            local UIGradient2 = Instance.new("UIGradient");

            for i3, v2 in v194 do
                UIGradient2[i3] = v2;
            end;

            if Frame16 then
                UIGradient2.Parent = Frame16;
            end;
        end;

        local v195 = {
            BorderSizePixel = 0,
            ZIndex = 4,
            BackgroundColor3 = Color3_fromRGB_ret8,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0),
            Size = UDim2.new(0, 2, 1, 0)
        };
        local Frame16 = Instance.new("Frame");

        for i2, v2 in v195 do
            Frame16[i2] = v2;
        end;

        if Frame14 then
            Frame16.Parent = Frame14;
        end;

        local v196 = {
            BackgroundTransparency = 1,
            Text = "▼",
            TextSize = 13,
            TextStrokeTransparency = 1,
            FontFace = Font_new_ret or Font_new_ret,
            TextColor3 = Color3_fromRGB_ret8 or Color3_fromRGB_ret4,
            TextXAlignment = Enum.TextXAlignment.Center
        };
        local TextLabel8 = Instance.new("TextLabel");

        for i2, v2 in v196 do
            TextLabel8[i2] = v2;
        end;

        if Frame14 then
            TextLabel8.Parent = Frame14;
        end;

        TextLabel8.AnchorPoint = Vector2.new(0.5, 0);
        TextLabel8.Position = UDim2.new(0.5, 0, 0, -2);
        TextLabel8.Size = UDim2.fromOffset(18, 13);
        TextLabel8.ZIndex = 4;
        local v197 = {
            lastIndex = 0,
            strip = Frame15,
            travel = (math_clamp_ret + v181) * 41 + math_clamp_ret / 2 + (math.random() - 0.5) * math_clamp_ret * 0.65 - math_floor_ret2 / 2,
            duration = (i - 1) * 0.12 + 6,
            cardWidth = math_clamp_ret + v181,
            winner = v187
        };
        table.insert(v182, v197);
    end;

    return v182;
end;

local function ease(p198: number) -- Line: 1356
    return 1 - (1 - p198) ^ 5;
end;

local function showResult(p199: table) -- Line: 1361
    -- upvalues: u99 (ref), ScrollingFrame2 (copy), computeRevealCardSize (copy), computeRevealCell (copy), itemCard (copy), Frame11 (copy), u2 (copy), UIGradient (copy), u3 (copy), Frame12 (copy), u1 (copy), TextLabel6 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret4 (copy), TextLabel7 (copy), ItemAtlas (copy), Frame10 (copy), refreshButtons (copy), layoutReveal (copy), GameAudio (copy)
    u99 = p199;

    for _, child in ScrollingFrame2:GetChildren() do
        if child:IsA("Frame") then
            child:Destroy();
        end;
    end;

    local v200 = #p199 == 1;
    local v201 = computeRevealCell(computeRevealCardSize(), #p199);
    local v202 = false;

    for i, v in p199 do
        v202 = v202 or v.rare == true;
        itemCard(ScrollingFrame2, v.id, v.count, v.rare and "rare" or "common", v201, not v200, v.bound == true).LayoutOrder = i;
    end;

    local v203 = v202 and "rare" or "common";
    Frame11.BackgroundColor3 = u2[v203];
    UIGradient.Color = ColorSequence.new(u2[v203], u3[v203]);
    Frame12.BackgroundColor3 = u1[v203];
    local v204;

    if v202 then
        v204 = Color3_fromRGB_ret11;
    else
        v204 = Color3_fromRGB_ret4;
    end;

    TextLabel6.TextColor3 = v204;
    TextLabel6.Text = v200 and "NEW ITEM" or "NEW ITEMS";

    if v200 then
        local v205 = p199[1];
        local v206 = v205.rare and "★ " or "";
        local id = v205.id;
        local v207 = ItemAtlas[id];
        local v208;

        if v207 then
            v208 = string.gsub(v207.name, "`.", "");
        else
            v208 = "Item " .. tostring(id);
        end;

        TextLabel7.Text = v206 .. v208 .. (v205.count <= 1 and "" or " x" .. tostring(v205.count));
    else
        TextLabel7.Text = string.format("%d items", #p199);
    end;

    Frame10.Visible = true;
    refreshButtons();
    layoutReveal(true);
    GameAudio.Play(v202 and "Achievement" or "SlotWin");
end;

local function stopSpinLoop() -- Line: 1411
    -- upvalues: u98 (ref)
    if u98 then
        u98:Disconnect();
        u98 = nil;
    end;
end;

local function snapReelsToTarget(p209: table) -- Line: 1418
    for _, v in p209 do
        if v.strip.Parent then
            v.strip.Position = UDim2.fromOffset(-v.travel, 0);
        end;
    end;
end;

local function highlightWinners(p210: table) -- Line: 1426
    -- upvalues: TweenService (copy), Color3_fromRGB_ret8 (copy)
    for _, v in p210 do
        local winner = v.winner;

        if winner.Parent then
            winner.BorderColor3 = Color3.new(1, 1, 1);
            TweenService:Create(winner, TweenInfo.new(0.5), {
                BorderColor3 = Color3_fromRGB_ret8
            }):Play();
            local v211 = {
                Name = "WinFlash",
                BackgroundTransparency = 0.55,
                BorderSizePixel = 0,
                ZIndex = 6,
                BackgroundColor3 = Color3.new(1, 1, 1),
                Size = UDim2.fromScale(1, 1)
            };
            local Frame14 = Instance.new("Frame");

            for i, v2 in v211 do
                Frame14[i] = v2;
            end;

            if winner then
                Frame14.Parent = winner;
            end;

            local v212 = TweenService:Create(Frame14, TweenInfo.new(0.5), {
                BackgroundTransparency = 1
            });
            v212.Completed:Once(function() -- Line: 1441
                -- upvalues: Frame14 (copy)
                if Frame14.Parent then
                    Frame14:Destroy();
                end;
            end);
            v212:Play();
        end;
    end;
end;

local function spin(u213: table) -- Line: 1451
    -- upvalues: DialogMotion (copy), ImageLabel (copy), u98 (ref), u96 (ref), u97 (ref), u93 (ref), Frame3 (copy), TextLabel5 (copy), ScrollingFrame (copy), Frame10 (copy), Frame6 (copy), layout (copy), refreshButtons (copy), buildReels (copy), u101 (ref), snapReelsToTarget (copy), GameAudio (copy), showResult (copy), RunService (copy), highlightWinners (copy)
    DialogMotion.Stop(ImageLabel);

    if u98 then
        u98:Disconnect();
        u98 = nil;
    end;

    u96 = u96 + 1;
    local u214 = u96;
    u97 = false;
    u93 = true;
    Frame3.Visible = false;
    TextLabel5.Visible = false;
    ScrollingFrame.Visible = false;
    Frame10.Visible = false;
    Frame6.Visible = true;
    layout(true);
    refreshButtons();
    local u215 = buildReels(u213);

    local function finishReveal(p216: boolean) -- Line: 1470
        -- upvalues: u97 (ref), u214 (copy), u96 (ref), u98 (ref), u101 (ref), snapReelsToTarget (ref), u215 (copy), u93 (ref), layout (ref), refreshButtons (ref), GameAudio (ref), showResult (ref), u213 (copy)
        if u97 or u214 ~= u96 then
            return;
        end;

        u97 = true;

        if u98 then
            u98:Disconnect();
            u98 = nil;
        end;

        u101 = nil;
        snapReelsToTarget(u215);
        u93 = false;
        layout(true);
        refreshButtons();

        if p216 then
            GameAudio.Play("Click");
        end;

        showResult(u213);
    end;

    u101 = function() -- Line: 1485
        -- upvalues: finishReveal (copy)
        finishReveal(true);
    end;

    GameAudio.Play("SlotStart");
    local os_clock_ret = os.clock();
    local u217 = false;
    local u218 = 0;
    u98 = RunService.RenderStepped:Connect(function() -- Line: 1494
        -- upvalues: u97 (ref), u214 (copy), u96 (ref), u98 (ref), os_clock_ret (copy), u215 (copy), u218 (ref), GameAudio (ref), u217 (ref), snapReelsToTarget (ref), highlightWinners (ref), u101 (ref), u93 (ref), layout (ref), refreshButtons (ref), showResult (ref), u213 (copy)
        if u97 or u214 ~= u96 then
            if u98 then
                u98:Disconnect();
                u98 = nil;
            end;

            return;
        end;

        local v219 = os.clock() - os_clock_ret;
        local v220 = false;
        local v221 = true;

        for _, v in u215 do
            local math_clamp_ret = math.clamp(v219 / v.duration, 0, 1);

            if math_clamp_ret < 1 then
                v221 = false;
            end;

            local v222 = v.travel * (1 - (1 - math_clamp_ret) ^ 5);
            v.strip.Position = UDim2.fromOffset(-v222, 0);
            local math_floor_ret = math.floor(v222 / v.cardWidth);

            if math_floor_ret ~= v.lastIndex then
                v.lastIndex = math_floor_ret;
                v220 = true;
            end;
        end;

        if v220 and os.clock() - u218 > 0.045 then
            u218 = os.clock();
            GameAudio.Play("Click", nil, 0.5);
        end;

        if v221 and not u217 then
            u217 = true;

            if u98 then
                u98:Disconnect();
                u98 = nil;
            end;

            snapReelsToTarget(u215);
            highlightWinners(u215);
            task.delay(0.6, function() -- Line: 1524
                -- upvalues: u97 (ref), u214 (ref), u96 (ref), u98 (ref), u101 (ref), snapReelsToTarget (ref), u215 (ref), u93 (ref), layout (ref), refreshButtons (ref), showResult (ref), u213 (ref)
                if not u97 then
                    if u214 ~= u96 then
                        return;
                    end;

                    u97 = true;

                    if u98 then
                        u98:Disconnect();
                        u98 = nil;
                    end;

                    u101 = nil;
                    snapReelsToTarget(u215);
                    u93 = false;
                    layout(true);
                    refreshButtons();
                    showResult(u213);
                end;
            end);
        end;
    end);
end;

local function load(u223: number) -- Line: 1531
    -- upvalues: CaseInfo (copy), u90 (ref), u91 (ref), TextLabel3 (copy), ItemAtlas (copy)
    local success, result = pcall(function() -- Line: 1532
        -- upvalues: CaseInfo (ref), u223 (copy)
        return CaseInfo:InvokeServer(u223);
    end);

    if not success or typeof(result) ~= "table" then
        return false;
    end;

    u90 = {
        itemId = u223,
        common = result.contents.common,
        rare = result.contents.rare,
        rareChance = result.contents.rareChance,
        owned = result.owned,
        max = result.max
    };
    local math_min_ret = math.min(result.owned, result.max);
    local math_max_ret = math.max(1, math_min_ret);
    u91 = math.clamp(u91, 1, math_max_ret);

    if u91 > result.owned then
        u91 = 1;
    end;

    local v224 = ItemAtlas[u223];
    local v225;

    if v224 then
        v225 = string.gsub(v224.name, "`.", "");
    else
        v225 = "Item " .. tostring(u223);
    end;

    TextLabel3.Text = "Unlock " .. v225;

    return true;
end;

local function beginOpen() -- Line: 1553
    -- upvalues: u90 (ref), u94 (ref), u93 (ref), u92 (ref), Frame10 (copy), u91 (ref), GameAudio (copy), u99 (ref), showBox (copy), layout (copy), refreshButtons (copy), CaseOpen (copy), showContents (copy), TextLabel4 (copy), spin (copy)
    local u226 = u90;

    if u94 or (u93 or not u226) then
        return;
    end;

    if u92 and not Frame10.Visible then
        return;
    end;

    if u91 > u226.owned then
        GameAudio.Play("TradeError");

        return;
    end;

    u92 = true;
    u93 = false;
    Frame10.Visible = false;
    u99 = nil;
    showBox();
    layout(true);
    refreshButtons();
    local v227, v228, v229 = pcall(function() -- Line: 1569
        -- upvalues: CaseOpen (ref), u226 (copy), u91 (ref)
        return CaseOpen:InvokeServer(u226.itemId, u91);
    end);

    if v227 and (typeof(v228) == "table" and #v228 ~= 0) then
        u226.owned = math.max(0, u226.owned - u91);
        spin(v228);

        return;
    end;

    u92 = false;
    u93 = false;
    showContents();
    showBox();
    layout(true);
    refreshButtons();
    TextLabel4.Text = typeof(v229) ~= "string" and "Couldn\'t open the case. Try again." or v229;
    GameAudio.Play("TradeError");
end;

local function open(p230: number) -- Line: 1587
    -- upvalues: u92 (ref), u93 (ref), u91 (ref), load (copy), ScreenGui (copy), u94 (ref), u95 (ref), Frame10 (copy), u99 (ref), showContents (copy), showBox (copy), refreshButtons (copy), layout (copy), TextButton (copy), ImageLabel (copy), GameAudio (copy), DialogMotion (copy)
    if u92 or u93 then
        return;
    end;

    u91 = 1;

    if not load(p230) then
        return;
    end;

    local v231 = ScreenGui.Enabled and not u94;
    u95 = u95 + 1;
    u94 = false;
    Frame10.Visible = false;
    u99 = nil;
    showContents();
    showBox();
    refreshButtons();
    layout(true);
    ScreenGui.Enabled = true;
    TextButton.Visible = true;
    ImageLabel.Visible = true;

    if not v231 then
        GameAudio.Play("DialogOpen");
        DialogMotion.Open(ImageLabel, {
            shadeAlpha = 0.35,
            shade = TextButton
        });
    end;
end;

local function shut() -- Line: 1609
    -- upvalues: u92 (ref), u93 (ref), u94 (ref), ScreenGui (copy), u95 (ref), GameAudio (copy), DialogMotion (copy), ImageLabel (copy), TextButton (copy)
    if u92 or (u93 or (u94 or not ScreenGui.Enabled)) then
        return;
    end;

    u94 = true;
    u95 = u95 + 1;
    local u232 = u95;
    GameAudio.Play("DialogClose");
    DialogMotion.Close(ImageLabel, {
        shade = TextButton
    }, function() -- Line: 1615
        -- upvalues: u232 (copy), u95 (ref), u94 (ref), ScreenGui (ref), TextButton (ref)
        if u232 ~= u95 then
            return;
        end;

        u94 = false;
        ScreenGui.Enabled = false;
        TextButton.Visible = false;
    end);
end;

for i, v in u74 do
    v.Activated:Connect(function() -- Line: 1624
        -- upvalues: u90 (ref), u92 (ref), u93 (ref), u94 (ref), i (copy), u91 (ref), GameAudio (copy), refreshButtons (copy)
        local v233 = u90;

        if u92 or (u93 or (u94 or not (v233 and (i <= v233.owned and i <= v233.max)))) then
            return;
        end;

        u91 = i;
        GameAudio.Play("Click");
        refreshButtons();
    end);
end;

u76.Activated:Connect(beginOpen);
u78.Activated:Connect(function() -- Line: 1635
    -- upvalues: u93 (ref), u97 (ref), u101 (ref)
    if not u93 or u97 then
        return;
    end;

    local v234 = u101;

    if v234 then
        v234();
    end;
end);
u89.Activated:Connect(function() -- Line: 1643
    -- upvalues: u94 (ref), u93 (ref), u90 (ref), u91 (ref), beginOpen (copy)
    if u94 or u93 then
        return;
    end;

    local v235 = u90;

    if not v235 or v235.owned < 1 then
        return;
    end;

    local math_min_ret = math.min(v235.owned, v235.max);
    local math_max_ret = math.max(1, math_min_ret);
    u91 = math.clamp(u91, 1, math_max_ret);
    beginOpen();
end);
u88.Activated:Connect(function() -- Line: 1651
    -- upvalues: u93 (ref), u94 (ref), Frame10 (copy), u92 (ref), u99 (ref), u90 (ref), load (copy), showContents (copy), showBox (copy), layout (copy), refreshButtons (copy), GameAudio (copy)
    if u93 or u94 then
        return;
    end;

    Frame10.Visible = false;
    u92 = false;
    u99 = nil;
    local v236 = u90;

    if v236 then
        load(v236.itemId);
    end;

    showContents();
    showBox();
    layout(true);
    refreshButtons();
    GameAudio.Play("Click");
end);
ImageButton.Activated:Connect(shut);
TextButton.Activated:Connect(shut);
CaseShow.OnClientEvent:Connect(function(p237: number) -- Line: 1669
    -- upvalues: open (copy)
    open(p237);
end);
ScreenGui.Destroying:Once(function() -- Line: 1673
    -- upvalues: u96 (ref), u97 (ref), u93 (ref), u101 (ref), u98 (ref), u100 (ref), u156 (ref), u157 (copy), u158 (copy), DialogMotion (copy), ImageLabel (copy)
    u96 = u96 + 1;
    u97 = true;
    u93 = false;
    u101 = nil;

    if u98 then
        u98:Disconnect();
        u98 = nil;
    end;

    if u100 then
        u100:Cancel();
        u100 = nil;
    end;

    if u156 then
        u156:Disconnect();
        u156 = nil;
    end;

    u157:Disconnect();
    u158:Disconnect();
    DialogMotion.Stop(ImageLabel);
end);