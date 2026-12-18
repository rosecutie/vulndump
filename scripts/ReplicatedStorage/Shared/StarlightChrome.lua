-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local AssetImages = require(script.Parent.AssetImages);
local GameConsole = require(script.Parent.GameConsole);
local u1 = {
    NIGHT = Color3.fromRGB(7, 13, 20),
    CARD_FILL = Color3.fromRGB(13, 30, 44),
    WELL_FILL = Color3.fromRGB(7, 17, 27),
    TILE_FILL = Color3.fromRGB(23, 52, 74),
    TILE_HOVER = Color3.fromRGB(38, 78, 108),
    IVORY = Color3.fromRGB(244, 247, 250),
    GOLD = Color3.fromRGB(245, 196, 105),
    GOLD_BRIGHT = Color3.fromRGB(255, 233, 172),
    EMERALD = Color3.fromRGB(108, 232, 196),
    FROST = Color3.fromRGB(154, 216, 240),
    MUTED = Color3.fromRGB(166, 191, 208),
    LIME = GameConsole.ACCENT,
    LIME_HOVER = Color3.fromRGB(224, 252, 156),
    LIME_DIM = Color3.fromRGB(150, 178, 96),
    LIME_INK = Color3.fromRGB(19, 38, 12),
    DISABLED = Color3.fromRGB(86, 106, 118),
    FONT_BOLD = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold),
    FONT_SEMI = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold),
    FONT_BODY = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold),
    ASSETS = {
        STARLIGHT_BOX = "gui_box_starlight.png",
        FROST_BOX = "gui_box_frost.png",
        ICONS = "starlight_title_icons.png",
        CREST = "starlight_crest.png",
        WINTER_BG = "starlight_winter_bg.png",
        LOADING_PANES = "starlight_loading_panes.png",
        LANTERN = "starlight_lantern.png"
    },
    ICON_INDEX = {
        notices = 0,
        settings = 1,
        credits = 2,
        verified = 3,
        id_key = 4,
        alert = 5
    },
    RIM_LEFT = 7,
    RIM_TOP = 8,
    RIM_RIGHT = 10,
    RIM_BOTTOM = 10
};
local Vector2_new_ret = Vector2.new(30, 30);
local Rect_new_ret = Rect.new(8, 8, 21, 21);

function u1.Box(p2: string, p3: userdata, p4: string, p5: string, p6, p7: number?) -- Line: 70
    -- upvalues: AssetImages (copy), u1 (copy), Vector2_new_ret (copy), Rect_new_ret (copy)
    local Instance_new_ret = Instance.new(p2);
    Instance_new_ret.Name = p4;
    Instance_new_ret.BackgroundTransparency = 1;
    local v8;

    if p5 == "frost" then
        v8 = u1.ASSETS.FROST_BOX;
    else
        v8 = u1.ASSETS.STARLIGHT_BOX;
    end;

    Instance_new_ret.Image = AssetImages.Get(v8);
    Instance_new_ret.ImageRectSize = Vector2_new_ret;
    Instance_new_ret.ScaleType = Enum.ScaleType.Slice;
    Instance_new_ret.SliceCenter = Rect_new_ret;
    Instance_new_ret.ResampleMode = Enum.ResamplerMode.Pixelated;

    if p2 == "ImageButton" then
        Instance_new_ret.AutoButtonColor = false;
    end;

    Instance_new_ret.Parent = p3;
    local Frame = Instance.new("Frame");
    Frame.Name = "ChatFill";
    Frame.Position = UDim2.fromOffset(u1.RIM_LEFT, u1.RIM_TOP);
    Frame.Size = UDim2.new(1, -(u1.RIM_LEFT + u1.RIM_RIGHT), 1, -(u1.RIM_TOP + u1.RIM_BOTTOM));
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p6;
    Frame.BackgroundTransparency = p7 or 0;
    Frame.ZIndex = 0;
    Frame.Parent = Instance_new_ret;

    return Instance_new_ret;
end;

function u1.Icon(p9: userdata, p10: string, p11: string, p12: number, p13: number?) -- Line: 95
    -- upvalues: u1 (copy), AssetImages (copy)
    local v14 = u1.ICON_INDEX[p11] or 0;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p10;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(u1.ASSETS.ICONS);
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ImageRectOffset = Vector2.new(v14 * 32, 0);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Size = UDim2.fromOffset(p12, p12);
    ImageLabel.ZIndex = p13 or 3;
    ImageLabel.Parent = p9;

    return ImageLabel;
end;

function u1.Crest(p15: userdata, p16: string, p17: number, p18: number?) -- Line: 113
    -- upvalues: AssetImages (copy), u1 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p16;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(u1.ASSETS.CREST);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Size = UDim2.fromOffset(p17, p17);
    ImageLabel.ZIndex = p18 or 3;
    ImageLabel.Parent = p15;

    return ImageLabel;
end;

function u1.Meter(p19: userdata, p20: string, p21: string, p22: number?) -- Line: 137
    -- upvalues: u1 (copy)
    local v23 = p22 or 3;
    local u24 = u1.Box("ImageLabel", p19, p20, p21, u1.WELL_FILL, 0);
    u24.ZIndex = v23;
    local ChatFill = u24:FindFirstChild("ChatFill");

    if ChatFill and ChatFill:IsA("GuiObject") then
        ChatFill.ZIndex = v23;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Track";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ClipsDescendants = true;
    Frame.Position = UDim2.fromOffset(u1.RIM_LEFT, u1.RIM_TOP);
    Frame.Size = UDim2.new(1, -(u1.RIM_LEFT + u1.RIM_RIGHT), 1, -(u1.RIM_TOP + u1.RIM_BOTTOM));
    Frame.ZIndex = v23 + 1;
    Frame.Parent = u24;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.fromScale(0, 1);
    Frame2.ZIndex = v23 + 1;
    Frame2.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, u1.GOLD), ColorSequenceKeypoint.new(0.55, u1.EMERALD), ColorSequenceKeypoint.new(1, u1.FROST) });
    UIGradient.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TopSheen";
    Frame3.BackgroundColor3 = Color3.fromRGB(246, 255, 255);
    Frame3.BackgroundTransparency = 0.58;
    Frame3.BorderSizePixel = 0;
    Frame3.Size = UDim2.new(1, 0, 0, 2);
    Frame3.ZIndex = v23 + 2;
    Frame3.Parent = Frame2;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Spark";
    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame4.BackgroundColor3 = u1.LIME;
    Frame4.BackgroundTransparency = 0.45;
    Frame4.BorderSizePixel = 0;
    Frame4.Size = UDim2.fromOffset(14, 14);
    Frame4.Position = UDim2.fromScale(0, 0.5);
    Frame4.Visible = false;
    Frame4.ZIndex = v23 + 3;
    Frame4.Parent = u24;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Core";
    Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame5.Position = UDim2.fromScale(0.5, 0.5);
    Frame5.Size = UDim2.fromOffset(6, 6);
    Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 232);
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = v23 + 4;
    Frame5.Parent = Frame4;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(1, 0);
    UICorner2.Parent = Frame5;
    local u25 = 0;
    local u26 = 0;

    local function syncSpark() -- Line: 211
        -- upvalues: u25 (ref), u26 (ref), Frame4 (copy), u24 (copy), u1 (ref)
        local v27;

        if u25 > 0.01 then
            v27 = u26 < 0.98;
        else
            v27 = false;
        end;

        Frame4.Visible = v27;

        if not v27 then
            return;
        end;

        local math_max_ret = math.max(0, u24.AbsoluteSize.X - u1.RIM_LEFT - u1.RIM_RIGHT);
        local math_max_ret2 = math.max(0, u24.AbsoluteSize.Y - u1.RIM_TOP - u1.RIM_BOTTOM);
        Frame4.Position = UDim2.fromOffset(u1.RIM_LEFT + math.round(math_max_ret * u25), u1.RIM_TOP + math.round(math_max_ret2 * 0.5));
    end;

    u24:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncSpark);

    return {
        root = u24,
        fill = Frame2,
        spark = Frame4,

        setProgress = function(p28: number) -- Line: 228, Name: setProgress
            -- upvalues: u25 (ref), Frame2 (copy), syncSpark (copy)
            u25 = math.clamp(p28, 0, 1);
            Frame2.Size = UDim2.fromScale(u25, 1);
            syncSpark();
        end,

        setAlpha = function(p29: number) -- Line: 233, Name: setAlpha
            -- upvalues: u26 (ref), u24 (copy), ChatFill (copy), Frame2 (copy), Frame3 (copy), Frame4 (copy), Frame5 (copy), syncSpark (copy)
            u26 = math.clamp(p29, 0, 1);
            u24.ImageTransparency = u26;

            if ChatFill and ChatFill:IsA("Frame") then
                ChatFill.BackgroundTransparency = u26;
            end;

            Frame2.BackgroundTransparency = u26;
            Frame3.BackgroundTransparency = u26 * 0.42 + 0.58;
            Frame4.BackgroundTransparency = u26 * 0.55 + 0.45;
            Frame5.BackgroundTransparency = u26;
            syncSpark();
        end
    };
end;

function u1.Starfield(p30: userdata, p31: number, p32: number?, p33: number?) -- Line: 247
    -- upvalues: u1 (copy), GuiService (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Starfield";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p32 or 1;
    Frame.Parent = p30;
    local Random_new_ret = Random.new(p33 or 4049);
    local u34 = {};

    for i = 1, p31 do
        local v35 = Random_new_ret:NextNumber() > 0.82;
        local v36 = Random_new_ret:NextNumber() > 0.72;
        local v37 = v35 and 3 or 2;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Star";
        Frame2.BorderSizePixel = 0;
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Size = UDim2.fromOffset(v37, v37);
        Frame2.Position = UDim2.fromScale(Random_new_ret:NextNumber(0.02, 0.98), Random_new_ret:NextNumber(0.02, 0.96));
        local v38;

        if v36 then
            v38 = u1.GOLD_BRIGHT;
        else
            v38 = Color3.fromRGB(206, 234, 252);
        end;

        Frame2.BackgroundColor3 = v38;
        Frame2.ZIndex = p32 or 1;
        Frame2.Parent = Frame;
        local v39 = Random_new_ret:NextNumber(0.25, 0.65);
        Frame2.BackgroundTransparency = v39;
        local v40 = {
            dot = Frame2,
            phase = Random_new_ret:NextNumber(0, 6.283185307179586),
            speed = Random_new_ret:NextNumber(0.8, 1.9),
            baseAlpha = v39
        };
        table.insert(u34, v40);
        local _ = i;
    end;

    return function(p41: number) -- Line: 282
        -- upvalues: GuiService (ref), u34 (copy)
        if GuiService.ReducedMotionEnabled then
            return;
        end;

        for _, v in ipairs(u34) do
            local v42 = math.sin(p41 * v.speed + v.phase) * 0.5 + 0.5;
            v.dot.BackgroundTransparency = math.clamp(v.baseAlpha + (1 - v42) * 0.45, 0.08, 0.94);
        end;
    end;
end;

u1.TIPS = table.freeze({
    {
        tag = "Tip",
        title = "The Lantern",
        body = "Open the Lantern under your profile card for Rewards, Quests, Trials, Recipes, and Redeem Codes."
    },
    {
        tag = "Tip",
        title = "Daily Sparks",
        body = "Complete six small tasks each day in the Lantern. Reaching 500 Sparks rewards 60 Lunarium."
    },
    {
        tag = "Tip",
        title = "Glow & Trials",
        body = "Glow refills over time and from fishing, surgery, and building. Trials only spend Glow when you win."
    },
    {
        tag = "Tip",
        title = "Quick Run",
        body = "Clear any Pet Trial with 3 stars to unlock Quick Run for instant farming clears."
    },
    {
        tag = "Tip",
        title = "The Moonspire",
        body = "Challenge the 12-floor Battle Pet tower with /tower. From floor 7 onward, bring two teams!"
    },
    {
        tag = "Fun Fact",
        title = "Gloom Manor",
        body = "Visit GLOOMMANOR for free daily Ghost Jars and a weekly Ghostking attic fight that resets on Thursday."
    },
    {
        tag = "Fun Fact",
        title = "Haunted Worlds",
        body = "Any world left quiet for 2 or more days can turn haunted when loaded. Catch wandering spirits with Ghost Jars!"
    },
    {
        tag = "Tip",
        title = "Lock Swapping",
        body = "Double-tap locks in your backpack to convert 100 World Locks to a Diamond Lock, or 100 Diamond Locks to a Blue Gem Lock."
    },
    {
        tag = "Tip",
        title = "Delve Dungeon",
        body = "Enter DELVE to explore dungeon floors, dodge boss slams, and earn dungeon loot solo or with friends."
    },
    {
        tag = "Tip",
        title = "Daily Bite",
        body = "Your first 40 fish caught each day award double Fishing XP. Repair worn rods anytime in /fishing."
    },
    {
        tag = "Fun Fact",
        title = "Firefly Diner",
        body = "Pick Low, Medium, or High heat on cooking ovens and punch at the right moment to serve, or risk Bland Mush!"
    },
    {
        tag = "Fun Fact",
        title = "Surgeon Level",
        body = "Operate on resting players in Hospital Beds to earn Surgeon XP and unlock the gold Dr. title at Level 30."
    },
    {
        tag = "WinterFest",
        title = "Juniper\'s Winter Wish",
        body = "During WinterFest, visit GROWCH to help Juniper and grow the shared server-wide Growch Heart."
    },
    {
        tag = "WinterFest",
        title = "12 Days of WinterFest",
        body = "Open a WinterFest calendar door each day you play from the Events hub or by typing /advent."
    },
    {
        tag = "Fun Fact",
        title = "Song Worlds",
        body = "Tap Extras on the World Menu to visit classic Firefly GTPS song worlds with every note preserved."
    },
    {
        tag = "Tip",
        title = "Quick Commands",
        body = "Type /events, /gift, /tower, /fishing, /surgeon, /guild, or /locks in chat to open panels right away."
    },
    {
        tag = "Tip",
        title = "Hide the HUD",
        body = "Tap the eye icon at the top of the screen for clean, unobstructed screenshots of your builds."
    },
    {
        tag = "Good to Know",
        title = "Chat Visibility",
        body = "Can\'t see someone\'s messages? Roblox filters chat by each account\'s age group and privacy settings."
    }
});
local Random_new_ret = Random.new();

function u1.RandomTip(p43: number?) -- Line: 317
    -- upvalues: u1 (copy), Random_new_ret (copy)
    local v44 = #u1.TIPS;

    if v44 <= 1 then
        return 1, u1.TIPS[1];
    end;

    local v45 = Random_new_ret:NextInteger(1, v44);

    if p43 and v45 == p43 then
        v45 = v45 % v44 + 1;
    end;

    return v45, u1.TIPS[v45];
end;

function u1.PreloadList() -- Line: 327
    -- upvalues: u1 (copy), AssetImages (copy)
    local v46 = {};

    for _, v in pairs(u1.ASSETS) do
        local v47 = AssetImages.Get(v);

        if typeof(v47) == "string" and v47 ~= "" then
            table.insert(v46, v47);
        end;
    end;

    return v46;
end;

return u1;