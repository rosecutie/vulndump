-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);
local GuildConfig = require(script.Parent.GuildConfig);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local v1 = {
    LIFT = 14,
    HIDDEN_ATTRIBUTE = "GuildTagHidden"
};
local Vector2_new_ret = Vector2.new(13, 14);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_fromRGB_ret = Color3.fromRGB(214, 240, 250);
local Color3_fromRGB_ret2 = Color3.fromRGB(12, 40, 54);
local u2 = {
    [GuildConfig.ELDER] = Color3.fromRGB(190, 222, 234),
    [GuildConfig.CO_LEADER] = Color3.fromRGB(111, 211, 248),
    [GuildConfig.LEADER] = Color3.fromRGB(255, 216, 136)
};

local function text(p3: userdata, p4: number, p5: boolean) -- Line: 57
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, 16);
    TextLabel.ZIndex = p4;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 13;

    if p5 then
        TextLabel.Position = UDim2.fromOffset(1, 1);
        TextLabel.TextColor3 = Color3.fromRGB(4, 12, 20);
        TextLabel.TextTransparency = 0.6;
    else
        TextLabel.TextColor3 = Color3_fromRGB_ret;
    end;

    TextLabel.Parent = p3;

    return TextLabel;
end;

function v1.new(p6: userdata) -- Line: 77
    -- upvalues: Color3_fromRGB_ret2 (copy), Vector2_new_ret (copy), AssetImages (copy), text (copy), Font_new_ret (copy), Color3_fromRGB_ret (copy), Font_new_ret2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "GuildTag";
    Frame.AnchorPoint = Vector2.new(0.5, 0);
    Frame.Position = UDim2.new(0.5, 0, 0.5, 10);
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    Frame.Size = UDim2.fromOffset(0, 16);
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.BackgroundTransparency = 0.45;
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 3);
    UIPadding.PaddingRight = UDim.new(0, 3);
    UIPadding.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 3);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Shield";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromOffset(Vector2_new_ret.X, Vector2_new_ret.Y);
    ImageLabel.Image = AssetImages.Get("guild_tag.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.LayoutOrder = 0;
    ImageLabel.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Mascot";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromOffset(18, 18);
    Frame2.LayoutOrder = 0;
    Frame2.Visible = false;
    Frame2.Parent = Frame;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "GuildName";
    Frame3.BackgroundTransparency = 1;
    Frame3.AutomaticSize = Enum.AutomaticSize.X;
    Frame3.Size = UDim2.fromOffset(0, 16);
    Frame3.LayoutOrder = 1;
    Frame3.Parent = Frame;
    local v7 = text(Frame3, 1, true);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, 16);
    TextLabel.ZIndex = 2;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 13;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Parent = Frame3;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Rank";
    Frame4.AutomaticSize = Enum.AutomaticSize.X;
    Frame4.Size = UDim2.fromOffset(0, 12);
    Frame4.BorderSizePixel = 0;
    Frame4.LayoutOrder = 2;
    Frame4.Visible = false;
    Frame4.Parent = Frame;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 3);
    UICorner2.Parent = Frame4;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = Color3_fromRGB_ret2;
    UIStroke.Transparency = 0.25;
    UIStroke.Parent = Frame4;
    local UIPadding2 = Instance.new("UIPadding");
    UIPadding2.PaddingLeft = UDim.new(0, 3);
    UIPadding2.PaddingRight = UDim.new(0, 2);
    UIPadding2.Parent = Frame4;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel2.Size = UDim2.fromScale(0, 1);
    TextLabel2.FontFace = Font_new_ret2;
    TextLabel2.TextSize = 10;
    TextLabel2.TextColor3 = Color3_fromRGB_ret2;
    TextLabel2.Parent = Frame4;
    Frame.Parent = p6;

    return {
        shown = false,
        frame = Frame,
        label = TextLabel,
        shadow = v7,
        pill = Frame4,
        pillText = TextLabel2,
        shield = ImageLabel,
        mascot = Frame2
    };
end;

local function setMascot(p8: table, p9: any) -- Line: 168
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local v10 = typeof(p9) ~= "string" and "" or p9;

    if p8.mascotKey == v10 then
        return;
    end;

    p8.mascotKey = v10;
    p8.mascot:ClearAllChildren();
    local v11, v12 = v10:match("^(%d+),(%d+)$");
    local v13 = false;

    for i, v in ipairs({ tonumber(v12), (tonumber(v11)) }) do
        local v14;

        if v and v ~= 0 then
            v14 = ItemAtlas[v];
        else
            v14 = nil;
        end;

        if v14 then
            local Frame = Instance.new("Frame");
            Frame.Name = i == 1 and "Back" or "Front";
            Frame.BackgroundTransparency = 1;
            Frame.Size = UDim2.fromScale(1, 1);
            Frame.ZIndex = i;
            ItemIcon.Draw(Frame, v14, UDim2.fromScale(1, 1));
            local v15 = i;

            for _, child in ipairs(Frame:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.ZIndex = v15;
                end;
            end;

            Frame.Parent = p8.mascot;
            v13 = true;
        end;
    end;

    p8.mascot.Visible = v13;
    p8.shield.Visible = not v13;
end;

function v1.Set(p16: table, p17: any, p18: any, p19: any) -- Line: 197
    -- upvalues: setMascot (copy), GuildConfig (copy), u2 (copy)
    local v20;

    if typeof(p17) == "string" then
        v20 = p17 ~= "";
    else
        v20 = false;
    end;

    if v20 then
        setMascot(p16, p19);

        if p16.name ~= p17 then
            p16.name = p17;
            p16.label.Text = p17;
            p16.shadow.Text = p17;
        end;

        local v21;

        if typeof(p18) == "number" then
            local math_floor_ret = math.floor(p18);
            v21 = math.clamp(math_floor_ret, GuildConfig.MEMBER, GuildConfig.LEADER);
        else
            v21 = GuildConfig.MEMBER;
        end;

        if p16.rank ~= v21 then
            p16.rank = v21;
            local v22 = GuildConfig.RANK_TAGS[v21] or "";
            p16.pill.Visible = v22 ~= "";
            p16.pill.BackgroundColor3 = u2[v21] or u2[GuildConfig.ELDER];
            p16.pillText.Text = v22:gsub(".", "%0 ");
        end;
    end;

    if p16.shown ~= v20 then
        p16.shown = v20;
        p16.frame.Visible = v20;
    end;

    return v20;
end;

function v1.Destroy(p23: table) -- Line: 223
    p23.frame:Destroy();
end;

return v1;