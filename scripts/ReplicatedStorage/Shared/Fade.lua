-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local u1 = {
    IN_TIME = 0.12,
    OUT_TIME = 0.4
};
local u2 = { {
        class = "GuiObject",
        props = { "BackgroundTransparency" }
    }, {
        class = "TextLabel",
        props = { "TextTransparency", "TextStrokeTransparency" }
    }, {
        class = "TextButton",
        props = { "TextTransparency", "TextStrokeTransparency" }
    }, {
        class = "TextBox",
        props = { "TextTransparency", "TextStrokeTransparency" }
    }, {
        class = "ImageLabel",
        props = { "ImageTransparency" }
    }, {
        class = "ImageButton",
        props = { "ImageTransparency" }
    }, {
        class = "UIStroke",
        props = { "Transparency" }
    } };

local function collect(p3: userdata) -- Line: 34
    -- upvalues: u2 (copy)
    local u4 = {};

    local function add(p5: userdata) -- Line: 36
        -- upvalues: u2 (ref), u4 (copy)
        for _, v in ipairs(u2) do
            if p5:IsA(v.class) then
                for _, v2 in ipairs(v.props) do
                    table.insert(u4, {
                        object = p5,
                        property = v2,
                        base = p5[v2]
                    });
                end;
            end;
        end;
    end;

    add(p3);

    for _, descendant in ipairs(p3:GetDescendants()) do
        add(descendant);
    end;

    return u4;
end;

function u1.new(p6: userdata, u7: function?, p8: boolean?) -- Line: 51
    -- upvalues: collect (copy), GuiService (copy), u1 (copy), RunService (copy)
    local u9 = collect(p6);
    local u10 = p8 and 1 or 0;
    local u11 = u10;
    local u12 = nil;
    local u13 = nil;

    local function apply() -- Line: 58
        -- upvalues: u10 (ref), u9 (copy)
        local v14 = u10 * u10 * (3 - u10 * 2);

        for _, v in ipairs(u9) do
            v.object[v.property] = v.base + (1 - v.base) * v14;
        end;
    end;

    local function step(p15: number) -- Line: 66
        -- upvalues: u11 (ref), u10 (ref), GuiService (ref), u1 (ref), apply (copy), u13 (ref), u7 (copy), u12 (ref)
        local v16 = u11 < u10;
        local v17;

        if GuiService.ReducedMotionEnabled then
            v17 = 0;
        elseif v16 then
            v17 = u1.IN_TIME;
        else
            v17 = u1.OUT_TIME;
        end;

        local v18 = v17 <= 0 and 1 or p15 / v17;
        local v19;

        if v16 then
            v19 = math.max(u11, u10 - v18);
        else
            v19 = math.min(u11, u10 + v18);
        end;

        u10 = v19;
        apply();

        if u10 ~= u11 then
            return;
        end;

        if u13 then
            u13:Disconnect();
            u13 = nil;
        end;

        if u10 >= 1 then
            if u7 then
                u7(false);
            end;

            local v20 = u12;
            u12 = nil;

            if v20 then
                v20();
            end;
        end;
    end;

    local function run() -- Line: 85
        -- upvalues: u13 (ref), RunService (ref), step (copy)
        if not u13 then
            u13 = RunService.RenderStepped:Connect(step);
        end;
    end;

    if p8 then
        apply();

        if u7 then
            u7(false);
        end;
    end;

    return {
        Show = function(p21: table) -- Line: 95, Name: Show
            -- upvalues: u11 (ref), u12 (ref), u7 (copy), u13 (ref), RunService (ref), step (copy)
            if u11 == 0 then
                return;
            end;

            u11 = 0;
            u12 = nil;

            if u7 then
                u7(true);
            end;

            if not u13 then
                u13 = RunService.RenderStepped:Connect(step);
            end;
        end,

        Hide = function(p22: table, p23: function?) -- Line: 102, Name: Hide
            -- upvalues: u11 (ref), u12 (ref), u13 (ref), RunService (ref), step (copy)
            if u11 == 1 then
                return;
            end;

            u11 = 1;
            u12 = p23;

            if not u13 then
                u13 = RunService.RenderStepped:Connect(step);
            end;
        end,

        IsShown = function(p24: table) -- Line: 108, Name: IsShown
            -- upvalues: u11 (ref)
            return u11 == 0;
        end
    };
end;

return u1;