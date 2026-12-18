-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    [0] = {
        name = "Sunny",
        layers = { {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0, 0.2 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.2, 0.4 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.4, 0.6 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.6, 1 },
                tintType = 0,
                count = 50,
                crop = true
            } },
        color = { 96, 215, 242 },
        evidence = "native"
    },
    [1] = {
        name = "Beach",
        layers = { {
                image = "sunset.png",
                kind = "fill",
                w = 32,
                h = 32,
                heightRatio = 0.5
            }, {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.5,
                y = 0.5,
                scale = 1.060041407867495,
                crop = true,
                anchorX = 0.5,
                anchorY = 0.5,
                scaleY = 0.76,
                tint = { 255, 60, 60 },
                alpha = 0.9019607843137255
            }, {
                image = "sunset_water.png",
                kind = "sprite",
                w = 512,
                h = 256,
                x = 0.5,
                y = 0.5,
                offsetY = -4,
                anchorX = 0.5
            }, {
                image = "cloud_red.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0, 1 },
                tintType = 1,
                count = 30,
                crop = true
            } },
        evidence = "native"
    },
    [2] = {
        name = "Night",
        layers = { {
                image = "night_back.png",
                kind = "fill",
                w = 32,
                h = 29,
                crop = true,
                cropX = 0,
                cropY = 1,
                heightRatio = 0.8421052631578947,
                yRatio = -0.039473684210526314
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 200,
                palette = "pastel"
            }, {
                image = "moon.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.1,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            } },
        color = { 200, 34, 1 },
        evidence = "native"
    },
    [3] = {
        name = "Arid",
        layers = { {
                image = "desert_sky.png",
                kind = "fill",
                w = 32,
                h = 32,
                heightRatio = 0.6666666666666666
            }, {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 1,
                y = 0.05,
                scale = 0.5300207039337475,
                crop = true,
                anchorX = 0.5,
                anchorY = 0.5,
                fixedScale = 3,
                pulseAmp = 0.1,
                pulsePeriod = 4,
                tint = { 255, 200, 150 },
                alpha = 0.7843137254901961
            }, {
                image = "desert_hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -36,
                offsetPixels = 2,
                attach = {
                    image = "desert_wobbly.png",
                    w = 75,
                    h = 36,
                    crop = true,
                    x = 60,
                    y = -228,
                    scale = 0.5,
                    tint = { 0, 0, 0 },
                    rotation = 195,
                    sway = -6,
                    period = 11
                }
            }, {
                image = "desert_hills.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 30,
                offsetPixels = 2,
                attach = {
                    image = "desert_wobbly.png",
                    w = 75,
                    h = 36,
                    crop = true,
                    x = 490,
                    y = -236,
                    scale = 1,
                    rotation = 0,
                    sway = 5,
                    period = 7.5
                }
            } },
        color = { 23, 33, 185 },
        evidence = "native"
    },
    [4] = {
        name = "Sunny",
        layers = { {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0, 0.2 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.2, 0.4 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.4, 0.6 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.6, 1 },
                tintType = 0,
                count = 50,
                crop = true
            } },
        color = { 96, 215, 242 },
        evidence = "native"
    },
    [5] = {
        name = "Rainy City",
        layers = { {
                image = "city_sky.png",
                kind = "fill",
                w = 8,
                h = 64
            }, {
                image = "city_skyline.png",
                kind = "tile",
                w = 512,
                h = 512,
                parallax = 0.8,
                offsetPixels = 2
            }, {
                image = "city_clouds3.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.2,
                y = 0,
                offsetY = 108,
                drift = -2
            }, {
                image = "city_clouds2.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.4,
                y = 0,
                offsetY = 108,
                drift = -4
            }, {
                image = "city_clouds1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                y = 0,
                offsetY = 108,
                drift = -6
            } },
        effect = "rain",
        ambient = "audio/rain_loop",
        evidence = "native"
    },
    [6] = {
        name = "Harvest Moon",
        layers = { {
                image = "sunset.png",
                kind = "fill",
                w = 32,
                h = 32,
                heightRatio = 1.1428571428571428,
                offsetPixels = -10
            }, {
                image = "moon2.png",
                kind = "sprite",
                w = 256,
                h = 256,
                x = 1,
                y = 0.15,
                anchorX = 1,
                scale = 0.8
            }, {
                image = "field_back.png",
                kind = "tile",
                w = 1024,
                h = 256,
                scale = 0.5,
                parallax = 0.2,
                y = 0.75,
                offsetPixels = 2
            }, {
                image = "field_front.png",
                kind = "tile",
                w = 512,
                h = 128,
                scale = 0.5,
                parallax = 0.4,
                y = 0.875,
                offsetPixels = 2
            } },
        evidence = "native"
    },
    [7] = {
        name = "Mars",
        layers = { {
                image = "mars_back.png",
                kind = "fill",
                w = 32,
                h = 29,
                crop = true,
                cropX = 0,
                cropY = 1,
                heightRatio = 0.8421052631578947,
                yRatio = -0.039473684210526314
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 200,
                palette = "pastel",
                allFrames = true
            }, {
                image = "moon.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.1,
                y = 0.1,
                scale = 0.31801242236024846,
                crop = true,
                tint = { 255, 200, 160 }
            }, {
                image = "moon.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.6,
                y = 0.3,
                scale = 0.21200828157349896,
                crop = true,
                tint = { 255, 128, 128 },
                alpha = 0.7843137254901961
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            } },
        color = { 198, 55, 0 },
        evidence = "native"
    },
    [8] = {
        name = "Spooky",
        layers = { {
                image = "evil_sky.png",
                kind = "fill",
                w = 32,
                h = 32,
                heightRatio = 1.1428571428571428,
                offsetPixels = -10
            }, {
                image = "moon3.png",
                kind = "sprite",
                w = 256,
                h = 256,
                x = 0,
                y = 0.05,
                scale = 0.8
            }, {
                image = "city_clouds3.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.2,
                y = 0,
                offsetY = 108,
                tint = { 180, 255, 200 }
            }, {
                image = "city_clouds2.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.4,
                y = 0,
                offsetY = 108,
                tint = { 180, 255, 200 }
            }, {
                image = "spook_house.png",
                kind = "sprite",
                w = 256,
                h = 256,
                x = 0.151,
                y = 0.75,
                anchorY = 1,
                scale = 0.6666666666666666
            }, {
                image = "field2_back.png",
                kind = "tile",
                w = 1024,
                h = 256,
                scale = 0.5,
                parallax = 0.2,
                y = 0.75,
                offsetPixels = 2
            }, {
                image = "field2_front.png",
                kind = "tile",
                w = 512,
                h = 128,
                scale = 0.5,
                parallax = 0.4,
                y = 0.875,
                offsetPixels = 2
            }, {
                image = "city_clouds1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                y = 0,
                offsetY = 108,
                tint = { 180, 255, 200 }
            } },
        evidence = "native"
    },
    [9] = {
        name = "Growganoth",
        layers = { {
                image = "sky_twirl.png",
                kind = "sprite",
                w = 512,
                h = 512,
                x = 0.5,
                y = 0.5,
                anchorX = 0.5,
                anchorY = 0.5,
                sizing = "cover",
                reference = 512,
                scale = 1.25,
                rotation = 45
            } },
        effect = "maw",
        color = { 0, 10, 8 },
        ambient = "audio/wind_loop",
        evidence = "native"
    },
    [10] = {
        name = "Nothingness",
        layers = {},
        color = { 0, 20, 20 },
        evidence = "native"
    },
    [11] = {
        name = "Snowy",
        layers = { {
                image = "snowy_hill.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            }, {
                image = "snow_clouds1.png",
                kind = "tile",
                w = 1024,
                h = 64,
                scale = 0.5,
                parallax = 0.6,
                y = 0,
                offsetY = 63,
                drift = -20,
                foreground = true,
                zIndex = 90
            } },
        color = { 61, 206, 239 },
        effect = "snow",
        evidence = "native"
    },
    [12] = {
        name = "Angry Growch",
        layers = { {
                image = "city_sky.png",
                kind = "fill",
                w = 8,
                h = 64
            }, {
                image = "snowy_hill.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            } },
        effect = "snow",
        ambient = "audio/wind_loop",
        evidence = "native-assets"
    },
    [13] = {
        name = "Happy Growch",
        layers = { {
                image = "snowy_hill.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            }, {
                image = "snow_clouds1.png",
                kind = "tile",
                w = 1024,
                h = 64,
                scale = 0.5,
                parallax = 0.6,
                y = 0,
                offsetY = 63,
                drift = -20,
                foreground = true,
                zIndex = 90
            } },
        color = { 61, 206, 239 },
        effect = "snow",
        evidence = "native"
    },
    [14] = {
        name = "Undersea",
        layers = { {
                image = "under_back.png",
                kind = "fill",
                w = 8,
                h = 64
            }, {
                image = "water_ray.png",
                kind = "sprite",
                w = 32,
                h = 128,
                x = 0.1,
                y = 0,
                sizing = "height",
                scale = 2,
                alpha = 0.3
            } },
        evidence = "native-assets"
    },
    [15] = {
        name = "Warp Speed",
        layers = { {
                image = "warp_back.png",
                kind = "fill",
                w = 32,
                h = 30,
                crop = true,
                cropX = 0,
                cropY = 1
            } },
        effect = "warp",
        evidence = "native-assets"
    },
    [16] = {
        name = "Night of the Comet",
        layers = { {
                image = "night_back.png",
                kind = "fill",
                w = 32,
                h = 29,
                crop = true,
                cropX = 0,
                cropY = 1,
                heightRatio = 0.8421052631578947,
                yRatio = -0.039473684210526314,
                tint = { 0, 255, 32 }
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 100,
                palette = "green"
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2,
                tint = { 0, 40, 10 }
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2,
                tint = { 0, 40, 10 }
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2,
                tint = { 0, 40, 10 }
            } },
        color = { 0, 1, 12 },
        effect = "meteor",
        evidence = "native-assets"
    },
    [17] = {
        name = "Comet",
        layers = { {
                image = "night_back.png",
                kind = "fill",
                w = 32,
                h = 29,
                crop = true,
                cropX = 0,
                cropY = 1,
                heightRatio = 0.8421052631578947,
                yRatio = -0.039473684210526314,
                tint = { 0, 255, 255 }
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 100,
                palette = "blue"
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2,
                tint = { 0, 32, 32 }
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2,
                tint = { 0, 32, 32 }
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2,
                tint = { 0, 32, 32 }
            } },
        color = { 0, 1, 106 },
        effect = "meteor",
        evidence = "native-assets"
    },
    [18] = {
        name = "Party",
        layers = {},
        party = true,
        color = { 125, 35, 180 },
        evidence = "native-class"
    },
    [19] = {
        name = "Pineapple",
        layers = {},
        color = { 90, 164, 242 },
        effect = "item",
        itemId = 2734,
        evidence = "native-class"
    },
    [20] = {
        name = "Snowy Night",
        layers = { {
                image = "snowy_hill.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2,
                tint = { 40, 50, 70 }
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2,
                tint = { 40, 50, 70 }
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2,
                tint = { 40, 50, 70 }
            }, {
                image = "city_clouds2.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                y = 0,
                offsetY = 108,
                drift = -20,
                foreground = true,
                zIndex = 90
            } },
        color = { 18, 19, 26 },
        effect = "snow",
        evidence = "native"
    },
    [21] = {
        name = "Spring",
        layers = { {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0, 0.2 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2,
                tint = { 0, 255, 40 }
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.2, 0.4 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2,
                tint = { 0, 255, 40 }
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.4, 0.6 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2,
                tint = { 0, 255, 40 }
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.6, 1 },
                tintType = 0,
                count = 50,
                crop = true
            } },
        color = { 36, 130, 242 },
        evidence = "native"
    },
    [22] = {
        name = "Howling Sky",
        layers = { {
                image = "new_sky.png",
                kind = "fill",
                w = 8,
                h = 64
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 200,
                palette = "cyan"
            }, {
                image = "moon.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.5,
                y = 0.1,
                scale = 0.7950310559006211,
                crop = true,
                anchorX = 0.5,
                anchorY = 0.5
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            }, {
                image = "sky_wlf.png",
                kind = "wolfheads",
                w = 512,
                h = 512,
                count = 3
            } },
        color = { 200, 34, 1 },
        evidence = "native"
    },
    [23] = {
        name = "Sunny 2",
        layers = { {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0, 0.2 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.2, 0.4 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.4, 0.6 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.6, 1 },
                tintType = 0,
                count = 50,
                crop = true
            } },
        color = { 96, 215, 242 },
        evidence = "native"
    },
    [24] = {
        name = "Heatwave Purple",
        layers = { {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.1,
                tint = { 255, 0, 255 },
                scale = 2,
                foreground = true
            }, {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.2,
                tint = { 255, 0, 255 },
                drift = 5,
                scale = 2,
                foreground = true
            } },
        color = { 128, 0, 128 },
        evidence = "native-assets"
    },
    [25] = {
        name = "Heatwave Red",
        layers = { {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.1,
                tint = { 255, 128, 64 },
                scale = 2,
                foreground = true
            }, {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.2,
                tint = { 255, 128, 64 },
                drift = 5,
                scale = 2,
                foreground = true
            } },
        color = { 128, 64, 32 },
        evidence = "native-assets"
    },
    [26] = {
        name = "Heatwave Green",
        layers = { {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.1,
                tint = { 64, 255, 64 },
                scale = 2,
                foreground = true
            }, {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.2,
                tint = { 64, 255, 64 },
                drift = 5,
                scale = 2,
                foreground = true
            } },
        color = { 32, 128, 32 },
        evidence = "native-assets"
    },
    [27] = {
        name = "Heatwave Blue",
        layers = { {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.1,
                tint = { 0, 255, 255 },
                scale = 2,
                foreground = true
            }, {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.2,
                tint = { 0, 255, 255 },
                drift = 5,
                scale = 2,
                foreground = true
            } },
        color = { 0, 128, 128 },
        evidence = "native-assets"
    },
    [28] = {
        name = "Heatwave Orange",
        layers = { {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.1,
                tint = { 255, 128, 64 },
                scale = 2,
                foreground = true,
                customTint = true
            }, {
                image = "haze.png",
                alpha = 0.3,
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.2,
                tint = { 255, 128, 64 },
                drift = 5,
                scale = 2,
                foreground = true,
                customTint = true
            } },
        color = { 128, 64, 32 },
        evidence = "native-assets",
        customColor = true
    },
    [29] = {
        name = "Stuff",
        layers = {},
        color = { 90, 164, 242 },
        effect = "item",
        itemSky = true,
        evidence = "native-class"
    },
    [30] = {
        name = "Pagoda",
        layers = { {
                image = "sky_pg.png",
                kind = "fill",
                w = 32,
                h = 32,
                heightRatio = 0.8
            }, {
                image = "moon.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.1,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "hills3_pg.png",
                kind = "tile",
                w = 512,
                h = 169,
                parallax = 0.2,
                offsetY = -128,
                offsetPixels = 2,
                crop = true
            }, {
                image = "hills2_pg.png",
                kind = "tile",
                w = 512,
                h = 193,
                parallax = 0.4,
                offsetPixels = 2,
                crop = true
            }, {
                image = "hills1_pg.png",
                kind = "tile",
                w = 512,
                h = 150,
                parallax = 0.8,
                offsetPixels = 2,
                crop = true
            } },
        color = { 15, 60, 68 },
        evidence = "native"
    },
    [31] = {
        name = "Apocalypse",
        layers = { {
                image = "sunset.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "city2_skyline.png",
                kind = "tile",
                w = 512,
                h = 512,
                parallax = 0.8,
                offsetPixels = 2
            }, {
                image = "haze.png",
                alpha = 0.45,
                kind = "tile",
                w = 512,
                h = 128,
                tint = { 64, 255, 64 },
                scale = 2,
                foreground = true
            } },
        color = { 32, 128, 32 },
        evidence = "native-assets"
    },
    [32] = {
        name = "Jungle",
        layers = {
            {
                image = "jungle_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            },
            {
                image = "jungle_hills.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.1
            },
            {
                image = "jungle_hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2
            },
            {
                image = "jungle_zigarat.png",
                kind = "tile",
                w = 284,
                h = 284,
                parallax = 0.3,
                crop = true
            },
            {
                image = "jungle_tree.png",
                kind = "tile",
                w = 271,
                h = 430,
                parallax = 0.4,
                crop = true
            },
            {
                image = "jungle_tree02.png",
                kind = "tile",
                w = 374,
                h = 415,
                parallax = 0.5,
                crop = true
            },
            {
                image = "haze.png",
                kind = "sprite",
                w = 512,
                h = 128,
                x = 0,
                y = 0,
                scale = 1.5,
                pulseAmp = 0.075,
                pulsePeriod = 6.283185307179586,
                tint = { 200, 200, 200 },
                alpha = 0.19607843137254902,
                foreground = true
            },
            {
                image = "haze.png",
                kind = "sprite",
                w = 512,
                h = 128,
                x = 0,
                y = 0.25,
                scale = 1.5,
                pulseAmp = 0.075,
                pulsePeriod = 8.377580409572781,
                pulseCos = true,
                tint = { 200, 200, 200 },
                alpha = 0.19607843137254902,
                foreground = true
            },
            {
                image = "haze.png",
                kind = "sprite",
                w = 512,
                h = 128,
                x = 0,
                y = 0.5,
                scale = 1.5,
                pulseAmp = 0.075,
                pulsePeriod = 6.283185307179586,
                tint = { 200, 200, 200 },
                alpha = 0.19607843137254902,
                foreground = true
            },
            {
                image = "haze.png",
                kind = "sprite",
                w = 512,
                h = 128,
                x = 0,
                y = 0.75,
                scale = 1.5,
                pulseAmp = 0.075,
                pulsePeriod = 8.377580409572781,
                pulseCos = true,
                tint = { 200, 200, 200 },
                alpha = 0.6862745098039216,
                foreground = true
            },
            {
                image = "jungle_fern.png",
                kind = "scatter",
                w = 256,
                h = 128,
                count = 256,
                unit = 2048,
                spacing = 256,
                jitterX = { -96, 96 },
                jitterY = { 0, 8 },
                scaleRange = { 0.75, 1.75 },
                flip = true,
                parallaxWorld = 2.5,
                parallaxWidth = 0.25,
                originX = -1024,
                foreground = true
            }
        },
        evidence = "native-assets"
    },
    [33] = {
        name = "Balloon Warz",
        layers = { {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "cloud.png",
                kind = "cloud",
                w = 197,
                h = 111,
                crop = true
            } },
        color = { 96, 215, 242 },
        effect = "balloon",
        particleImages = { "Balloon_01.png", "Balloon_02.png", "Balloon_03.png", "Balloon_04.png", "Balloon_05.png", "Balloon_06.png" },
        evidence = "native-assets"
    },
    [34] = {
        name = "Background",
        layers = {},
        block = true,
        color = { 0, 0, 0 },
        evidence = "native-class"
    },
    [35] = {
        name = "Autumn",
        layers = {
            {
                image = "autumnsunset.png",
                kind = "fill",
                w = 32,
                h = 32
            },
            {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.75,
                y = 0.25,
                scale = 0.5,
                crop = true,
                anchorX = 0.5,
                anchorY = 0.5
            },
            {
                image = "cloud_red.png",
                kind = "cloud",
                w = 197,
                h = 111,
                scale = 0.5,
                alpha = 0.7490196078431373,
                crop = true
            },
            {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                y = 0.9,
                parallax = 0.2,
                tint = { 197, 107, 38 }
            },
            {
                image = "cloud_red.png",
                kind = "cloud",
                w = 197,
                h = 111,
                scale = 0.5,
                alpha = 0.7490196078431373,
                crop = true
            },
            {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                y = 0.95,
                parallax = 0.4,
                tint = { 200, 162, 62 }
            },
            {
                image = "cloud_red.png",
                kind = "cloud",
                w = 197,
                h = 111,
                scale = 0.5,
                alpha = 0.7490196078431373,
                crop = true
            },
            {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                tint = { 191, 79, 16 }
            },
            {
                image = "cloud_red.png",
                kind = "cloud",
                w = 197,
                h = 111,
                scale = 0.5,
                alpha = 0.7490196078431373,
                crop = true
            },
            {
                image = "autumn_front.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.7,
                foreground = true
            }
        },
        effect = "leaf",
        evidence = "native"
    },
    [36] = {
        name = "Valentine\'s",
        layers = { {
                image = "a_heartbg.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "cloud_red.png",
                kind = "cloud",
                w = 197,
                h = 111,
                crop = true
            } },
        effect = "heart",
        particleImages = { "w_heart_01.png", "w_heart_02.png", "w_heart_03.png", "w_heart_04.png", "w_heart_05.png", "w_heart_06.png" },
        evidence = "302-assets"
    },
    [37] = {
        name = "St. Paddy\'s Day",
        layers = { {
                image = "b_skybg.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "cloud.png",
                kind = "cloud",
                w = 197,
                h = 111,
                crop = true
            }, {
                image = "green_hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "green_hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "green_hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            } },
        effect = "leaf",
        particleImages = { "shamrock_1.png", "shamrock_2.png", "shamrock_3.png", "shamrock_4.png", "shamrock_5.png", "shamrock_6.png" },
        evidence = "302-assets"
    },
    [38] = {
        name = "Epoch Ice",
        layers = { {
                image = "icebg_skybg.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "icebg_1.png",
                kind = "tile",
                w = 512,
                h = 329,
                crop = true,
                parallax = 0.1
            }, {
                image = "icebg_2.png",
                kind = "tile",
                w = 640,
                h = 512,
                crop = true,
                scale = 0.5,
                parallax = 0.2
            }, {
                image = "icebg_3.png",
                kind = "tile",
                w = 767,
                h = 256,
                crop = true,
                scale = 0.5,
                parallax = 0.4
            }, {
                image = "icebg_aora.png",
                kind = "sprite",
                w = 128,
                h = 1024,
                x = 0.15,
                y = 0,
                sizing = "height",
                reference = 1024,
                alpha = 0.35
            } },
        effect = "snow",
        evidence = "302-assets"
    },
    [39] = {
        name = "Epoch Volcano",
        layers = { {
                image = "mtn_skybg.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "mtn_vulbg1.png",
                kind = "tile",
                w = 512,
                h = 261,
                crop = true,
                parallax = 0.1
            }, {
                image = "mtn_vulbg2.png",
                kind = "tile",
                w = 512,
                h = 125,
                crop = true,
                parallax = 0.2
            }, {
                image = "mtn_vulbg3.png",
                kind = "tile",
                w = 512,
                h = 220,
                crop = true,
                parallax = 0.4
            }, {
                image = "mtn_vulbg4.png",
                kind = "tile",
                w = 512,
                h = 158,
                crop = true,
                parallax = 0.6
            } },
        evidence = "302-assets"
    },
    [40] = {
        name = "Epoch Land",
        layers = { {
                image = "float_skybg.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "float_clouds1.png",
                kind = "cloud",
                w = 1024,
                h = 256,
                scale = 0.5,
                count = 3
            }, {
                image = "float_land3.png",
                kind = "tile",
                w = 135,
                h = 512,
                crop = true,
                parallax = 0.1
            }, {
                image = "float_land4.png",
                kind = "tile",
                w = 243,
                h = 512,
                crop = true,
                parallax = 0.2
            }, {
                image = "float_land1.png",
                kind = "tile",
                w = 447,
                h = 1024,
                crop = true,
                scale = 0.5,
                parallax = 0.3
            }, {
                image = "float_clouds2.png",
                kind = "cloud",
                w = 1024,
                h = 128,
                scale = 0.5,
                count = 3
            }, {
                image = "float_land2.png",
                kind = "tile",
                w = 361,
                h = 512,
                crop = true,
                parallax = 0.4
            } },
        evidence = "302-assets"
    },
    [41] = {
        name = "Guild",
        layers = { {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0, 0.2 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.2, 0.4 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.4, 0.6 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.6, 1 },
                tintType = 0,
                count = 50,
                crop = true
            } },
        color = { 96, 215, 242 },
        evidence = "fallback-guild-mascot-unavailable"
    },
    [42] = {
        name = "Digital Rain",
        layers = { {
                image = "drain_skybg.png",
                kind = "fill",
                w = 512,
                h = 512
            } },
        effect = "digital",
        evidence = "302-assets"
    },
    [43] = {
        name = "Monochrome",
        layers = { {
                image = "sun_monochrome.png",
                kind = "sprite",
                w = 256,
                h = 256,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475
            }, {
                image = "hills3_monochrome.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "hills2_monochrome.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "hills1_monochrome.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            }, {
                image = "cloud_monochrome.png",
                kind = "cloud",
                w = 256,
                h = 128
            } },
        color = { 180, 180, 180 },
        evidence = "302-assets"
    },
    [44] = {
        name = "Frozen Cliffs",
        layers = { {
                image = "mtn_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "mtn_3.png",
                kind = "tile",
                w = 1104,
                h = 800,
                crop = true,
                rectScale = 0.5,
                parallax = 0.2
            }, {
                image = "mtn_2.png",
                kind = "tile",
                w = 516,
                h = 560,
                crop = true,
                parallax = 0.4
            }, {
                image = "mtn_1.png",
                kind = "tile",
                w = 587,
                h = 350,
                crop = true,
                parallax = 0.6
            }, {
                image = "cloud.png",
                kind = "cloud",
                w = 197,
                h = 111,
                crop = true
            } },
        effect = "snow",
        evidence = "302-assets"
    },
    [45] = {
        name = "Hospital",
        layers = { {
                image = "su_skybg.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "su_hill2.png",
                kind = "tile",
                w = 1100,
                h = 560,
                crop = true,
                rectScale = 0.5,
                scale = 0.25,
                parallax = 0.1
            }, {
                image = "su_hill3.png",
                kind = "tile",
                w = 888,
                h = 565,
                crop = true,
                scale = 0.5,
                parallax = 0.2
            }, {
                image = "su_skyline1.png",
                kind = "tile",
                w = 1000,
                h = 600,
                crop = true,
                scale = 0.5,
                parallax = 0.3
            }, {
                image = "su_skyline2.png",
                kind = "tile",
                w = 700,
                h = 700,
                crop = true,
                scale = 0.5,
                parallax = 0.4
            }, {
                image = "su_hill1.png",
                kind = "tile",
                w = 1000,
                h = 71,
                crop = true,
                scale = 0.5,
                parallax = 0.6
            } },
        evidence = "302-assets"
    },
    [46] = {
        name = "Bountiful",
        layers = { {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "b_hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "b_hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "b_hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "cloud",
                w = 197,
                h = 111,
                crop = true
            } },
        color = { 96, 215, 242 },
        evidence = "302-assets"
    },
    [47] = {
        name = "Meteor Shower",
        layers = { {
                image = "night_back.png",
                kind = "fill",
                w = 32,
                h = 29,
                crop = true,
                cropX = 0,
                cropY = 1,
                heightRatio = 0.8421052631578947,
                yRatio = -0.039473684210526314
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 200,
                palette = "pastel"
            }, {
                image = "moon.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.1,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2,
                tint = { 0, 0, 0 }
            } },
        effect = "meteor",
        evidence = "asset-inferred"
    },
    [48] = {
        name = "Stargazing",
        layers = { {
                image = "warp_back.png",
                kind = "fill",
                w = 32,
                h = 30,
                crop = true,
                cropX = 0,
                cropY = 1
            }, {
                image = "stars.png",
                kind = "stars",
                w = 64,
                h = 64,
                scale = 0.5
            } },
        evidence = "302-class"
    },
    [51] = {
        name = "Celebrity Hills",
        layers = { {
                image = "thxg_grow_bg.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "hills3_growtopia.png",
                kind = "tile",
                w = 1397,
                h = 705,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "hills2_growtopia.png",
                kind = "tile",
                w = 1397,
                h = 1024,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "hills1_growtopia.png",
                kind = "tile",
                w = 1397,
                h = 274,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            } },
        evidence = "asset-inferred"
    },
    [59] = {
        name = "Plaza",
        layers = { {
                image = "bg_pp_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_pp_cloudsmoonstars.png",
                kind = "tile",
                w = 1365,
                h = 1024,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_pp_mountains2.png",
                kind = "tile",
                w = 765,
                h = 388,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "bg_pp_cityfront1.png",
                kind = "tile",
                w = 1295,
                h = 736,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            } },
        evidence = "asset-inferred"
    },
    [60] = {
        name = "Nebula",
        layers = { {
                image = "bg_nb_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_nb_layer3.png",
                kind = "fill",
                w = 1596,
                h = 896,
                crop = true,
                cropX = 2,
                cropY = 2,
                rectScale = 0.5
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 110,
                palette = "pastel"
            }, {
                image = "bg_nb_layer1.png",
                kind = "fill",
                w = 1290,
                h = 1196,
                crop = true,
                cropX = 2,
                cropY = 2,
                rectScale = 0.5,
                alpha = 0.68
            }, {
                image = "bg_nb_layer2.png",
                kind = "tile",
                w = 765,
                h = 438,
                crop = true,
                sizing = "height",
                reference = 620,
                y = 0.86,
                parallax = 0.16,
                drift = -3,
                alpha = 0.9
            } },
        evidence = "hand-tuned"
    },
    [61] = {
        name = "Protostar Landing",
        layers = { {
                image = "bg_stp_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_stp_layer4.png",
                kind = "tile",
                w = 1365,
                h = 1024,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_stp_layer3.png",
                kind = "tile",
                w = 765,
                h = 437,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "bg_stp_layer2_1.png",
                kind = "tile",
                w = 1295,
                h = 1199,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            }, {
                image = "bg_stp_layer1.png",
                kind = "tile",
                w = 1295,
                h = 599,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.48
            } },
        evidence = "asset-inferred"
    },
    [62] = {
        name = "Dark Mountains",
        layers = { {
                image = "bg_dm_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_dm_layer4.png",
                kind = "tile",
                w = 1365,
                h = 1024,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_dm_layer3.png",
                kind = "tile",
                w = 765,
                h = 437,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "bg_dm_layer2.png",
                kind = "tile",
                w = 2591,
                h = 1201,
                crop = true,
                rectScale = 0.25,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            }, {
                image = "bg_dm_layer1.png",
                kind = "tile",
                w = 2591,
                h = 1202,
                crop = true,
                rectScale = 0.25,
                sizing = "height",
                reference = 1080,
                parallax = 0.48
            } },
        evidence = "asset-inferred"
    },
    [64] = {
        name = "Mt. Growmore",
        layers = { {
                image = "bg_mg_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_mg_layer3.png",
                kind = "tile",
                w = 1365,
                h = 1024,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_mg_layer2_1.png",
                kind = "tile",
                w = 1295,
                h = 1197,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "bg_mg_layer1.png",
                kind = "tile",
                w = 1295,
                h = 599,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            } },
        evidence = "asset-inferred"
    },
    [65] = {
        name = "Crack in Reality",
        layers = {
            {
                image = "night_back.png",
                kind = "fill",
                w = 32,
                h = 29,
                crop = true,
                cropX = 0,
                cropY = 1
            },
            {
                image = "bg_cir_layer8.png",
                kind = "tile",
                w = 480,
                h = 480,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            },
            {
                image = "bg_cir_layer7.png",
                kind = "tile",
                w = 596,
                h = 512,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            },
            {
                image = "bg_cir_layer6.png",
                kind = "tile",
                w = 534,
                h = 512,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            },
            {
                image = "bg_cir_layer5.png",
                kind = "tile",
                w = 521,
                h = 512,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.48
            },
            {
                image = "bg_cir_layer4.png",
                kind = "tile",
                w = 588,
                h = 512,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.6
            },
            {
                image = "bg_cir_layer3.png",
                kind = "tile",
                w = 596,
                h = 512,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.72
            },
            {
                image = "bg_cir_layer2.png",
                kind = "tile",
                w = 800,
                h = 900,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.84
            },
            {
                image = "bg_cir_layer1.png",
                kind = "tile",
                w = 800,
                h = 1024,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.96
            }
        },
        evidence = "asset-inferred"
    },
    [66] = {
        name = "Nian\'s Mountains",
        layers = { {
                image = "bg_lnynn_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_lnynn_layer3.png",
                kind = "tile",
                w = 2489,
                h = 500,
                crop = true,
                rectScale = 0.25,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_lnynn_layer2.png",
                kind = "tile",
                w = 1600,
                h = 831,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "bg_lnynn_layer1.png",
                kind = "tile",
                w = 2490,
                h = 501,
                crop = true,
                rectScale = 0.25,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            } },
        evidence = "asset-inferred"
    },
    [69] = {
        name = "Realm of Spirits",
        color = { 0, 69, 113 },
        layers = {
            {
                image = "bg_rlm_sky.png",
                kind = "fill",
                w = 32,
                h = 32,
                smooth = true
            },
            {
                image = "bg_rlm_layer8.png",
                kind = "fill",
                w = 1024,
                h = 770,
                crop = true,
                smooth = true
            },
            {
                image = "bg_rlm_layer7.png",
                kind = "tile",
                w = 1018,
                h = 288,
                crop = true,
                sizing = "height",
                reference = 651,
                y = 0,
                offsetY = 288,
                offsetPixels = -2,
                parallax = 0.08,
                smooth = true
            },
            {
                image = "bg_rlm_layer6.png",
                kind = "tile",
                w = 1018,
                h = 320,
                crop = true,
                sizing = "height",
                reference = 651,
                y = 0,
                offsetY = 320,
                offsetPixels = -2,
                parallax = 0.16,
                smooth = true
            },
            {
                image = "bg_rlm_layer5.png",
                kind = "tile",
                w = 1333,
                h = 770,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 853,
                y = 0,
                offsetY = 770,
                offsetPixels = -2,
                parallax = 0.24,
                smooth = true
            },
            {
                image = "bg_rlm_layer3.png",
                kind = "sprite",
                w = 596,
                h = 681,
                crop = true,
                sizing = "height",
                reference = 768,
                x = 0.5,
                y = 0,
                offsetY = -5,
                anchorX = 0.5,
                anchorY = 0,
                bobAmp = 4.8,
                bobPeriod = 4.4,
                smooth = true
            },
            {
                image = "bg_rlm_layer2.png",
                kind = "sprite",
                w = 549,
                h = 141,
                crop = true,
                sizing = "height",
                reference = 768,
                x = 0.5,
                y = 0.254,
                anchorX = 0,
                anchorY = 0,
                bobAmp = 4.8,
                bobPeriod = 4.4,
                bobCos = true,
                smooth = true
            },
            {
                image = "bg_rlm_layer1.png",
                kind = "tile",
                w = 1024,
                h = 448,
                crop = true,
                sizing = "height",
                reference = 655,
                offsetPixels = 2,
                parallax = 0.48,
                smooth = true
            }
        },
        evidence = "libfireflygtps.so:Background_RealmOfSpirits"
    },
    [70] = {
        name = "Black Hole",
        color = { 39, 17, 59 },
        layers = {
            {
                image = "bg_bh_sky.png",
                kind = "fill",
                w = 32,
                h = 32,
                smooth = true
            },
            {
                image = "bg_bh_sta.png",
                kind = "sprite",
                w = 1024,
                h = 1024,
                crop = true,
                rectScale = 0.5,
                x = 0.5,
                y = 0.34,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.5,
                rotation = 2,
                smooth = true
            },
            {
                image = "bg_bh_pivot.png",
                kind = "sprite",
                w = 498,
                h = 498,
                crop = true,
                cropX = 498,
                cropY = 0,
                x = 0.5,
                y = 0.34,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.5,
                smooth = true
            },
            {
                image = "bg_bh_pivot.png",
                kind = "sprite",
                w = 498,
                h = 498,
                crop = true,
                cropX = 0,
                cropY = 0,
                x = 0.5,
                y = 0.34,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.5,
                alphaPeriod = 12,
                alphaHold = true,
                smooth = true
            },
            {
                image = "bg_bh_ring1.png",
                kind = "sprite",
                w = 568,
                h = 568,
                crop = true,
                x = 0.5,
                y = 0.34,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.5,
                rotation = -6,
                smooth = true
            },
            {
                image = "bg_bh_ring2-4.png",
                kind = "sprite",
                w = 1122,
                h = 1122,
                crop = true,
                rectScale = 0.5,
                x = 0.5,
                y = 0.34,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.5,
                rotation = 4,
                smooth = true
            },
            {
                image = "bg_bh_ring3.png",
                kind = "sprite",
                w = 855,
                h = 865,
                crop = true,
                x = 0.5,
                y = 0.34,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.5,
                rotation = -2.4,
                smooth = true
            },
            {
                image = "bg_bh_hal.png",
                kind = "sprite",
                w = 995,
                h = 416,
                crop = true,
                cropX = 0,
                cropY = 0,
                x = 0.5,
                y = 0.34,
                offsetY = -59.5,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.5,
                smooth = true
            },
            {
                image = "bg_bh_hal.png",
                kind = "sprite",
                w = 995,
                h = 416,
                crop = true,
                cropX = 0,
                cropY = 416,
                x = 0.5,
                y = 0.34,
                offsetY = -59.5,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.5,
                alphaPeriod = 12,
                alphaHold = true,
                smooth = true
            },
            {
                image = "bg_bh_fx.png",
                kind = "sprite",
                w = 344,
                h = 60,
                crop = true,
                cropX = 344,
                cropY = 0,
                x = 0.5,
                y = 0.34,
                offsetX = 105,
                offsetY = 15,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.5,
                baseRotation = 14,
                sway = 4.6,
                swayPeriod = 12,
                smooth = true
            }
        },
        evidence = "libfireflygtps.so:Background_BlackHole"
    },
    [71] = {
        name = "Rainin\' Gems",
        layers = { {
                image = "sun.png",
                kind = "sprite",
                w = 161,
                h = 159,
                x = 0.7,
                y = 0.1,
                scale = 0.5300207039337475,
                crop = true
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0, 0.2 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills3.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.2,
                offsetY = -46,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.2, 0.4 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills2.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.4,
                offsetY = 60,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.4, 0.6 },
                tintType = 0,
                count = 50,
                crop = true
            }, {
                image = "hills1.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.6,
                offsetY = 0,
                offsetPixels = 2
            }, {
                image = "cloud.png",
                kind = "clouds",
                w = 197,
                h = 111,
                band = { 0.6, 1 },
                tintType = 0,
                count = 50,
                crop = true
            } },
        color = { 96, 215, 242 },
        effect = "item",
        itemId = 112,
        evidence = "asset-inferred"
    },
    [72] = {
        name = "Holiday Haven",
        layers = { {
                image = "bg_hhvn_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_hhvn_layer4.png",
                kind = "tile",
                w = 1024,
                h = 470,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_hhvn_layer3.png",
                kind = "tile",
                w = 1011,
                h = 512,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "bg_hhvn_layer2.png",
                kind = "tile",
                w = 1024,
                h = 517,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            }, {
                image = "bg_hhvn_layer1.png",
                kind = "tile",
                w = 1024,
                h = 362,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.48
            } },
        evidence = "asset-inferred"
    },
    [76] = {
        name = "Atlantis",
        layers = { {
                image = "bg_NWM_bg.png",
                kind = "fill",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5
            }, {
                image = "bg_NWM_RaysBack.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_NWM_castle.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "bg_NWM_frontRock.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            }, {
                image = "bg_NWM_frontLayer.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.48
            }, {
                image = "bg_NWM_RaysFront.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.6
            } },
        evidence = "asset-inferred"
    },
    [77] = {
        name = "Pinuski\'s Petal Purrfect Haven",
        layers = { {
                image = "bg_PPH_bg.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_PPH_BT.png",
                kind = "tile",
                w = 1920,
                h = 1077,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_PPH_frontRiver01.png",
                kind = "tile",
                w = 1920,
                h = 1024,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "bg_PPH_frontLayer01.png",
                kind = "tile",
                w = 1920,
                h = 459,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            }, {
                image = "bg_PPH_frontLayer02.png",
                kind = "sprite",
                w = 1350,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                x = 0,
                y = 0,
                anchorX = 0,
                anchorY = 0
            }, {
                image = "bg_PPH_frontLayer02.png",
                kind = "sprite",
                w = 570,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                x = 1,
                y = 0,
                anchorX = 1,
                anchorY = 0,
                cropX = 1350
            } },
        evidence = "asset-inferred"
    },
    [79] = {
        name = "Dragon\'s Keep",
        layers = { {
                image = "WM-Draconic_Layer8.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "WM-Draconic_Layer7.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "WM-Draconic_Layer6.png",
                kind = "tile",
                w = 892,
                h = 1024,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "WM-Draconic_Layer5.png",
                kind = "tile",
                w = 957,
                h = 1024,
                crop = true,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            }, {
                image = "WM-Draconic_Layer4.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.48
            }, {
                image = "WM-Draconic_Layer3.png",
                kind = "tile",
                w = 1803,
                h = 1014,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.6
            }, {
                image = "WM-Draconic_Layer1.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5,
                sizing = "height",
                reference = 1080,
                parallax = 0.72
            } },
        evidence = "asset-inferred"
    },
    [90] = {
        name = "Abyssal Delve",
        layers = { {
                image = "dungeon_weather_sky.png",
                kind = "fill",
                w = 32,
                h = 128
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 85,
                palette = "pastel"
            }, {
                image = "dungeon_weather_moon.png",
                kind = "sprite",
                w = 128,
                h = 128,
                x = 0.78,
                y = 0.18,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.92,
                pulseAmp = 0.03,
                pulsePeriod = 6
            }, {
                image = "dungeon_weather_clouds.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.08,
                y = 0,
                offsetY = 136,
                drift = -1.8,
                alpha = 0.85
            }, {
                image = "dungeon_weather_far.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.16,
                offsetY = -12,
                offsetPixels = 2
            }, {
                image = "dungeon_weather_mid.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.34,
                offsetPixels = 2
            }, {
                image = "dungeon_weather_mist.png",
                kind = "tile",
                w = 512,
                h = 96,
                parallax = 0.5,
                drift = -6,
                alpha = 0.82,
                offsetPixels = 2
            } },
        color = { 10, 7, 24 },
        effect = "abyssEmbers",
        particleSheet = "dungeon_weather_embers.png",
        particleCols = 4,
        particleCell = 16,
        ambient = "audio/wind_loop",
        evidence = "custom-codixel"
    },
    [91] = {
        name = "Dream\'s Edge",
        layers = { {
                image = "dreamedge_sky.png",
                kind = "fill",
                w = 32,
                h = 128
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 95,
                palette = "pastel"
            }, {
                image = "dreamedge_clouds.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.06,
                y = 0.62,
                offsetY = 0,
                drift = -2.2,
                alpha = 0.92
            }, {
                image = "dreamedge_far.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.14,
                offsetY = -4,
                offsetPixels = 2
            }, {
                image = "dreamedge_sun.png",
                kind = "sprite",
                w = 192,
                h = 128,
                x = 0.5,
                y = 0.62,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 1.18,
                pulseAmp = 0.035,
                pulsePeriod = 5.5
            }, {
                image = "dreamedge_mid.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.3,
                offsetPixels = 2
            }, {
                image = "dreamedge_mist.png",
                kind = "tile",
                w = 512,
                h = 96,
                parallax = 0.44,
                y = 0.86,
                drift = -5,
                alpha = 0.72,
                offsetPixels = 2
            } },
        color = { 10, 16, 48 },
        effect = "dreamMeteors",
        particleSheet = "dreamedge_meteors.png",
        particleCols = 4,
        particleW = 16,
        particleH = 64,
        particleZIndex = 13,
        evidence = "custom-codixel"
    },
    [92] = {
        name = "Vortex of Genesis",
        layers = { {
                image = "amphoreus_sky.png",
                kind = "fill",
                w = 32,
                h = 128
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 105,
                palette = "pastel"
            }, {
                image = "amphoreus_vortex_outer.png",
                kind = "sprite",
                w = 256,
                h = 256,
                x = 0.5,
                y = 0.48,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 1.15,
                rotation = 6
            }, {
                image = "amphoreus_vortex_core.png",
                kind = "sprite",
                w = 192,
                h = 192,
                x = 0.5,
                y = 0.49,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 1,
                rotation = -11,
                pulseAmp = 0.035,
                pulsePeriod = 5.2
            }, {
                image = "amphoreus_arc.png",
                kind = "sprite",
                w = 512,
                h = 256,
                x = 0.5,
                y = 0.43,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 1,
                pulseAmp = 0.008,
                pulsePeriod = 7
            }, {
                image = "amphoreus_cavern.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.06,
                y = 0,
                offsetY = 128,
                offsetPixels = -2
            }, {
                image = "amphoreus_sea.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.14,
                offsetPixels = 2
            } },
        color = { 12, 26, 66 },
        effect = "amphoreusMotes",
        particleSheet = "amphoreus_motes.png",
        particleCols = 4,
        particleCell = 16,
        particleZIndex = 15,
        evidence = "custom-codixel"
    },
    [93] = {
        name = "Elysian Realm",
        layers = { {
                image = "elysian_sky.png",
                kind = "fill",
                w = 32,
                h = 128
            }, {
                image = "elysian_clouds.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.05,
                y = 0.56,
                offsetY = 0,
                drift = -2.4,
                alpha = 0.88
            }, {
                image = "elysian_glow.png",
                kind = "sprite",
                w = 192,
                h = 128,
                x = 0.56,
                y = 0.52,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 1.25,
                pulseAmp = 0.04,
                pulsePeriod = 5.5
            }, {
                image = "elysian_far.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.14,
                offsetPixels = 2
            }, {
                image = "elysian_mid.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.28,
                offsetPixels = 2
            }, {
                image = "elysian_wisteria.png",
                kind = "tile",
                w = 512,
                h = 128,
                parallax = 0.08,
                y = 0,
                offsetY = 128,
                offsetPixels = -2
            } },
        color = { 246, 152, 206 },
        effect = "elysianPetals",
        particleSheet = "elysian_petals.png",
        particleCols = 4,
        particleCell = 16,
        particleZIndex = 15,
        evidence = "custom-codixel"
    },
    [94] = {
        name = "Ex Nihilo",
        layers = { {
                image = "exnihilo_sky.png",
                kind = "fill",
                w = 32,
                h = 128
            }, {
                image = "stars.png",
                kind = "nightstars",
                w = 64,
                h = 64,
                frame = 16,
                count = 75,
                palette = "pastel"
            }, {
                image = "exnihilo_ocean.png",
                kind = "tile",
                w = 512,
                h = 256,
                parallax = 0.08,
                scaleY = 1.38,
                offsetPixels = 2
            }, {
                image = "exnihilo_aura.png",
                kind = "sprite",
                w = 256,
                h = 256,
                x = 0.5,
                y = 0.25,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 1.02,
                pulseAmp = 0.04,
                pulsePeriod = 5.5
            }, {
                image = "exnihilo_sanctum.png",
                kind = "sprite",
                w = 512,
                h = 256,
                x = 0.5,
                y = 0.36,
                anchorX = 0.5,
                anchorY = 0.5,
                scale = 0.94
            } },
        color = { 8, 16, 30 },
        effect = "goldenLeaves",
        particleSheet = "exnihilo_leaves.png",
        particleCols = 4,
        particleCell = 16,
        particleZIndex = 15,
        evidence = "custom-codixel"
    },
    [95] = {
        name = "Emerald City",
        layers = { {
                image = "bg_EC_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_EC_mountain.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                parallax = 0.06
            }, {
                image = "bg_EC_castle.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_EC_cloud.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                parallax = 0.1,
                drift = -6
            }, {
                image = "bg_EC_foreground.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                parallax = 0.3
            } },
        color = { 147, 210, 211 },
        evidence = "asset-inferred"
    },
    [96] = {
        name = "Black Digital Rain",
        layers = { {
                image = "bg_black_digital_rain.png",
                kind = "fill",
                w = 512,
                h = 512
            } },
        effect = "digital",
        digitalColor = { 196, 178, 255 },
        color = { 19, 11, 36 },
        evidence = "asset-inferred"
    },
    [97] = {
        name = "Concert Lights",
        layers = {
            {
                image = "bg_cl_sky1.png",
                kind = "fill",
                w = 32,
                h = 30,
                crop = true,
                tint = { 201, 160, 221 },
                alpha = 0.55
            },
            {
                image = "bg_cl_dots1.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                tint = { 144, 190, 218 },
                alpha = 0.75,
                alphaPeriod = 1.6,
                alphaHold = true
            },
            {
                image = "bg_cl_dots2.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                tint = { 232, 140, 214 },
                alpha = 0.75,
                alphaPeriod = 1.6,
                alphaHold = true,
                alphaPhase = 0.8
            },
            {
                image = "bg_cl_rays1.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                tint = { 255, 150, 226 },
                alpha = 1,
                alphaPeriod = 3,
                alphaPhase = 0
            },
            {
                image = "bg_cl_rays2.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                tint = { 150, 220, 255 },
                alpha = 1,
                alphaPeriod = 3,
                alphaPhase = 1.5
            }
        },
        color = { 36, 14, 60 },
        evidence = "asset-inferred"
    },
    [98] = {
        name = "Ancestral Plane",
        layers = { {
                image = "bg_acwm_laye05.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_acwm_laye04.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                parallax = 0.06
            }, {
                image = "bg_acwm_laye03.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                parallax = 0.12
            }, {
                image = "bg_acwm_laye02.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                parallax = 0.24
            }, {
                image = "bg_acwm_laye01.png",
                kind = "tile",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                parallax = 0.36
            } },
        color = { 33, 21, 59 },
        evidence = "asset-inferred"
    },
    [99] = {
        name = "South Pole WinterFest",
        layers = { {
                image = "bg_SP_sky.png",
                kind = "fill",
                w = 32,
                h = 32
            }, {
                image = "bg_SP_globe.png",
                kind = "sprite",
                w = 1920,
                h = 1080,
                crop = true,
                rectScale = 0.5333333333333333,
                sizing = "height",
                reference = 1080,
                x = 0.5,
                y = 1,
                anchorX = 0.5,
                anchorY = 1
            } },
        color = { 17, 21, 156 },
        effect = "snow",
        evidence = "asset-inferred"
    }
};
v1.ItemToWeather = table.freeze({
    [932] = 4,
    [934] = 2,
    [946] = 3,
    [984] = 5,
    [1210] = 8,
    [1364] = 11,
    [1490] = 10,
    [1750] = 15,
    [2046] = 17,
    [2284] = 18,
    [2744] = 19,
    [3252] = 20,
    [3446] = 21,
    [3534] = 22,
    [3694] = 24,
    [3832] = 29,
    [4242] = 30,
    [4486] = 31,
    [4776] = 32,
    [4892] = 33,
    [5000] = 34,
    [5112] = 35,
    [5654] = 36,
    [5716] = 37,
    [6854] = 42,
    [7644] = 44,
    [8836] = 48,
    [8896] = 47,
    [10286] = 51,
    [6280] = 41,
    [5958] = 38,
    [11880] = 59,
    [12054] = 60,
    [12056] = 61,
    [12408] = 62,
    [12844] = 64,
    [13004] = 65,
    [13070] = 66,
    [13640] = 69,
    [13690] = 70,
    [14032] = 71,
    [14094] = 72,
    [14598] = 76,
    [14802] = 77,
    [15150] = 79,
    [15240] = 95,
    [15802] = 96,
    [16850] = 96,
    [16094] = 97,
    [16812] = 98,
    [16908] = 99,
    [17298] = 91,
    [17300] = 92,
    [17302] = 93,
    [17304] = 94
});

function v1.Get(p3: number) -- Line: 81
    -- upvalues: u2 (copy)
    return u2[p3];
end;

function v1.IsSupported(p4: number) -- Line: 84
    -- upvalues: u2 (copy)
    return u2[p4] ~= nil;
end;

return v1;