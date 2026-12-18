-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");

return {
    Horizontal = function(p1: userdata) -- Line: 12, Name: Horizontal
        -- upvalues: GuiService (copy)
        local success, result = pcall(GuiService.GetInsetArea, GuiService, Enum.ScreenInsets.None);
        local success2, result2 = pcall(GuiService.GetInsetArea, GuiService, Enum.ScreenInsets.DeviceSafeInsets);

        if not (success and success2) then
            return 0, 0;
        end;

        local v2 = result.Width - p1.ViewportSize.X;

        if v2 <= 1 then
            return 0, 0;
        end;

        local math_max_ret = math.max(0, result2.Min.X - result.Min.X);
        local math_max_ret2 = math.max(0, result.Max.X - result2.Max.X);

        if math_max_ret + math_max_ret2 <= 0 then
            return 0, 0;
        end;

        local v3 = v2 * math_max_ret / (math_max_ret + math_max_ret2);

        return v3, v2 - v3;
    end
};