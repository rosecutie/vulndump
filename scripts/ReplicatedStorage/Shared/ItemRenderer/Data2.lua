-- Decompiled with Potassium's decompiler.

return {
    ["blackultravioletwings.xml"] = {
        sp = {
            ColorWingSprite = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 2
            },
            ShardsSprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 11
            },
            SmokeSprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 11
            },
            TrailSprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 11
            },
            WingSprite = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 2
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "randomPosAnim",
                sprite = "ColorWingSprite",
                time = 1000,
                loop = true,
                auto = true,
                curves = { {
                        name = "pos",
                        kf = { { 0, 1.5, 1.5 }, { 0.2, 1.5, 1.5 }, { 0.2, -1.5, -1.5 }, { 0.4, -1.5, -1.5 }, { 0.4, 1.5, -1.5 }, { 0.6, 1.5, -1.5 }, { 0.6, -1.5, 1.5 }, { 0.8, -1.5, 1.5 }, { 0.8, 1.5, -1.5 }, { 1, 1.5, -1.5 }, { 1, 1.5, 1.5 } }
                    } }
            },
            {
                t = "SequenceAnimation",
                name = "glitch_sequence",
                loop = true,
                auto = true,
                seq = { {
                        t = "SpriteAnimation",
                        sprite = "WingSprite",
                        frames = { { 19, 2 } }
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "SpriteAnimation",
                        sprite = "WingSprite",
                        time = 200,
                        frames = { { 20, 2 }, { 21, 2 } }
                    }, {
                        t = "SpriteAnimation",
                        sprite = "WingSprite",
                        frames = { { 19, 2 } }
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "SpriteAnimation",
                        sprite = "WingSprite",
                        frames = { { 22, 2 } }
                    }, {
                        t = "DelayAnimation"
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "ShardsAnimation",
                sprite = "ShardsSprite",
                time = 200,
                frames = { { 11, 11 }, { 12, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "SmokeAnimation",
                sprite = "SmokeSprite",
                time = 800,
                frames = { { 13, 11 }, { 14, 11 }, { 15, 11 }, { 16, 11 }, { 17, 11 }, { 18, 11 }, { 19, 11 }, { 20, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "multiColourAnim",
                sprite = "ColorWingSprite",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 27, 2 }, { 28, 2 } }
            }
        },
        sm = { {
                name = "FallState",
                states = { "Fall", "NotFall" },
                tr = { {
                        from = "Fall",
                        to = "NotFall",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                } }
                        }
                    }, {
                        from = "NotFall",
                        to = "Fall",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    } }
            }, {
                name = "IdleState",
                states = { "Idle", "NotIdle" },
                tr = { {
                        from = "Idle",
                        to = "NotIdle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "NotIdle",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    } }
            } },
        opt = {
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true
        },
        ps = {
            LeftWingAnimatedSmokeStatic = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -22, -15 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        } }
                }
            },
            LeftWingShards = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -20 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "ShardsSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -7, -4 },
                            max = { 7, 4 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 20 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            LeftWingStaticSmoke = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -10 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "TrailSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.5, 0.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        } }
                }
            },
            LeftWingTrailSmoke = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -15 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "TrailSprite"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.3, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 0.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            RightWingAnimatedSmokeStatic = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 22, -15 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            RightWingShards = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -20 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "ShardsSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -7, -4 },
                            max = { 7, 4 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 20 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            RightWingStaticSmoke = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -10 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "TrailSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.5, 0.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        } }
                }
            },
            RightWingTrailSmoke = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -15 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "TrailSprite"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.3, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 0.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            }
        },
        rr = {
            OnDrawCustomOutline = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = "getCurrent",
                            brightness = "getCurrent",
                            contrast = "getCurrent"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = "getCurrent"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = 1.5,
                            brightness = 0.8,
                            contrast = 0.15
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "BACKPACK",
                            seedFG = false
                        }
                    }, {
                        t = "AvatarOutline"
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = "reset",
                            brightness = "reset",
                            contrast = "reset"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = "reset"
                        }
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "ColorWingSprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        shadow = false,
                        off = { -4, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "ColorWingSprite",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        shadow = false,
                        off = { 4, -16 },
                        flip = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "WingSprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { -4, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "WingSprite",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 4, -16 },
                        flip = { 1, 0 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "IdleState.NotIdle",
                        name = "LeftWingTrailSmoke"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IdleState.NotIdle",
                        name = "RightWingTrailSmoke"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "LeftWingShards"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "RightWingShards"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IdleState.Idle",
                        name = "LeftWingStaticSmoke"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IdleState.Idle",
                        name = "RightWingStaticSmoke"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "LeftWingAnimatedSmokeStatic"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "RightWingAnimatedSmokeStatic"
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "LeftWingTrailSmoke"
                    }, {
                        t = "ParticleSystemRender",
                        name = "RightWingTrailSmoke"
                    }, {
                        t = "ParticleSystemRender",
                        name = "LeftWingStaticSmoke"
                    }, {
                        t = "ParticleSystemRender",
                        name = "RightWingStaticSmoke"
                    }, {
                        t = "ParticleSystemRender",
                        name = "LeftWingAnimatedSmokeStatic"
                    }, {
                        t = "ParticleSystemRender",
                        name = "RightWingAnimatedSmokeStatic"
                    }, {
                        t = "ParticleSystemRender",
                        name = "LeftWingShards"
                    }, {
                        t = "ParticleSystemRender",
                        name = "RightWingShards"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "RightWingAnimatedSmokeStatic"
                    }, {
                        t = "ParticleSystemOff",
                        name = "LeftWingAnimatedSmokeStatic"
                    }, {
                        t = "ParticleSystemOff",
                        name = "LeftWingTrailSmoke"
                    }, {
                        t = "ParticleSystemOff",
                        name = "RightWingTrailSmoke"
                    }, {
                        t = "ParticleSystemOff",
                        name = "LeftWingStaticSmoke"
                    }, {
                        t = "ParticleSystemOff",
                        name = "RightWingStaticSmoke"
                    }, {
                        t = "ParticleSystemOff",
                        name = "LeftWingShards"
                    }, {
                        t = "ParticleSystemOff",
                        name = "RightWingShards"
                    } }
            }
        }
    },
    ["bloatedbullfrogballoon.xml"] = {
        sp = {
            PunchFireSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 30
            },
            s_ballons = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 29
            }
        },
        an = {
            {
                t = "CurveAnimationVec3",
                name = "RightballonMoveStationary",
                time = 5000,
                loop = true,
                onState = "Floating.Right",
                curves = { {
                        name = "baloonOffset",
                        kf = { { 0, -48, -32, 0 }, { 0.5, -24, -32, 0 }, { 1, -48, -32, 0 } }
                    } }
            },
            {
                t = "CurveAnimationVec3",
                name = "LeftballonMoveStationary",
                time = 5000,
                loop = true,
                onState = "Floating.Left",
                curves = { {
                        name = "baloonOffset",
                        kf = { { 0, 48, -32, 0 }, { 0.5, 24, -32, 0 }, { 1, 48, -32, 0 } }
                    } }
            },
            {
                t = "InterpolationVec3Animation",
                name = "ballonMove",
                time = 30000,
                loop = false,
                onState = "Action.Move",
                var = "balloonPositionVariable",
                tVar = "playerPositionVariable",
                offVar = "baloonOffsetEmpty"
            },
            {
                t = "InterpolationVec3Animation",
                name = "ballonFloat",
                time = 30000,
                loop = true,
                onState = "Action.None",
                var = "balloonPositionVariable",
                tVar = "playerPositionVariable",
                offVar = "baloonOffset"
            },
            {
                t = "SpriteAnimation",
                name = "a_ballons_fire",
                sprite = "PunchFireSprite",
                time = 100,
                frames = { { 6, 30 }, { 7, 30 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ballons_idle",
                sprite = "s_ballons",
                time = 100,
                onAction = "IDLE|FALL|WALK|JUMP|JUMPSTART|JUMPDOUBLE",
                frames = { { 6, 29 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ballons_punch",
                sprite = "s_ballons",
                time = 100,
                onAction = "PUNCH",
                frames = { { 7, 29 } }
            }
        },
        sm = {
            {
                name = "Floating",
                states = { "None", "Left", "Right" },
                tr = { {
                        from = "Left|Right",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "DIE"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        from = "None|Right",
                        to = "Left",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsFacingLeft",
                                    v = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        from = "None|Left",
                        to = "Right",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsFacingLeft",
                                    v = false
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    } }
            },
            {
                name = "Facing",
                states = { "Left", "Right" },
                tr = { {
                        from = "Right",
                        to = "Left",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Left",
                        to = "Right",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            },
            {
                name = "Action",
                states = { "Dead", "None", "Move" },
                tr = { {
                        from = "Dead|Move",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        from = "None|Move",
                        to = "Dead",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        from = "Dead|None",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    } }
            }
        },
        opt = {
            IncludeAllActions = true,
            UseActionsWithStates = true,
            DefaultRenderMannequinHandItem = false
        },
        var = {
            baloonOffsetEmpty = { 0, 0, 0 },
            baloonOffset = { -32, -32, 0 },
            baloonOffsetRight = { -32, -32, 0 },
            baloonOffsetLeft = { 32, -32, 0 },
            playerPositionVariable = { 0, 0, 0 },
            balloonPositionVariable = { 0, 0, 0 },
            balloonPositionVariableTemp = { 0, 0, 0 },
            handSpotVariable = { 0, 0, 0 },
            facingVariable = { 1, 1, 1 },
            punchFacing = { 1, 1, 1 },
            ropeEnd = { 0, 0, 0 },
            ropeEndOffset = { 0, -10, 0 },
            ropeEndOffsetRight = { 7.9, -12.1, 0 },
            ropeEndOffsetLeft = { -7.9, -12.1, 0 },
            sittingOffset = { 0, 0, 0 },
            localScale = { 1, 1, 1 },
            mannequinBaloonPos = { -30, -27.1, 0 },
            mannequinBaloonOffset = { -21.75, -39.05, 1 },
            mannequinBaloonHandOffset = { -7.1, -6.5, 1 }
        },
        ps = {
            PunchFire = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 6.1, 10 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.001,
                            max = 0.005
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    autoLifeTimeToTarget = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "PunchFireSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.2 }, { 0.8, 0.1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 0.3 }, { 1, 1, 1 } }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -5,
                            aMax = 5,
                            rMin = 150,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            OnEnteredToWorld = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "balloonPositionVariable",
                        rhs = "playerPositionVariable",
                        op = "Set"
                    } }
            },
            OnRespawned = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "balloonPositionVariable",
                        rhs = "playerPositionVariable",
                        op = "Set"
                    } }
            },
            OnItemEquipped = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "balloonPositionVariable",
                        rhs = "playerPositionVariable",
                        op = "Set"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            Update = {
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "Facing.Right",
                        lhs = "baloonOffsetEmpty",
                        rhs = "baloonOffsetRight",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "Facing.Left",
                        lhs = "baloonOffsetEmpty",
                        rhs = "baloonOffsetLeft",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "Facing.Right",
                        lhs = "ropeEndOffset",
                        rhs = "ropeEndOffsetRight",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "Facing.Left",
                        lhs = "ropeEndOffset",
                        rhs = "ropeEndOffsetLeft",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "ropeEndOffset",
                        rhs = "localScale",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "ropeEnd",
                        rhs = "balloonPositionVariable",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "ropeEnd",
                        rhs = "ropeEndOffset",
                        op = "Add"
                    }
                }
            },
            RenderHandItem = {
                val = "useWorldPos",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "sittingOffset"
                            }, {
                                t = "Translate",
                                v = "balloonPositionVariable"
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "ParticleSystemUpdate",
                                        onAction = "PUNCH",
                                        name = "PunchFire"
                                    } }
                            }, {
                                t = "SpriteRender",
                                name = "s_ballons",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                } }
                        }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "LineRender",
                                StartPointVariableName = "handSpotVariable",
                                EndPointVariableName = "ropeEnd",
                                color = { 235, 235, 235, 255 }
                            }, {
                                t = "ParticleSystemRender",
                                name = "PunchFire"
                            } }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "LineRender",
                        StartPointVariableName = "mannequinBaloonHandOffset",
                        EndPointVariableName = "mannequinBaloonOffset",
                        color = { 235, 235, 235, 255 }
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "Translate",
                        v = "mannequinBaloonPos"
                    }, {
                        t = "SpriteRender",
                        name = "s_ballons",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["bluered.xml"] = {
        sp = {
            Caine = {
                s = "bluered.png",
                w = 140,
                h = 124
            },
            p_effect = {
                s = "pbluered.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Caine_idle",
                sprite = "Caine",
                time = 6500,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 0, 0 }, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 5, 0 }, { 5, 0 }, { 5, 0 }, { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "Caine_walk",
                sprite = "Caine",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "Caine_jump",
                sprite = "Caine",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "Caine_fall",
                sprite = "Caine",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 3, 2 }, { 4, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "Caine_punch",
                sprite = "Caine",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            UserNameOffset = 60,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true,
            ShouldHover = true
        },
        ps = {
            puncheffect = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -22 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "p_effect"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        } }
                }
            }
        },
        rr = {
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "puncheffect"
                    } }
            },
            OnDrawCustomOutline = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = { 0.42, 0.42 }
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "Caine",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "puncheffect"
                    } }
            }
        }
    },
    ["bom.xml"] = {
        sp = {
            klee = {
                s = "bom.png",
                w = 124,
                h = 124
            },
            p_effect = {
                s = "bom1.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "klee_idle",
                sprite = "klee",
                time = 6500,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 8, 0 }, { 9, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "klee_walk",
                sprite = "klee",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "klee_jump",
                sprite = "klee",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "klee_fall",
                sprite = "klee",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 4, 2 }, { 5, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "klee_punch",
                sprite = "klee",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            UserNameOffset = 55,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            puncheffect = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -22 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "p_effect"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        } }
                }
            }
        },
        rr = {
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "puncheffect"
                    } }
            },
            OnDrawCustomOutline = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = { 0.8, 0.8 }
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "klee",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "puncheffect"
                    } }
            }
        }
    },
    ["bonebike.xml"] = {
        sp = {
            s_foot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 22
            },
            s_foot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 23
            },
            s_transform = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 7
            },
            s_punchFlash = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 8
            },
            s_tire = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 8
            },
            s_tireTrail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 8
            },
            s_transformSmoke = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 22
            },
            s_bikeBack = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 24
            },
            s_bikeFront = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 25
            },
            s_wings = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 8
            }
        },
        an = {
            {
                t = "InterpolationVec2Animation",
                name = "a_punchStart",
                time = 100,
                onState = "PunchAnim.Start",
                var = "calculatedPos",
                tVar = "target.pos"
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_punchContinue",
                time = 30,
                loop = true,
                onState = "PunchAnim.Continue",
                var = "calculatedPos",
                tVar = "target.pos"
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_punchEnd",
                time = 100,
                onState = "PunchAnim.End",
                var = "calculatedPos",
                tVar = "context.pos"
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_asdfStartL",
                time = 100,
                onState = "PunchAnim.Start",
                var = "tire.Offset.Left",
                tVal = { 0, 0 }
            },
            {
                t = "CurveAnimationVec2",
                name = "a_asdfContinueL",
                time = 400,
                loop = true,
                onState = "PunchAnim.Continue",
                curves = { {
                        name = "tire.Offset.Left",
                        kf = { { 0, 0, 0 }, { 0.5, -12, 0 }, { 1, 0, 0 } }
                    } }
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_dfyjrtEndL",
                time = 100,
                onState = "PunchAnim.End",
                var = "tire.Offset.Left",
                tVal = { -20, -32 }
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_asdfStartR",
                time = 100,
                onState = "PunchAnim.Start",
                var = "tire.Offset.Right",
                tVal = { 0, 0 }
            },
            {
                t = "CurveAnimationVec2",
                name = "a_asdfContinueR",
                time = 400,
                loop = true,
                onState = "PunchAnim.Continue",
                curves = { {
                        name = "tire.Offset.Right",
                        kf = { { 0, 0, 0 }, { 0.5, 12, 0 }, { 1, 0, 0 } }
                    } }
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_dfyjrtEndR",
                time = 100,
                onState = "PunchAnim.End",
                var = "tire.Offset.Right",
                tVal = { 20, -32 }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_tireRotationRight",
                time = 250,
                loop = true,
                onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                facing = "RIGHT",
                curves = { {
                        name = "tireAngle",
                        kf = { { 0, 0 }, { 1, 360 } }
                    } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_tireRotationLeft",
                time = 250,
                loop = true,
                onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                facing = "LEFT",
                curves = { {
                        name = "tireAngle",
                        kf = { { 0, 0 }, { 1, -360 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_wings",
                sprite = "s_wings",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 16, 8 }, { 17, 8 }, { 18, 8 }, { 19, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bikeBackMove",
                sprite = "s_bikeBack",
                time = 400,
                loop = true,
                onState = "Motion.Move",
                frames = { { 1, 24 }, { 2, 24 }, { 3, 24 }, { 4, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bikeFrontMove",
                sprite = "s_bikeFront",
                time = 400,
                loop = true,
                onState = "Motion.Move",
                frames = { { 1, 25 }, { 2, 25 }, { 3, 25 }, { 4, 25 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bikeBackIdle",
                sprite = "s_bikeBack",
                time = 400,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bikeFrontIdle",
                sprite = "s_bikeFront",
                time = 400,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 25 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Transform.Idle",
                frames = { { 0, 7 }, { 1, 7 }, { 2, 7 }, { 3, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_walk",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Transform.Walk",
                frames = { { 0, 7 }, { 1, 7 }, { 2, 7 }, { 3, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Transform.Jump",
                frames = { { 4, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_transform",
                time = 200,
                loop = true,
                onState = "Transform.Fall",
                frames = { { 8, 7 }, { 9, 7 }, { 10, 7 }, { 11, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Transform.Punch",
                frames = { { 0, 8 }, { 1, 8 }, { 2, 8 }, { 3, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_startPunch",
                sprite = "s_transform",
                time = 400,
                onState = "Transform.StartPunch",
                frames = { { 12, 7 }, { 13, 7 }, { 14, 7 }, { 15, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_tireTrail",
                sprite = "s_tireTrail",
                frames = { { 20, 8 }, { 21, 8 } }
            },
            {
                t = "CurveAnimationVec3",
                name = "a_Offset",
                time = 1000,
                loop = true,
                onState = "Float.Yes",
                curves = { {
                        name = "floatingOffset",
                        kf = { { 0, 0 }, { 0.5, 0, -10, 0 }, { 1, 0 } }
                    } }
            },
            {
                t = "CurveAnimationVec3",
                name = "a_OffsetAir",
                time = 700,
                loop = true,
                onState = "Float.No",
                curves = { {
                        name = "floatingOffset",
                        kf = { { 0, 0, 0, 0 } }
                    } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move" },
                tr = { {
                        from = "Move",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Move",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            },
            {
                name = "Transform",
                states = { "Idle", "Walk", "Jump", "Fall", "StartPunch", "Punch" },
                tr = {
                    {
                        from = "Walk|Fall|Punch|StartPunch|Jump",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Fall|Punch|StartPunch|Jump",
                        to = "Walk",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|Fall|Punch|StartPunch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Walk|Punch|StartPunch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|Jump|Fall",
                        to = "StartPunch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    },
                    {
                        from = "StartPunch",
                        to = "Punch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_startPunch"
                                } }
                        }
                    }
                }
            },
            {
                name = "IsTransformed",
                states = { "No", "Transition", "Yes" },
                tr = { {
                        from = "Transition",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Transition",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Transition",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "Transition",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    } }
            },
            {
                name = "Float",
                states = { "No", "Yes" },
                tr = { {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            },
            {
                name = "PunchAnim",
                states = { "Off", "Start", "Continue", "End" },
                tr = { {
                        from = "Off",
                        to = "Start",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Start",
                        to = "Continue",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "Continue",
                        to = "End",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "End",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    } }
            }
        },
        opt = {
            IncludeAllActions = true,
            AllowChangePunchType = true,
            ClothingOffsetFromShoes = -4,
            IgnorePunchTypeCheck = true,
            IsCar = true
        },
        var = {
            floatingOffset = { 0, 0, 0 },
            punchOffset = { 0, -16 },
            ["context.pos"] = { 0, 0 },
            ["target.pos"] = { 0, 0 },
            calculatedPos = { 0, 0 },
            tireAngle = 0,
            ["tire.Offset.Left"] = { -20, -32 },
            ["tire.Offset.Right"] = { 20, -32 }
        },
        ps = {
            ps_flash = {
                updateStage = "AddClothingParticles",
                updateState = "Transform.StartPunch",
                renderStage = "RenderTransform",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -36 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchFlash"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 0.6, 1.25, 1.25 }, { 1, 1.35, 1.35 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        } }
                }
            },
            p_flashShards = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Transition",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 32
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_transformSmoke"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -16 },
                            max = { 16, 16 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 20,
                            rMax = 60,
                            useFacing = false
                        } }
                }
            },
            p_flashShardsRespawn = {
                updateStage = "OnRespawned",
                updateState = "IsTransformed.Yes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 32
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_transformSmoke"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -16 },
                            max = { 16, 16 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 20,
                            rMax = 60,
                            useFacing = false
                        } }
                }
            },
            punch_particle_left = {
                secondary = "punch_particle_trail",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tire"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "tire.Offset.Left"
                        }, {
                            k = "Set",
                            n = "worldPos",
                            src = "calculatedPos"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "tireAngle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.04
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        } }
                }
            },
            punch_particle_right = {
                secondary = "punch_particle_trail",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tire"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "tire.Offset.Right"
                        }, {
                            k = "Set",
                            n = "worldPos",
                            src = "calculatedPos"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "tireAngle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.04
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        } }
                }
            },
            punch_particle_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 2
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.01
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tireTrail"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.35
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "ArithmethicOperation",
                        onState = "PunchAnim.Off",
                        lhs = "calculatedPos",
                        rhs = "context.pos",
                        op = "Set"
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 280
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 280
                        }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_RAPTOR_LEGS",
                                    slot = "PANTS"
                                }, {
                                    t = "IsRenderObjectFlag",
                                    v = "RENDER_OBJECT_FLAG_NO_FEET"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isInvisible"
                                } }
                        }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_foot1",
                                align = "DOWN_CENTER",
                                off = { 3, 0 }
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_foot2",
                                align = "DOWN_CENTER",
                                off = { 4, 0 }
                            } }
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "Translate",
                        v = "floatingOffset"
                    }, {
                        t = "SpriteRender",
                        name = "s_transform",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -8 }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        name = "punch_particle_left"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        name = "punch_particle_right"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_bikeFront",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 33, 4 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wings",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 0, 4 }
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_bikeBack",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { -31, 28 }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "punchOffset",
                        rhs = "0,-30",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "punchOffset.y",
                        rhs = "floatingOffset.y",
                        op = "Add"
                    } }
            }
        }
    },
    ["bowhairclip.xml"] = {
        sp = {
            s_bow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 22
            }
        },
        rr = {
            RenderBackHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_bow",
                        align = "DOWN_CENTER",
                        off = { 0, -15 }
                    } }
            }
        }
    },
    ["bubblewand.xml"] = {
        sp = {
            s_FrontArm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 25
            },
            s_punchBubbles = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 28
            },
            s_explosion = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 31
            },
            s_punchSplash = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 26
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_explosion",
                sprite = "s_explosion",
                time = 400,
                loop = false,
                frames = { { 29, 30 }, { 25, 31 }, { 26, 31 }, { 27, 31 } }
            } },
        sm = { {
                name = "Punch",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            IgnoreDefaultDamagedTileEffect = true,
            RenderFrontArmInTheFront = true
        },
        ps = {
            ps_punchBubbles = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.True",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 4, -18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchBubbles"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.1, 0.1 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.2,
                            max = 0.75
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.7
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -12, -11 },
                            max = { 12, 11 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 2,
                            offset = "targetPosOffset"
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_explosion = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        } }
                },
                pt = {
                    UseParentScale = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_explosion"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        } }
                }
            },
            ps_punchSplash = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        } }
                },
                pt = {
                    UseParentScale = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchSplash"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 25,
                            rMax = 50,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_FrontArm",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, 0 },
                        rotPt = { 0, 1 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Emotion",
                        sets = {
                            emotion = "SWIMMING"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -65
                        }
                    } }
            }
        }
    },
    ["bumpercar.xml"] = {
        sp = {
            s_cartFront = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 12
            },
            s_cartBack = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64,
                fx = 2,
                fy = 12
            },
            s_cartFront_Glow = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 12
            },
            s_cartBack_Glow = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64,
                fx = 3,
                fy = 12
            },
            s_trailSpark = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 8
            },
            s_trailSparks = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 14
            },
            s_trailSparksMannequin = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 14
            },
            s_trailSparksMannequin2 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 14
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "cartFront_glow_anim",
                sprite = "s_cartFront_Glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "cartBack_glow_anim",
                sprite = "s_cartBack_Glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_trailSpark",
                sprite = "s_trailSpark",
                frames = { { 9, 8 }, { 10, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_trailSparks",
                sprite = "s_trailSparks",
                time = 600,
                frames = { { 4, 14 }, { 5, 14 }, { 6, 14 }, { 7, 14 }, { 8, 14 }, { 9, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_trailSparksMan",
                sprite = "s_trailSparksMannequin",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 4, 14 }, { 5, 14 }, { 6, 14 }, { 7, 14 }, { 8, 14 }, { 9, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_trailSparksMan2",
                sprite = "s_trailSparksMannequin2",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 8, 14 }, { 6, 14 }, { 4, 14 }, { 7, 14 }, { 5, 14 }, { 9, 14 } }
            }
        },
        sm = { {
                name = "Motion",
                states = { "Idle", "Move" },
                tr = { {
                        from = "Move",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Move",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            } },
        opt = {
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = 2,
            UserNameOffset = 11,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsToRenderPants = false,
            IsRidingBird = true,
            IsVehicle = true
        },
        ps = {
            ps_trailFlash = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -12.8, -44 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trailSparks"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.75 }, { 0.6, 0.75 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.1, 0.1 }, { 1, 0.6, 0.6 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.55
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -15,
                            max = 15
                        } }
                }
            },
            ps_trailSparks = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -12.5, -46 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.04
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trailSpark"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.1,
                            max = 0.3
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.2,
                            max = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 180,
                            aMax = 360,
                            rMin = 20,
                            rMax = 50,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -300,
                            max = 300
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { 0.1, 0 },
                            max = { 16.1, 16.3 }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = {}
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_cartFront",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 2, -31 }
                    }, {
                        t = "SpriteRender",
                        name = "s_cartFront_Glow",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 2, -31 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_trailSparksMannequin",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { -12.8, -44 },
                        scale = { 0.4, 0.4 },
                        tint = { 255, 255, 255, 155 }
                    }, {
                        t = "SpriteRender",
                        name = "s_trailSparksMannequin2",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { -12.8, -44 },
                        scale = { 0.4, 0.4 },
                        tint = { 255, 255, 255, 155 }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_cartBack",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 2, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_cartBack_Glow",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 2, 1 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            }
        }
    },
    ["bunnymouth.xml"] = {
        sp = {
            item_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 12
            }
        },
        rr = {
            RenderFaceItem = {
                pre = true,
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        align = "DOWN_CENTER"
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        align = "DOWN_CENTER",
                        tint = { 255, 255, 255, 255 }
                    } }
            }
        }
    },
    ["burningpearlspinner.xml"] = {
        sp = {
            PunchFireSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 22
            },
            SmokeSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 22
            },
            SparkleSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 22
            },
            StickFireSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 22
            },
            StickPearlSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 22
            },
            StickSprite = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 6,
                fy = 2
            },
            TileHitSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 22
            }
        },
        an = {
            {
                t = "CurveAnimationVec4",
                name = "staff_rotation_anim_right",
                sprite = "StickSprite",
                time = 500,
                loop = true,
                onState = "PlayerAction.Move|PlayerAction.Dance",
                facing = "RIGHT",
                curves = { {
                        name = "staff_rotation",
                        kf = { { 0, 0, 0, 0, 1 }, { 1, -360, 0, 0, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec4",
                name = "staff_rotation_anim_left",
                sprite = "StickSprite",
                time = 500,
                loop = true,
                onState = "PlayerAction.Move|PlayerAction.Dance",
                facing = "LEFT",
                curves = { {
                        name = "staff_rotation",
                        kf = { { 0, 0, 0, 0, 1 }, { 1, 360, 0, 0, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec4",
                name = "staff_fixed_rotation",
                sprite = "StickSprite",
                time = 1,
                onState = "PlayerAction.Idle|PlayerAction.Punch",
                curves = { {
                        name = "staff_rotation",
                        kf = { { 0, 0, 0, 0, 1 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "random_smoke",
                sprite = "SmokeSprite",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 27, 22 }, { 28, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "random_sparkles",
                sprite = "SparkleSprite",
                frames = { { 29, 22 }, { 30, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "stick_fire_animation",
                sprite = "StickFireSprite",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 19, 22 }, { 20, 22 }, { 21, 22 }, { 22, 22 }, { 23, 22 }, { 24, 22 } }
            }
        },
        sm = {
            {
                name = "PlayerAction",
                states = { "Idle", "Punch", "Move", "Dance" },
                tr = {
                    {
                        from = "Idle|Punch|Dance",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_DAB",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_FLOSS",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Move|Punch|Dance",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_DAB",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_FLOSS",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Move|Idle|Dance",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    },
                    {
                        from = "Move|Idle|Punch",
                        to = "Dance",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DANCE"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_DAB"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_FLOSS"
                                } }
                        }
                    }
                }
            },
            {
                name = "TrailParticles",
                states = { "On", "Off" },
                tr = { {
                        from = "Off",
                        to = "On",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsSitting",
                                    v = false,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    } }
            }
        },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderFrontArmInTheFront = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true,
            IgnoreDefaultDamagedTileEffect = true,
            DefaultRenderMannequinHandItem = false
        },
        var = {
            staff_rotation = { 0, 0, 0, 1 },
            staff_offset = { 0, 8, 0 },
            fire_offset_right = { 16, 0, 0 },
            fire_offset_left = { -16, 0, 0 },
            fire_rotation = { 0, 0, 0, 1 },
            fire_offset_down = { 0, -4, 0 }
        },
        ps = {
            PunchFire = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 8, -18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.001,
                            max = 0.005
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    autoLifeTimeToTarget = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "PunchFireSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 0.3 }, { 1, 1.5, 2 } }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -5,
                            aMax = 5,
                            rMin = 150,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            },
            SmokeTrailLeft = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.25,
                            max = 0.5
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, 0 },
                            max = { 4, 0 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.25, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -20 },
                            max = { 0, -30 }
                        } }
                }
            },
            SmokeTrailLeftMove = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, 0 },
                            max = { 4, 0 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.25, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -20 },
                            max = { 0, -30 }
                        } }
                }
            },
            SmokeTrailRight = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.25,
                            max = 0.5
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, 0 },
                            max = { 4, 0 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.25, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -20 },
                            max = { 0, -30 }
                        } }
                }
            },
            SmokeTrailRightMove = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, 0 },
                            max = { 4, 0 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.25, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -20 },
                            max = { 0, -30 }
                        } }
                }
            },
            SparkleTrailLeft = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.07,
                            max = 0.14
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SparkleSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -20 },
                            max = { 0, -30 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -75,
                            max = 75
                        } }
                }
            },
            SparkleTrailLeftMove = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0,
                            max = 0.02
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SparkleSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -20 },
                            max = { 0, -30 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -75,
                            max = 75
                        } }
                }
            },
            SparkleTrailRight = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.07,
                            max = 0.14
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SparkleSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -20 },
                            max = { 0, -30 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -75,
                            max = 75
                        } }
                }
            },
            SparkleTrailRightMove = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0,
                            max = 0.02
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SparkleSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -20 },
                            max = { 0, -30 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -75,
                            max = 75
                        } }
                }
            },
            TileHitParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "TileHitSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = -6,
                            max = 6
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.6,
                            max = 0.8
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = -180,
                            rMin = 100,
                            rMax = 150,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        } }
                }
            }
        },
        rr = {
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Emotion",
                        sets = {
                            emotion = "SWIMMING"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -40
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 0
                        }
                    } }
            },
            RenderHandItem = {
                acts = {
                    {
                        t = "Translate",
                        v = "staff_offset"
                    },
                    {
                        t = "Rotate",
                        onState = "PlayerAction.Punch|PlayerAction.Idle",
                        v = "staff_rotation"
                    },
                    {
                        t = "Rotate",
                        onState = "PlayerAction.Move|PlayerAction.Dance",
                        v = "staff_rotation",
                        force = true
                    },
                    {
                        t = "SpriteRender",
                        name = "StickSprite",
                        blend = "PREMULTIPLIED_ALPHA"
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    },
                    {
                        t = "Group",
                        acts = {
                            {
                                t = "Translate",
                                v = "fire_offset_right"
                            },
                            {
                                t = "Rotate",
                                v = "fire_rotation",
                                force = true
                            },
                            {
                                t = "Group",
                                onState = "PlayerAction.Idle|PlayerAction.Move|PlayerAction.Dance",
                                acts = { {
                                        t = "Translate",
                                        v = "fire_offset_down"
                                    }, {
                                        t = "SpriteRender",
                                        name = "StickFireSprite",
                                        blend = "ADDITIVE",
                                        shadow = false
                                    } }
                            },
                            {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsVariableBool",
                                            v = true,
                                            n = "isMannequin"
                                        } }
                                }
                            },
                            {
                                t = "ParticleSystemUpdate",
                                onState = "PlayerAction.Idle|PlayerAction.Dance",
                                name = "SmokeTrailRight"
                            },
                            {
                                t = "ParticleSystemUpdate",
                                onState = "PlayerAction.Idle|PlayerAction.Dance",
                                name = "SparkleTrailRight"
                            },
                            {
                                t = "ParticleSystemUpdate",
                                onState = "PlayerAction.Move",
                                name = "SmokeTrailRightMove"
                            },
                            {
                                t = "ParticleSystemUpdate",
                                onState = "PlayerAction.Move",
                                name = "SparkleTrailRightMove"
                            },
                            {
                                t = "ParticleSystemRender",
                                onState = "PlayerAction.Idle|PlayerAction.Dance",
                                name = "SmokeTrailRight"
                            },
                            {
                                t = "ParticleSystemRender",
                                onState = "PlayerAction.Idle|PlayerAction.Dance",
                                name = "SparkleTrailRight"
                            },
                            {
                                t = "ParticleSystemRender",
                                onState = "PlayerAction.Move",
                                name = "SmokeTrailRightMove"
                            },
                            {
                                t = "ParticleSystemRender",
                                onState = "PlayerAction.Move",
                                name = "SparkleTrailRightMove"
                            }
                        }
                    },
                    {
                        t = "SpriteRender",
                        name = "StickPearlSprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 16, 0 },
                        scale = { 0.8, 0.8 }
                    },
                    {
                        t = "Group",
                        acts = {
                            {
                                t = "Translate",
                                v = "fire_offset_left"
                            },
                            {
                                t = "Rotate",
                                v = "fire_rotation",
                                force = true
                            },
                            {
                                t = "Group",
                                onState = "PlayerAction.Idle|PlayerAction.Move|PlayerAction.Dance",
                                acts = { {
                                        t = "Translate",
                                        v = "fire_offset_down"
                                    }, {
                                        t = "SpriteRender",
                                        name = "StickFireSprite",
                                        blend = "ADDITIVE",
                                        shadow = false
                                    } }
                            },
                            {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsVariableBool",
                                            v = true,
                                            n = "isMannequin"
                                        } }
                                }
                            },
                            {
                                t = "ParticleSystemUpdate",
                                onState = "PlayerAction.Idle|PlayerAction.Dance",
                                name = "SmokeTrailLeft"
                            },
                            {
                                t = "ParticleSystemUpdate",
                                onState = "PlayerAction.Idle|PlayerAction.Dance",
                                name = "SparkleTrailLeft"
                            },
                            {
                                t = "ParticleSystemUpdate",
                                onState = "PlayerAction.Move",
                                name = "SmokeTrailLeftMove"
                            },
                            {
                                t = "ParticleSystemUpdate",
                                onState = "PlayerAction.Move",
                                name = "SparkleTrailLeftMove"
                            },
                            {
                                t = "ParticleSystemRender",
                                onState = "PlayerAction.Idle|PlayerAction.Dance",
                                name = "SmokeTrailLeft"
                            },
                            {
                                t = "ParticleSystemRender",
                                onState = "PlayerAction.Idle|PlayerAction.Dance",
                                name = "SparkleTrailLeft"
                            },
                            {
                                t = "ParticleSystemRender",
                                onState = "PlayerAction.Move",
                                name = "SmokeTrailLeftMove"
                            },
                            {
                                t = "ParticleSystemRender",
                                onState = "PlayerAction.Move",
                                name = "SparkleTrailLeftMove"
                            }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "PlayerAction.Idle|PlayerAction.Move|PlayerAction.Dance",
                        name = "StickPearlSprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -16, 0 },
                        scale = { 0.8, 0.8 }
                    }
                }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "PlayerAction.Punch",
                        name = "PunchFire"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "TileHitParticle"
                    } }
            }
        },
        ts = {
            RenderObjectName = "BurningPearlSpinnerTileStamp",
            RenderDefaultCracks = true
        }
    },
    ["busterbrush.xml"] = {
        sp = {
            equip_sprite = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 1,
                fy = 5
            },
            fall_sprite = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 1,
                fy = 6
            },
            slash_sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64
            },
            trail_drops_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 9
            },
            block_hit_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 9
            },
            punch_projectile_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 9
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "slash_animation",
                sprite = "slash_sprite",
                time = 175,
                loop = true,
                onState = "playerState.Punch",
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 } }
            } },
        sm = {
            {
                name = "playerState",
                states = { "Equip", "Fall", "Punch" },
                tr = { {
                        from = "Equip",
                        to = "Fall",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    }, {
                        from = "Fall",
                        to = "Equip",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Equip|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Punch",
                        to = "Equip",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    } }
            },
            {
                name = "trailParticleState",
                states = { "Equip", "HorizontalMove", "Punch", "Sleep" },
                tr = { {
                        from = "Equip|HorizontalMove|Punch",
                        to = "Sleep",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Equip|HorizontalMove|Sleep",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Punch|HorizontalMove|Sleep",
                        to = "Equip",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = false
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Punch|Equip|Sleep",
                        to = "HorizontalMove",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = false
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            }
        },
        opt = {
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = true,
            RenderBackArmBuild = false,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            UserNameOffset = 15
        },
        ps = {
            drop_particles = {
                updateStage = "AddClothingParticles",
                updateState = "trailParticleState.Equip",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -32, -34 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "forceXScaling",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    velocityRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trail_drops_sprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -6, -8 },
                            max = { 6, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -10, -40 }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        } }
                }
            },
            drop_particles_move = {
                updateStage = "AddClothingParticles",
                updateState = "trailParticleState.HorizontalMove",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -32, -34 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "forceXScaling",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        } }
                },
                pt = {
                    velocityRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trail_drops_sprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -8 },
                            max = { 16, 8 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -10, -40 }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        } }
                }
            },
            punch_projectile = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 32, -48 },
                            max = { 32, 16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "punch_projectile_sprite"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            },
            tile_break_particle = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 20
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trail_drops_sprite"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 25,
                            rMax = 60,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 30 }
                        } }
                }
            },
            tile_hit_particle = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "block_hit_sprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.4, 0.4 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        } }
                }
            },
            tile_hit_splash = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 10
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trail_drops_sprite"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 25,
                            rMax = 60,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 30 }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "playerState.Equip|playerState.Fall",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 215
                        }
                    } }
            },
            RenderBackHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "playerState.Equip|playerState.Punch",
                        name = "equip_sprite",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 17, 4 },
                        flip = { 0, 1 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        onState = "playerState.Fall",
                        name = "fall_sprite",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 17, 4 },
                        flip = { 0, 1 },
                        rotPt = { 0, 1 }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "playerState.Punch",
                        name = "slash_sprite",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        rotOff = true,
                        off = { 12, -16 },
                        scale = { 1.25, 1.25 },
                        tint = { 255, 255, 255, 255 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_STAR_FIGHTER_REBEL_RAIDER",
                                    slot = "SHOES"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_STAR_FIGHTER_IMPERIAL_ENFORCER",
                                    slot = "SHOES"
                                } }
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "playerState.Equip|playerState.Fall",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 215
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "playerState.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 1200,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "playerState.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 0
                        }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_projectile"
                    }, {
                        t = "ParticleSystemOff",
                        name = "drop_particles"
                    }, {
                        t = "ParticleSystemOff",
                        name = "drop_particles_move"
                    }, {
                        t = "ParticleSystemOff",
                        name = "tile_break_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "tile_hit_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "tile_hit_splash"
                    } }
            }
        }
    },
    ["candlewickshair.xml"] = {
        sp = {
            s_Hair = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 20
            },
            s_Hair_glow = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 31
            },
            s_hair_back_proxy = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 31
            },
            s_hair_back_proxy_2 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 31
            },
            emberSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 31
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "s_Belt_back_proxy_idle",
                sprite = "s_hair_back_proxy",
                time = 800,
                loop = true,
                onState = "Action.Idle",
                frames = { { 6, 31 }, { 7, 31 }, { 8, 31 }, { 9, 31 }, { 10, 31 }, { 11, 31 }, { 12, 31 }, { 13, 31 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_back_proxy_walk",
                sprite = "s_hair_back_proxy",
                time = 800,
                loop = true,
                onState = "Action.Walk|Action.FallStraight|Action.FallDiagonal|Action.JumpStraight|Action.JumpDiagonal",
                frames = { { 14, 31 }, { 15, 31 }, { 16, 31 }, { 17, 31 }, { 18, 31 }, { 19, 31 }, { 20, 31 }, { 21, 31 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_back_proxy_idle_2",
                sprite = "s_hair_back_proxy_2",
                time = 800,
                loop = true,
                onState = "Action.Idle",
                frames = { { 7, 31 }, { 8, 31 }, { 9, 31 }, { 10, 31 }, { 11, 31 }, { 12, 31 }, { 13, 31 }, { 6, 31 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_back_proxy_walk_2",
                sprite = "s_hair_back_proxy_2",
                time = 800,
                loop = true,
                onState = "Action.Walk|Action.FallStraight|Action.FallDiagonal|Action.JumpStraight|Action.JumpDiagonal",
                frames = { { 15, 31 }, { 16, 31 }, { 17, 31 }, { 18, 31 }, { 19, 31 }, { 20, 31 }, { 21, 31 }, { 14, 31 } }
            },
            {
                t = "InterpolationVec4Animation",
                name = "idleProxy",
                time = 600,
                onState = "Action.Idle",
                var = "hair_rotation",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "walkProxy",
                time = 400,
                onState = "Action.Walk",
                var = "hair_rotation",
                tVal = { -90, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "fallProxyFallStraight",
                time = 1000,
                onState = "Action.FallStraight",
                var = "hair_rotation",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "fallProxyFallDiagonal",
                time = 400,
                onState = "Action.FallDiagonal",
                var = "hair_rotation",
                tVal = { -45, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "jumpProxyJumpStraight",
                time = 1000,
                onState = "Action.JumpStraight",
                var = "hair_rotation",
                tVal = { -180, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "jumpProxyJumpDiagonal",
                time = 400,
                onState = "Action.JumpDiagonal",
                var = "hair_rotation",
                tVal = { -135, 0, 0, 1 }
            }
        },
        sm = {
            {
                name = "Action",
                states = { "Idle", "Walk", "JumpStraight", "JumpDiagonal", "FallStraight", "FallDiagonal" },
                tr = {
                    {
                        from = "Walk|FallStraight|FallDiagonal",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "Idle|FallDiagonal|FallStraight",
                        to = "Walk",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|FallStraight|JumpDiagonal|FallDiagonal",
                        to = "JumpStraight",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|FallStraight|JumpStraight|FallDiagonal",
                        to = "JumpDiagonal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "Walk|FallDiagonal|JumpStraight|JumpDiagonal|Idle",
                        to = "FallStraight",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "Walk|FallStraight|JumpStraight|JumpDiagonal|Idle",
                        to = "FallDiagonal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }
                }
            }
        },
        var = {
            hair_rotation = { 0, 0, 0, 1 },
            hair_position = { 0, -31.75, 0 },
            proxy_position_back = { 0, -32, 0 },
            localScale = { 1, 1, 1 },
            sittingOffset = { 0, 0, 0 },
            portraitOffset = { 0, 0, 0 }
        },
        ps = {
            EmberLeftParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -28 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "emberSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -2 },
                            max = { 4, 2 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.85
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -16 },
                            max = { 0, -30 }
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
                        } }
                }
            }
        },
        rr = {
            RenderBackHair = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "EmberLeftParticle"
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "proxy_position_back"
                            }, {
                                t = "Rotate",
                                v = "hair_rotation"
                            }, {
                                t = "SpriteRender",
                                name = "s_hair_back_proxy",
                                align = "DOWN_CENTER",
                                blend = "ADDITIVE",
                                shadow = false
                            }, {
                                t = "SpriteRender",
                                name = "s_hair_back_proxy_2",
                                align = "DOWN_CENTER",
                                blend = "ADDITIVE",
                                shadow = false
                            } }
                    } }
            },
            RenderHair = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                } }
                        }
                    }, {
                        t = "Translate",
                        v = "hair_position"
                    }, {
                        t = "SpriteRender",
                        name = "s_Hair_glow",
                        blend = "ADDITIVE"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Action.Walk|Action.FallStraight|Action.FallDiagonal|Action.JumpStraight|Action.JumpDiagonal",
                        name = "EmberLeftParticle"
                    } }
            }
        }
    },
    ["captainbark.xml"] = {
        sp = {
            s_cape = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 13
            },
            s_doubleJumpDownCloud = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 8
            },
            s_doubleJumpLines = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 8
            },
            s_doubleJumpSideCloud = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 8
            },
            s_medal = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 29
            },
            s_medalFlipped = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 29
            },
            s_pet = {
                s = "p_cb_regular.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_punch_laser = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 0
            },
            s_punch_plasma = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 0
            },
            s_tileHit = {
                s = "particles4.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "plasma_anim",
                sprite = "s_punch_plasma",
                time = 500,
                loop = true,
                onState = "Pet.IdleShoot|Pet.FlyingShoot",
                curves = { {
                        name = "scale",
                        kf = { { 0, 0.1, 0.75 }, { 0.5, 0.75, 0.5 }, { 1, 1.25, 0.75 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetFly",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.Fly",
                frames = { { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetFlyingShoot",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.FlyingShoot",
                frames = { { 4, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetIdle",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetIdleShoot",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.IdleShoot",
                frames = { { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetLand",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.Land",
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetTakeoff",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.TakeOff",
                frames = { { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetWalk",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.Walk",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_capeFall",
                sprite = "s_cape",
                time = 200,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 2, 15 }, { 3, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_capeIdle",
                sprite = "s_cape",
                time = 700,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 13 }, { 1, 13 }, { 2, 13 }, { 3, 13 }, { 4, 13 }, { 5, 13 }, { 6, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_capeJump",
                sprite = "s_cape",
                time = 200,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 15 }, { 1, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_capeMove",
                sprite = "s_cape",
                time = 800,
                loop = true,
                onState = "Motion.Move",
                frames = { { 7, 13 }, { 8, 13 }, { 9, 13 }, { 10, 13 }, { 11, 13 }, { 12, 13 }, { 13, 13 }, { 14, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_laser_Sprites",
                sprite = "s_punch_laser",
                time = 200,
                loop = true,
                onState = "Pet.FlyingShoot|Pet.IdleShoot",
                frames = { { 20, 0 }, { 21, 0 } }
            }
        },
        sm = {
            {
                name = "Pet",
                states = { "Idle", "Walk", "IdleShoot", "TakeOff", "Fly", "FlyingShoot", "Land" },
                tr = {
                    {
                        from = "Walk|Land|FlyingShoot|IdleShoot",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "PunchDelay"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsWalking"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsFlying"
                                } }
                        }
                    },
                    {
                        from = "Idle|Land",
                        to = "Walk",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsWalking"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsFlying"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|FlyingShoot",
                        to = "IdleShoot",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsFlying"
                                } }
                        }
                    },
                    {
                        from = "Fly|Land|IdleShoot|TakeOff",
                        to = "FlyingShoot",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsFlying"
                                } }
                        }
                    },
                    {
                        from = "Walk|Idle|Land",
                        to = "TakeOff",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsLanding"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsFlying"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsTakeoff"
                                } }
                        }
                    },
                    {
                        from = "TakeOff|FlyingShoot|IdleShoot",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "PunchDelay"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsLanding"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsFlying"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsTakeoff"
                                } }
                        }
                    },
                    {
                        from = "Fly|Walk|Idle",
                        to = "Land",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsFlying"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsLanding"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                } }
                        }
                    }
                }
            },
            {
                name = "PetPunch",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsPunching"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                } }
                        }
                    } }
            },
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Move|Jump",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Jump|Fall|Idle",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle|Move|Fall",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    }, {
                        from = "Jump|Idle|Move",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    } }
            }
        },
        opt = {
            PlayDefaultPunchAudio = true,
            DefaultPunchSound = "audio/laser.wav",
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            HideParticlesOnTransform = false,
            ShouldHover = true,
            IgnoreDefaultDamagedTileEffect = true,
            PetOffsetDuplication = { -36, 0 }
        },
        var = {
            ["PetFlyWalk.IsWalking"] = false,
            ["PetFlyWalk.IsFlying"] = false,
            ["PetFlyWalk.IsLanding"] = true,
            ["PetFlyWalk.IsPunching"] = false,
            ["PetFlyWalk.IsTakeoff"] = false,
            PunchDelay = 1,
            DeltaTime = 0
        },
        ps = {
            ps_doubleJumpCoulds = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_doubleJumpSideCloud\"", "\"s_doubleJumpSideCloud\"", "\"s_doubleJumpDownCloud\"" }
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { 0, 0 }, { 0, 0 }, { 0, -10 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 2, 2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { -40, 0 }, { 40, 0 }, { 0, 40 } }
                        }, {
                            k = "Set",
                            n = "finalVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Select",
                            n = "flipX",
                            vals = { false, true, false }
                        } }
                }
            },
            ps_doubleJumpLines = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_doubleJumpLines"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1.6 }, { 1, 1, 2.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 60 }
                        } }
                }
            },
            ps_tileHit = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tileHit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "PunchDelay",
                        rhs = "DeltaTime",
                        op = "Substract"
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isBattleLeash"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "PetPunch.True",
                        cls = "Face",
                        sets = {
                            face = "NORMAL"
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Idle|Motion.Move",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Move",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 225
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Move",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 225
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "PunchDelay",
                        rhs = "1.0",
                        op = "Set"
                    } }
            },
            RenderFrontpack = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsFacingLeft",
                                            v = false
                                        } }
                                }
                            }, {
                                t = "SpriteRender",
                                name = "s_medalFlipped",
                                align = "DOWN_CENTER",
                                off = { 0, 0 }
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsFacingLeft",
                                            v = true
                                        } }
                                }
                            }, {
                                t = "SpriteRender",
                                name = "s_medal",
                                align = "DOWN_CENTER",
                                off = { 0, 0 }
                            } }
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_cape",
                        off = { 0, -16 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pet",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "PetPunch.True",
                        name = "s_punch_plasma",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        stretch = true,
                        off = { 8, -9 },
                        flip = { 1, 0 },
                        scale = { 1, 0.5 }
                    }, {
                        t = "SpriteRender",
                        onState = "PetPunch.True",
                        name = "s_punch_laser",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        stretch = true,
                        off = { 8, -9 },
                        flip = { 1, 0 },
                        scale = { 1, 0.5 }
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetFlyWalk",
                        sets = {
                            ["PetFlyWalk.LandingSpeed"] = 100,
                            ["PetFlyWalk.WalkSpeed"] = 400,
                            ["PetFlyWalk.FlySpeed"] = 3000,
                            ["PetFlyWalk.WarpDistance"] = 800,
                            ["PetFlyWalk.FlightDuration"] = 2,
                            ["PetFlyWalk.LandingTimeStart"] = 0.2,
                            ["PetFlyWalk.FlightTimeStart"] = 1.9,
                            ["PetFlyWalk.FlyingOffset"] = { 35, 0 },
                            ["PetFlyWalk.WalkOffset"] = { 35, 0 }
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_doubleJumpCoulds"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_doubleJumpLines"
                    } }
            }
        }
    },
    ["captainlazerhawkseye.xml"] = {
        sp = {
            equip_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 13
            },
            equip_glow_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 13
            },
            punch_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 13
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "item_glow",
                sprite = "equip_glow_Sprite",
                time = 3000,
                loop = true,
                onState = "state.Equip",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.286, 0 }, { 0.4286, 1 }, { 0.7142, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "item_glow_punch",
                sprite = "equip_glow_Sprite",
                time = 3000,
                loop = true,
                onState = "state.Punch",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
            } },
        sm = { {
                name = "state",
                states = { "Equip", "Punch" },
                tr = { {
                        from = "Punch",
                        to = "Equip",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Equip",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            IsNightVision = true
        },
        rr = {
            RenderFaceItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "equip_Sprite",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        name = "equip_glow_Sprite",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["carouselhorse.xml"] = {
        sp = {
            s_foot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 14
            },
            s_foot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 15
            },
            s_pole = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 8
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_pole",
                sprite = "s_pole",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 11, 8 }, { 12, 8 } }
            } },
        opt = {
            ClothingOffsetFromShoes = -7,
            IsToRenderPants = true,
            IsVehicle = true,
            IsRidingBird = true,
            IncludeAllActions = true,
            ShouldHover = true,
            UserNameOffset = 24,
            IgnorePunchTypeCheck = true
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_foot1",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 2, 8 }
                    }, {
                        t = "SpriteRender",
                        name = "s_foot2",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 2, 8 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAction",
                                    v = "BUILD"
                                }, {
                                    t = "IsSitting",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -45
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_pole",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 5 }
                    } }
            }
        }
    },
    ["carrotboomerang.xml"] = {
        sp = {
            s_equip = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 26
            },
            s_projectile = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 26
            },
            s_projectileTrail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 0
            }
        },
        an = {
            {
                t = "InterpolationVec2Animation",
                name = "a_punchStart",
                time = 500,
                onState = "PunchAnim.Start",
                var = "calculatedPos",
                tVar = "target.pos"
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_punchContinue",
                time = 30,
                loop = true,
                onState = "PunchAnim.Continue",
                var = "calculatedPos",
                tVar = "target.pos"
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_punchEnd",
                time = 250,
                onState = "PunchAnim.End",
                var = "calculatedPos",
                tVar = "context.pos"
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_asdfStart",
                time = 500,
                onState = "PunchAnim.Start",
                var = "boomerang.Offset",
                tVal = { 0, 0 }
            },
            {
                t = "InterpolationVec2Animation",
                name = "a_dfyjrtEnd",
                time = 250,
                onState = "PunchAnim.End",
                var = "boomerang.Offset",
                tVal = { 0, -8 }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_boomerangRotationRight",
                time = 250,
                loop = true,
                onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                facing = "RIGHT",
                curves = { {
                        name = "boomerangAngle",
                        kf = { { 0, 0 }, { 1, 360 } }
                    } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_boomerangRotationLeft",
                time = 250,
                loop = true,
                onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                facing = "LEFT",
                curves = { {
                        name = "boomerangAngle",
                        kf = { { 0, 0 }, { 1, -360 } }
                    } }
            }
        },
        sm = {
            {
                name = "Punch",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            },
            {
                name = "PunchAnim",
                states = { "Off", "Start", "Continue", "End" },
                tr = { {
                        from = "Off",
                        to = "Start",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Start",
                        to = "Continue",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "Continue",
                        to = "End",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "End",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    } }
            },
            {
                name = "IdleState",
                states = { "Idle", "NotIdle" },
                tr = { {
                        from = "Idle",
                        to = "NotIdle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "NotIdle",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            }
        },
        opt = {
            RenderFrontArmInfected = true,
            RenderFrontArmInTheFront = true,
            DefaultRenderMannequinHandItem = false
        },
        var = {
            ["context.pos"] = { 0, 0 },
            ["target.pos"] = { 0, 0 },
            calculatedPos = { 0, 0 },
            boomerangAngle = 0,
            ["boomerang.Offset"] = { 0, 0 }
        },
        ps = {
            punch_particle = {
                secondary = "punch_particle_trail",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_projectile"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "boomerang.Offset"
                        }, {
                            k = "Set",
                            n = "worldPos",
                            src = "calculatedPos"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "boomerangAngle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.04
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        } }
                }
            },
            punch_particle_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 2
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_projectileTrail"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.35
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.25,
                            max = 0.75
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, -5 },
                            max = { 5, 5 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0, 0.2 }, { 1, 0 } }
                        } }
                }
            },
            punch_smoke = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_projectileTrail"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
                        } }
                }
            }
        },
        rr = {
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            pointTowardsPunchTarget = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 0
                        }
                    } }
            },
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "IdleState.Idle",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -90
                        }
                    }, {
                        t = "ArithmethicOperation",
                        onState = "PunchAnim.Off",
                        lhs = "calculatedPos",
                        rhs = "context.pos",
                        op = "Set"
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "PunchAnim.Off",
                        name = "s_equip",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 4, 1 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        name = "punch_particle"
                    } }
            }
        }
    },
    ["castorice.xml"] = {
        sp = {
            s_body = {
                s = "castorice_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_slash = {
                s = "castorice_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_body",
                time = 600,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_body",
                time = 450,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Punch",
                sprite = "s_body",
                time = 250,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            slash_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_slash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            }
        },
        rr = {
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_body",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "slash_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    } }
            }
        }
    },
    ["celebrationcharm.xml"] = {
        sp = {
            s_charm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 21
            },
            s_sparkBlue = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 25
            },
            s_sparkTrailBlue = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 25
            },
            s_explosionBlue = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 25
            },
            s_sparkRed = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 26
            },
            s_sparkTrailRed = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 26
            },
            s_explosionRed = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 26
            },
            s_sparkWhite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 27
            },
            s_sparkTrailWhite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 27
            },
            s_explosionWhite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 27
            },
            s_sparkMulticolour = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 28
            },
            s_sparkTrailMulticolour = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 28
            },
            s_explosionMulticolour = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 28
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_sparkBlue",
                sprite = "s_sparkBlue",
                frames = { { 24, 25 }, { 25, 25 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_explosionBlue",
                sprite = "s_explosionBlue",
                time = 400,
                loop = false,
                frames = { { 30, 25 }, { 27, 25 }, { 28, 25 }, { 29, 25 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sparkRed",
                sprite = "s_sparkRed",
                frames = { { 24, 26 }, { 25, 26 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_explosionRed",
                sprite = "s_explosionRed",
                time = 400,
                loop = false,
                frames = { { 30, 26 }, { 27, 26 }, { 28, 26 }, { 29, 26 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sparkWhite",
                sprite = "s_sparkWhite",
                frames = { { 24, 27 }, { 25, 27 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_explosionWhite",
                sprite = "s_explosionWhite",
                time = 400,
                loop = false,
                frames = { { 30, 27 }, { 27, 27 }, { 28, 27 }, { 29, 27 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sparkMulticolour",
                sprite = "s_sparkMulticolour",
                frames = { { 24, 28 }, { 25, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_explosionMulticolour",
                sprite = "s_explosionMulticolour",
                time = 400,
                loop = false,
                frames = { { 30, 28 }, { 27, 28 }, { 28, 28 }, { 29, 28 } }
            }
        },
        sm = { {
                name = "Motion",
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Moving",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            } },
        opt = {
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true,
            IsToRenderParticlesWhenShrunken = true
        },
        ps = {
            ps_sparkIdle = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Idle",
                renderStage = "RenderChestItem",
                secondary = "ps_sparkTrail",
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 4
                        }, {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_sparkBlue\"", "\"s_sparkRed\"", "\"s_sparkWhite\"", "\"s_sparkMulticolour\"" }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -125,
                            aMax = -55,
                            rMin = 50,
                            rMax = 50,
                            useFacing = false
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_sparkMove = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Moving",
                renderStage = "RenderChestItem",
                secondary = "ps_sparkTrail",
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.1,
                            max = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 4
                        }, {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_sparkBlue\"", "\"s_sparkRed\"", "\"s_sparkWhite\"", "\"s_sparkMulticolour\"" }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -125,
                            aMax = -55,
                            rMin = 50,
                            rMax = 50,
                            useFacing = false
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_sparkTrail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 80
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    UseParentVariantId = true,
                    p = { {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_sparkTrailBlue\"", "\"s_sparkTrailRed\"", "\"s_sparkTrailWhite\"", "\"s_sparkTrailMulticolour\"" }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_explosion = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        } }
                },
                pt = {
                    UseParentVariantId = true,
                    p = { {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_explosionBlue\"", "\"s_explosionRed\"", "\"s_explosionWhite\"", "\"s_explosionMulticolour\"" }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_charm",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["celestialbelt.xml"] = {
        sp = {
            s_Belt = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 17
            },
            s_Belt_back_proxy = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 17
            },
            s_Belt_front_proxy = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 18
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "s_Belt_back_proxy_idle",
                sprite = "s_Belt_back_proxy",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 4, 17 }, { 5, 17 }, { 6, 17 }, { 7, 17 }, { 8, 17 }, { 9, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_front_proxy_idle",
                sprite = "s_Belt_front_proxy",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 4, 18 }, { 5, 18 }, { 6, 18 }, { 7, 18 }, { 8, 18 }, { 9, 18 } }
            },
            {
                t = "InterpolationVec4Animation",
                name = "idleProxy",
                time = 600,
                onState = "Action.Idle",
                var = "belt_rotation",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "walkProxy",
                time = 400,
                onState = "Action.Walk",
                var = "belt_rotation",
                tVal = { 90, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "fallProxyFallStraight",
                time = 1000,
                onState = "Action.FallStraight",
                var = "belt_rotation",
                tVal = { 180, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "fallProxyFallDiagonal",
                time = 400,
                onState = "Action.FallDiagonal",
                var = "belt_rotation",
                tVal = { 135, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "jumpProxyJumpStraight",
                time = 1000,
                onState = "Action.JumpStraight",
                var = "belt_rotation",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "jumpProxyJumpDiagonal",
                time = 400,
                onState = "Action.JumpDiagonal",
                var = "belt_rotation",
                tVal = { 45, 0, 0, 1 }
            }
        },
        sm = {
            {
                name = "Action",
                states = { "Idle", "Walk", "JumpStraight", "JumpDiagonal", "FallStraight", "FallDiagonal" },
                tr = {
                    {
                        from = "Walk|FallStraight|FallDiagonal",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE"
                                } }
                        }
                    },
                    {
                        from = "Idle|FallDiagonal|FallStraight",
                        to = "Walk",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|FallStraight|JumpDiagonal|FallDiagonal",
                        to = "JumpStraight",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|FallStraight|JumpStraight|FallDiagonal",
                        to = "JumpDiagonal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "Walk|FallDiagonal|JumpStraight|JumpDiagonal|Idle",
                        to = "FallStraight",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "Walk|FallStraight|JumpStraight|JumpDiagonal|Idle",
                        to = "FallDiagonal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            ShouldHover = true
        },
        var = {
            belt_rotation = { 0, 0, 0, 1 },
            belt_position = { 0, -17, 0 },
            proxy_position = { -7, -10, 0 },
            proxy_position_back = { 5.5, -10, 0 }
        },
        rr = {
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.Walk",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 45
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.Walk",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "proxy_position_back"
                            }, {
                                t = "Rotate",
                                v = "belt_rotation"
                            }, {
                                t = "SpriteRender",
                                name = "s_Belt_back_proxy",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "proxy_position"
                            }, {
                                t = "Rotate",
                                v = "belt_rotation"
                            }, {
                                t = "SpriteRender",
                                name = "s_Belt_front_proxy",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "Translate",
                        v = "belt_position"
                    }, {
                        t = "SpriteRender",
                        name = "s_Belt",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["chatsmoerublade.xml"] = {
        sp = {
            Sprite10 = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 2,
                fy = 10
            },
            Sprite51 = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 3,
                fy = 10
            },
            Sprite138 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 6
            },
            Sprite236 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 6
            },
            Sprite562 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 6
            },
            Sprite643 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 5
            },
            SpriteFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 5
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "Animation36",
                sprite = "Sprite51",
                time = 3000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.25, 0.1 }, { 0.4, 1 }, { 0.6, 1 }, { 0.75, 0.1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "Animation139",
                sprite = "Sprite138",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 18, 6 }, { 19, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "Animation238",
                sprite = "Sprite236",
                time = 500,
                loop = true,
                auto = true,
                frames = { { 20, 6 }, { 21, 6 }, { 22, 6 }, { 23, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "Animation645",
                sprite = "Sprite643",
                time = 500,
                loop = false,
                auto = false,
                frames = { { 21, 5 }, { 22, 5 }, { 23, 5 } }
            } },
        opt = {
            RenderFrontArmInTheFront = true,
            RenderFrontArmInfected = true,
            DefaultRenderMannequinHandItem = false,
            DefaultPunchSound = "audio/slash.wav",
            IgnoreDefaultDestroyedTileEffect = true
        },
        var = {
            ["trail.vel"] = { 0, 0 },
            ["context.pos"] = { 0, 0 },
            ["target.pos"] = { 0, 0 },
            ["target.distance"] = 0
        },
        ps = {
            PS423 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 4,
                            max = 8
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = false,
                    angleRelativeToPlayerSpeed = false,
                    autoLifeTimeToTarget = false,
                    particleIndexSpriteFrame = false,
                    randomSpriteFrame = true,
                    UseParentEmitterAngle = false,
                    UseParentScale = false,
                    UseParentVariantId = false,
                    usePlayerFacing = false,
                    velocityRelativeToPlayerSpeed = false,
                    p = { {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.6
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.75, 0.75 },
                            max = { 1.25, 1.25 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite236"
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 70,
                            rMax = 120,
                            useFacing = false
                        } }
                }
            },
            PS429 = {
                secondary = "PS705",
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = false,
                    angleRelativeToPlayerSpeed = false,
                    autoLifeTimeToTarget = false,
                    particleIndexSpriteFrame = false,
                    randomSpriteFrame = false,
                    UseParentEmitterAngle = false,
                    UseParentScale = false,
                    UseParentVariantId = false,
                    usePlayerFacing = false,
                    velocityRelativeToPlayerSpeed = false,
                    p = { {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite138"
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            },
            PS507 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 1,
                            max = 4
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = false,
                    angleRelativeToPlayerSpeed = false,
                    autoLifeTimeToTarget = false,
                    particleIndexSpriteFrame = false,
                    randomSpriteFrame = false,
                    UseParentEmitterAngle = false,
                    UseParentScale = false,
                    UseParentVariantId = false,
                    usePlayerFacing = false,
                    velocityRelativeToPlayerSpeed = false,
                    p = { {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.25, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite562"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        } }
                }
            },
            PS595 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 2,
                            max = 5
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = false,
                    angleRelativeToPlayerSpeed = false,
                    autoLifeTimeToTarget = false,
                    particleIndexSpriteFrame = false,
                    randomSpriteFrame = true,
                    UseParentEmitterAngle = false,
                    UseParentScale = false,
                    UseParentVariantId = false,
                    usePlayerFacing = false,
                    velocityRelativeToPlayerSpeed = false,
                    p = { {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.25, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.35,
                            max = 0.7
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 0,
                            max = 30
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite643"
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 110,
                            rMax = 180,
                            useFacing = false
                        } }
                }
            },
            PS705 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.033
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = false,
                    angleRelativeToPlayerSpeed = false,
                    autoLifeTimeToTarget = false,
                    particleIndexSpriteFrame = true,
                    randomSpriteFrame = false,
                    UseParentEmitterAngle = false,
                    UseParentScale = false,
                    UseParentVariantId = false,
                    usePlayerFacing = false,
                    velocityRelativeToPlayerSpeed = false,
                    p = { {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.25, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -16 },
                            max = { 16, 16 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.8, 0.8 },
                            max = { 1.1, 1.1 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite236"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            src = "trail.vel"
                        } }
                }
            },
            PSFlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SpriteFlash"
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "Translate",
                        v = { 0, 8, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "Sprite10",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true
                    }, {
                        t = "SpriteRender",
                        name = "Sprite51",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "trail.vel",
                        rhs = "target.pos",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "trail.vel",
                        rhs = "context.pos",
                        op = "Substract"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "trail.vel",
                        rhs = "target.distance",
                        op = "Divide"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "trail.vel",
                        rhs = "-10",
                        op = "Multiply"
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "PS429"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 300
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 1, 360 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "PS423"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "PS507"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "PS595"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "PS423"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "PS595"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "PSFlash"
                    } }
            }
        }
    },
    ["cheerfulpompoms.xml"] = {
        sp = {
            s_PomPom = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 27
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PomPomNonPunch",
                sprite = "s_PomPom",
                time = 300,
                loop = true,
                auto = true,
                onState = "Punch.False",
                frames = { { 18, 27 }, { 19, 27 }, { 20, 27 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PomPomPunch",
                sprite = "s_PomPom",
                time = 100,
                loop = true,
                onState = "Punch.True",
                frames = { { 18, 27 } }
            } },
        sm = {
            {
                name = "Punch",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            },
            {
                name = "Idle",
                states = { "False", "TriggerDab", "True" },
                tr = { {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAction",
                                    v = "BUILD"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "SubCondition",
                                    sub = {
                                        mode = "and",
                                        list = { {
                                                t = "IsAction",
                                                v = "IDLE"
                                            }, {
                                                t = "IsZombified",
                                                v = false
                                            } }
                                    }
                                } }
                        }
                    }, {
                        from = "False",
                        to = "TriggerDab",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsSitting",
                                    v = false
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "BUILD",
                                    op = "NotEqual"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    }, {
                        from = "TriggerDab",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    } }
            }
        },
        opt = {
            IgnorePunchTypeCheck = true,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false
        },
        rr = {
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Idle.TriggerDab",
                        cls = "NetAvatarAction",
                        sets = {
                            action = "DANCE_DAB"
                        }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "Group",
                        onState = "Idle.True",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "NetAvatarAction",
                                sets = {
                                    action = "IDLE"
                                }
                            } }
                    } }
            },
            RenderBackHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.False",
                        name = "s_PomPom",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -4, 12 },
                        rotPt = { 0, 1 }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_PomPom",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 1 }
                    } }
            }
        }
    },
    ["chiggalamshacimaki.xml"] = {
        sp = {
            s_headBand = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 17
            },
            s_headBandGlow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 17
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_headBandGlow",
                sprite = "s_headBandGlow",
                time = 1000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            } },
        sm = { {
                name = "Move",
                states = { "False", "True" },
                tr = { {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            }, {
                name = "Punch",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            DefaultPunchSound = "audio/thousandSlash.wav"
        },
        ps = {
            particle_trail = {
                updateStage = "AddClothingParticles",
                updateState = "Move.True",
                em = {
                    p = { {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "rainbowShift",
                            v = true
                        }, {
                            k = "Set",
                            n = "useAvatarShadow",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_headBand",
                        align = "DOWN_CENTER",
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_headBandGlow",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { 0, -16 }
                    } }
            }
        }
    },
    ["christmasstar.xml"] = {
        sp = {
            s_Hat = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 23
            },
            s_Pet = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 11
            },
            s_StarTrail1 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 31
            },
            s_StarTrail2 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 31
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_StarTrail1",
                sprite = "s_StarTrail1",
                time = 800,
                frames = { { 28, 31 }, { 29, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_StarTrail2",
                sprite = "s_StarTrail2",
                time = 800,
                frames = { { 30, 31 }, { 31, 31 } }
            } },
        opt = {
            NeedRenderPet = true
        },
        ps = {
            ps_StarTrail1 = {
                updateStage = "RenderPet",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_StarTrail1"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.2, 0.2 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -180,
                            max = 180
                        } }
                }
            },
            ps_StarTrail2 = {
                updateStage = "RenderPet",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_StarTrail2"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.2, 0.2 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -180,
                            max = 180
                        } }
                }
            }
        },
        rr = {
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Hat",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -32 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "ps_StarTrail1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_StarTrail2"
                    }, {
                        t = "SpriteRender",
                        name = "s_Pet",
                        align = "DOWN_CENTER",
                        scale = { 0.7, 0.7 }
                    } }
            }
        }
    },
    ["cindersprites.xml"] = {
        sp = {
            s_KetchupBottle = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 1
            },
            s_Pet = {
                s = "p_cinder.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_Attack",
                sprite = "s_Pet",
                time = 200,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 0 }, { 1, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_Pet",
                time = 100,
                loop = true,
                onState = "Motion.Down",
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_Pet",
                time = 300,
                loop = true,
                onState = "Motion.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_Pet",
                time = 100,
                loop = true,
                onState = "Motion.Up",
                frames = { { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_Pet",
                time = 300,
                loop = true,
                onState = "Motion.Horizontal",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            },
            {
                t = "InterpolationVec3Animation",
                name = "FirstCinderPosOffsetAnimNone",
                time = 500,
                loop = false,
                onState = "Movement.Idle",
                var = "FirstCinderPosOffset",
                tVar = "FirstCinderDesiredPos"
            },
            {
                t = "InterpolationVec3Animation",
                name = "FirstCinderPosOffsetAnimMove",
                time = 500,
                loop = false,
                onState = "Movement.Movement",
                var = "FirstCinderPosOffset",
                tVar = "FirstCinderDesiredPosWalk"
            },
            {
                t = "InterpolationVec3Animation",
                name = "SecondCinderPosOffsetAnimNone",
                time = 500,
                loop = false,
                onState = "Movement.Idle",
                var = "SecondCinderPosOffset",
                tVar = "SecondCinderDesiredPos"
            },
            {
                t = "InterpolationVec3Animation",
                name = "SecondCinderPosOffsetAnimMove",
                time = 500,
                loop = false,
                onState = "Movement.Movement",
                var = "SecondCinderPosOffset",
                tVar = "SecondCinderDesiredPosWalk"
            }
        },
        sm = {
            {
                name = "Movement",
                states = { "Idle", "Movement" },
                tr = { {
                        from = "Movement",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Movement",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "GreaterOrEqual",
                                    abs = true
                                } }
                        }
                    } }
            },
            {
                name = "Motion",
                states = { "None", "Up", "Down", "Horizontal", "Punch" },
                tr = {
                    {
                        from = "Punch|Up|Down|Horizontal",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|None|Down|Horizontal",
                        to = "Up",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "pet.velocity.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|None|Up|Horizontal",
                        to = "Down",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|None|Down|Up",
                        to = "Horizontal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.x",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.y",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "None|Up|Down|Horizontal",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            },
            {
                name = "Facing",
                states = { "Left", "Right" },
                tr = { {
                        from = "Right",
                        to = "Left",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Left",
                        to = "Right",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            }
        },
        opt = {
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            IgnorePunchTypeCheck = true,
            DefaultRenderMannequinHandItem = false,
            PetOffsetDuplication = { -17, 0 }
        },
        var = {
            FirstCinderDesiredPos = { 0, 0, 0 },
            FirstCinderDesiredPosWalk = { -16, 0, 0 },
            FirstCinderPosOffset = { -32, 0, 0 },
            SecondCinderDesiredPos = { 0, 0, 0 },
            SecondCinderDesiredPosWalk = { 16, 0, 0 },
            SecondCinderPosOffset = { 32, 0, 0 },
            facingVariable = { 0, 0, 0 },
            playerPositionVariable = { 0, 0, 0 }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_KetchupBottle",
                        align = "UPPER_CENTER",
                        rotPt = { 0, 1 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "Group",
                                onState = "Movement.Idle",
                                acts = { {
                                        t = "ArithmethicOperation",
                                        lhs = "FirstCinderDesiredPos",
                                        rhs = "48,0,0",
                                        op = "Set"
                                    } }
                            }, {
                                t = "Group",
                                onState = "Movement.Movement",
                                acts = { {
                                        t = "ArithmethicOperation",
                                        lhs = "FirstCinderDesiredPosWalk",
                                        rhs = "24,0,0",
                                        op = "Set"
                                    } }
                            }, {
                                t = "Translate",
                                v = "FirstCinderPosOffset"
                            }, {
                                t = "SpriteRender",
                                name = "s_Pet",
                                align = "DOWN_CENTER",
                                off = { 0, 0 }
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Group",
                                onState = "Movement.Idle",
                                acts = { {
                                        t = "ArithmethicOperation",
                                        lhs = "SecondCinderDesiredPos",
                                        rhs = "-16,0,0",
                                        op = "Set"
                                    } }
                            }, {
                                t = "Group",
                                onState = "Movement.Movement",
                                acts = { {
                                        t = "ArithmethicOperation",
                                        lhs = "SecondCinderDesiredPosWalk",
                                        rhs = "-8,0,0",
                                        op = "Set"
                                    } }
                            }, {
                                t = "Translate",
                                v = "SecondCinderPosOffset"
                            }, {
                                t = "SpriteRender",
                                name = "s_Pet",
                                align = "DOWN_CENTER",
                                off = { 0, 0 }
                            } }
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 10
                        }
                    } }
            }
        }
    },
    ["classycomicacidflower.xml"] = {
        sp = {
            item_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 15
            },
            acid_drop_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 19
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "idle_animation",
                sprite = "item_Sprite",
                onState = "playerState.Idle",
                frames = { { 19, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "punch_animation",
                sprite = "item_Sprite",
                onState = "playerState.Punch",
                frames = { { 20, 15 } }
            } },
        sm = { {
                name = "playerState",
                states = { "Idle", "Punch" },
                tr = { {
                        from = "Punch",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            } },
        opt = {
            IsToRenderParticlesWhenShrunken = true
        },
        ps = {
            punch_projectile = {
                updateStage = "AddClothingParticles",
                updateState = "playerState.Punch",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 7, -13 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.001
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    autoLifeTimeToTarget = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "acid_drop_Sprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -5,
                            aMax = 5,
                            rMin = 200,
                            rMax = 250,
                            useFacing = false
                        } }
                }
            },
            punch_splash = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 30
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "acid_drop_Sprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -90,
                            aMax = 90,
                            rMin = 25,
                            rMax = 75,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        align = "DOWN_CENTER"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "E_HAPPY"
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "punch_splash"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "punch_splash"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_splash"
                    } }
            }
        }
    },
    ["cloakofchaos.xml"] = {
        sp = {
            s_backPiece = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 3
            },
            s_backPiece_ground = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 3
            },
            s_strap = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 9
            },
            s_mist = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_wing_closed",
                sprite = "s_backPiece_ground",
                time = 1200,
                loop = true,
                onState = "ClothingType.NoneOnGround",
                frames = { { 7, 3 }, { 8, 3 }, { 9, 3 }, { 10, 3 }, { 11, 3 }, { 12, 3 }, { 13, 3 }, { 14, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_wing_open",
                sprite = "s_backPiece",
                time = 1200,
                loop = true,
                onState = "ClothingType.NoneOnHover",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_MistParticle",
                sprite = "s_mist",
                frames = { { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 1, 0 } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_Offset",
                time = 1000,
                loop = true,
                onState = "HoveringType.NoneOnHover",
                curves = { {
                        name = "AdditionalClothingOffset",
                        kf = { { 0, 0 }, { 0.5, -6.8 }, { 1, 0 } }
                    } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_ground_Offset",
                time = 700,
                loop = true,
                onState = "HoveringType.NoneOnGround",
                curves = { {
                        name = "AdditionalClothingOffset",
                        kf = { { 0, 0 }, { 1, 0 } }
                    } }
            }
        },
        sm = { {
                name = "ClothingType",
                states = { "NoneOnGround", "NoneOnHover" },
                tr = { {
                        from = "NoneOnHover",
                        to = "NoneOnGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "Hovering_Cloak",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "NoneOnGround",
                        to = "NoneOnHover",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "Hovering_Cloak"
                                } }
                        }
                    } }
            }, {
                name = "HoveringType",
                states = { "NoneOnGround", "NoneOnHover" },
                tr = { {
                        from = "NoneOnHover",
                        to = "NoneOnGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "Hovering_Cloak",
                                    op = "NotEqual"
                                }, {
                                    t = "IsRenderObjectFlag",
                                    v = "RENDER_OBJECT_FLAG_HOVER"
                                } }
                        }
                    }, {
                        from = "NoneOnGround",
                        to = "NoneOnHover",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "Hovering_Cloak"
                                }, {
                                    t = "IsRenderObjectFlag",
                                    v = "RENDER_OBJECT_FLAG_HOVER",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            OnEquipTag = "Hovering_Cloak",
            ShouldHover = false,
            IncludeAllActions = true,
            IgnorePunchTypeCheck = true,
            AdditionalClothingOffset = 0
        },
        var = {
            AdditionalClothingOffset = 0,
            ShouldHover = false
        },
        ps = {
            MistParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_mist"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitStart",
                            v = 0
                        }, {
                            k = "Set",
                            n = "orbitPeriod",
                            v = 3
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 200
                        }, {
                            k = "Set",
                            n = "applyOrbit",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitScaleVariation",
                            v = 0.08
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "orbit",
                            kf = { { 0, -24, 24 }, { 0.25, -24, -24 }, { 0.5, -24, 8 }, { 1, -24, -24 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 5.8,
                            max = 6
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.15, 0.15 },
                            max = { 0.4, 0.5 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.486, 0.168, 0.835 }
                        } }
                }
            }
        },
        rr = {
            RenderInFront = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "MistParticle"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "ClothingType.NoneOnHover",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "ClothingType.NoneOnHover",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 45
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "ClothingType.NoneOnHover",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "MistParticle"
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        onState = "ClothingType.NoneOnHover",
                        name = "s_backPiece",
                        align = "DOWN_CENTER",
                        off = { 0, 16 },
                        flip = { 0, 0 },
                        scale = { 1, 1 }
                    }, {
                        t = "SpriteRender",
                        onState = "ClothingType.NoneOnGround",
                        name = "s_backPiece_ground",
                        align = "DOWN_CENTER",
                        off = { 0, 0 },
                        flip = { 0, 0 },
                        scale = { 1, 1 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    } }
            },
            RenderFrontpack = {
                val = "playerCenter",
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            }
        }
    },
    ["cloakofthemantaray.xml"] = {
        sp = {
            s_capeBack = {
                s = "particles_large13.png",
                w = 64,
                h = 64
            },
            s_capeFront = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 17
            },
            s_capeBackTemp = {
                s = "particles_large13.png",
                w = 64,
                h = 64
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_cape",
                sprite = "s_capeBack",
                time = 800,
                loop = true,
                auto = false,
                onState = "Motion.Idle",
                frames = { { 0, 11 }, { 1, 11 }, { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "temp_a_cape",
                sprite = "s_capeBackTemp",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 0, 11 }, { 1, 11 }, { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "moving",
                sprite = "s_capeBack",
                time = 800,
                loop = true,
                auto = false,
                onState = "Motion.Move",
                frames = { { 0, 12 }, { 1, 12 }, { 2, 12 }, { 3, 12 }, { 4, 12 }, { 5, 12 }, { 6, 12 }, { 7, 12 } }
            },
            {
                t = "InterpolationVec3Animation",
                name = "fishMove",
                time = 15000,
                loop = false,
                onState = "Motion.Move",
                var = "fishPositionVariable",
                tVar = "playerPositionVariable",
                offVar = "baloonOffset"
            },
            {
                t = "InterpolationVec3Animation",
                name = "i_fishSnapped",
                time = 250,
                loop = false,
                onState = "Motion.Idle",
                var = "fishPositionVariable",
                tVar = "playerPositionVariable",
                offVar = "sittingOffset"
            }
        },
        sm = { {
                name = "Motion",
                states = { "Idle", "Move" },
                tr = { {
                        from = "Move",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    } }
            }, {
                name = "Facing",
                states = { "Left", "Right" },
                tr = { {
                        from = "Right",
                        to = "Left",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Left",
                        to = "Right",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            } },
        var = {
            baloonOffsetEmpty = { 0, 0, 0 },
            baloonOffsetIdle = { 0, 0, 0 },
            baloonOffset = { 0, 0, 0 },
            baloonOffsetRight = { -32, 0, 0 },
            baloonOffsetLeft = { 32, 0, 0 },
            playerPositionVariable = { 0, 0, 0 },
            fishPositionVariable = { 0, 0, 0 },
            fishPositionVariableTemp = { 0, 0, 0 },
            facingVariable = { 1, 1, 1 },
            sittingOffset = { 0, 0, 0 },
            localScale = { 1, 1, 1 }
        },
        rr = {
            OnEnteredToWorld = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariable",
                        rhs = "playerPositionVariable",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariableTemp",
                        rhs = "playerPositionVariable",
                        op = "Set"
                    } }
            },
            OnRespawned = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariable",
                        rhs = "playerPositionVariable",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariableTemp",
                        rhs = "playerPositionVariable",
                        op = "Set"
                    } }
            },
            OnItemEquipped = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariable",
                        rhs = "playerPositionVariable",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariableTemp",
                        rhs = "playerPositionVariable",
                        op = "Set"
                    } }
            },
            RenderBackpack = {
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                } }
                        }
                    },
                    {
                        t = "Group",
                        acts = {
                            {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_MINI_YOU"
                                        } }
                                }
                            },
                            {
                                t = "ArithmethicOperation",
                                onState = "Facing.Right",
                                lhs = "baloonOffset",
                                rhs = "baloonOffsetRight",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                onState = "Facing.Left",
                                lhs = "baloonOffset",
                                rhs = "baloonOffsetLeft",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "fishPositionVariableTemp",
                                rhs = "fishPositionVariable",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "fishPositionVariableTemp",
                                rhs = "playerPositionVariable",
                                op = "Substract"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "fishPositionVariableTemp",
                                rhs = "facingVariable",
                                op = "Multiply"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "baloonOffsetIdle",
                                rhs = "sittingOffset",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "baloonOffsetIdle",
                                rhs = "-1,-1,-1",
                                op = "Multiply"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "playerPositionVariable",
                                rhs = "baloonOffsetIdle",
                                op = "Substract"
                            },
                            {
                                t = "Translate",
                                v = "fishPositionVariableTemp"
                            },
                            {
                                t = "Translate",
                                v = "baloonOffsetIdle"
                            },
                            {
                                t = "SpriteRender",
                                name = "s_capeBack",
                                align = "DOWN_CENTER",
                                off = { 0, -1 }
                            }
                        }
                    }
                }
            },
            RenderFrontpack = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Motion.Idle",
                        name = "s_capeFront",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_capeBackTemp",
                        off = { 0, -8 }
                    } }
            }
        }
    },
    ["clownpirateknives.xml"] = {
        sp = {
            Sprite10 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 6
            },
            Sprite16 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 6
            },
            s_punch = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 6
            }
        },
        sm = { {
                name = "Punch",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            } },
        opt = {
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            DefaultRenderMannequinHandItem = false,
            DefaultPunchSound = "audio/slash.wav"
        },
        ps = {
            PunchParticle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -16 },
                            max = { 16, 16 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.5, 0.75 },
                            max = { 0.5, 1 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "Translate",
                        force = false,
                        v = { 0, 16, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "Sprite10",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            RenderBackHandItem = {
                acts = { {
                        t = "Translate",
                        force = false,
                        v = { -4.5, 11, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "Sprite16",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 250
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 1, 360 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 250
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 180 }, { 1, 540 } }
                            } }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Punch.Yes",
                        name = "PunchParticle"
                    } }
            }
        }
    },
    ["colorfulrainbowscarf.xml"] = {
        sp = {
            s_Belt = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 8
            },
            s_BeltFront = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 26
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "s_armor_glowing_s_Belt",
                sprite = "s_Belt",
                time = 50,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.75 }, { 1, 0.75 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "s_BeltFront_alpha",
                sprite = "s_BeltFront",
                time = 50,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.75 }, { 1, 0.75 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_idle",
                sprite = "s_Belt",
                time = 800,
                loop = true,
                onState = "Action.Idle",
                frames = { { 0, 8 }, { 1, 8 }, { 2, 8 }, { 3, 8 }, { 4, 8 }, { 5, 8 }, { 6, 8 }, { 7, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_fall",
                sprite = "s_Belt",
                time = 200,
                loop = true,
                onState = "Action.FallStraight",
                frames = { { 8, 8 }, { 9, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_jump",
                sprite = "s_Belt",
                time = 50,
                loop = false,
                onState = "Action.JumpStraight",
                frames = { { 10, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_front_idle",
                sprite = "s_BeltFront",
                time = 800,
                loop = true,
                onState = "Action.Idle",
                frames = { { 14, 26 }, { 15, 26 }, { 16, 26 }, { 17, 26 }, { 18, 26 }, { 19, 26 }, { 20, 26 }, { 21, 26 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_front_fall",
                sprite = "s_BeltFront",
                time = 200,
                loop = true,
                onState = "Action.FallStraight",
                frames = { { 22, 26 }, { 23, 26 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Belt_front_jump",
                sprite = "s_BeltFront",
                time = 50,
                loop = true,
                onState = "Action.JumpStraight",
                frames = { { 24, 26 } }
            }
        },
        sm = { {
                name = "Action",
                states = { "Idle", "JumpStraight", "FallStraight" },
                tr = { {
                        from = "FallStraight",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle|FallStraight",
                        to = "JumpStraight",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    }, {
                        from = "JumpStraight|Idle",
                        to = "FallStraight",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    } }
            } },
        rr = {
            RenderChestBackItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_Belt",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -4, -33 }
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_BeltFront",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -19, -14 }
                    } }
            }
        }
    },
    ["condimentblasters.xml"] = {
        sp = {
            s_Ketchup = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 2
            },
            s_Mustard = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 2
            },
            s_ProjectileKetchup = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 9
            },
            s_ProjectileMustard = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 9
            }
        },
        sm = { {
                name = "Punch",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInTheFront = true,
            RenderBackArmAfterItem = true
        },
        ps = {
            ps_ketchup = {
                updateStage = "RenderHandItem",
                updateState = "Punch.True",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.072
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 7, 10 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ProjectileKetchup"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -15, -8 },
                            max = { 15, 8 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_ketchupSplash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 1,
                            max = 4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ProjectileKetchup"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 25,
                            rMax = 75,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        } }
                }
            },
            ps_mustard = {
                updateStage = "RenderBackHandItem",
                updateState = "Punch.True",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.072
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 4, 10 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ProjectileMustard"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -15, -8 },
                            max = { 15, 8 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_mustardSplash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 1,
                            max = 4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ProjectileMustard"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 25,
                            rMax = 75,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "Translate",
                        force = false,
                        v = { 1, 16, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Ketchup",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            RenderBackHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "Translate",
                        force = false,
                        v = { -4, 5, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Mustard",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_ketchupSplash"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_ketchupSplash"
                    } }
            }
        }
    },
    ["constellationwings.xml"] = {
        sp = {
            s_wing = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 12
            },
            s_wingGlow = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 12
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_wingIdle",
                sprite = "s_wing",
                time = 900,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 4, 12 }, { 5, 12 }, { 6, 12 }, { 7, 12 }, { 8, 12 }, { 9, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_wingJump",
                sprite = "s_wing",
                time = 200,
                onState = "Motion.Jump",
                frames = { { 11, 12 }, { 12, 12 }, { 13, 12 }, { 14, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_wingFall",
                sprite = "s_wing",
                time = 100,
                onState = "Motion.Fall",
                frames = { { 14, 12 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_wingGlow",
                sprite = "s_wingGlow",
                time = 3000,
                loop = true,
                onState = "Motion.Idle",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_wing",
                sprite = "s_wing",
                time = 3000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.8 }, { 1, 0.8 } }
                    } }
            } },
        sm = { {
                name = "Motion",
                states = { "Idle", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Jump",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Idle|Fall",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    }, {
                        from = "Jump|Idle",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    } }
            } },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_wing",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wing",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        flip = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle",
                        name = "s_wingGlow",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle",
                        name = "s_wingGlow",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        flip = { 1, 0 }
                    } }
            }
        }
    },
    ["cornucopiacannon.xml"] = {
        sp = {
            Sprite28 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 2
            },
            Sprite35 = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 9
            },
            s_apple1 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 12
            },
            s_apple2 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 12
            },
            s_apple3 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 12
            },
            s_splat = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 13
            },
            s_chunk1 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 13
            },
            s_chunk2 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 13
            },
            s_chunk3 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 13
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Animation41",
                sprite = "Sprite35",
                time = 400,
                loop = true,
                auto = true,
                onState = "Punch.Yes",
                frames = { { 11, 9 }, { 12, 9 }, { 13, 9 }, { 14, 9 } }
            } },
        sm = { {
                name = "Punch",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            } },
        opt = {
            PunchSoundOverride = "CHESTITEM",
            PlayDefaultPunchAudio = false
        },
        ps = {
            ps_apple = {
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 16, -30 },
                            max = { 24, -18 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 3
                        }, {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_apple1\"", "\"s_apple2\"", "\"s_apple3\"" }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -12, -12 },
                            max = { 12, 12 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_splat = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_splat"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Random",
                            n = "gravityVector",
                            min = { 0, 15 },
                            max = { 0, 25 }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.25, 0.25 }, { 1, 1, 1 } }
                        } }
                }
            },
            ps_apple_chunk = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 5
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        } }
                },
                pt = {
                    UseParentVariantId = true,
                    p = { {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_chunk1\"", "\"s_chunk2\"", "\"s_chunk3\"" }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 25,
                            rMax = 50,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Sprite28",
                        align = "DOWN_CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Sprite35",
                        align = "DOWN_CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_apple"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -130
                        }
                    } }
            }
        }
    },
    ["countduckula.xml"] = {
        sp = {
            s_KetchupBottle = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 21
            },
            s_Pet = {
                s = "p_dackula.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_Punch = {
                s = "particles_large11.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Attack",
                sprite = "s_Pet",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 1 }, { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_Pet",
                time = 100,
                loop = true,
                onState = "Motion.Down",
                frames = { { 7, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_Pet",
                time = 300,
                loop = true,
                onState = "Motion.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_Pet",
                time = 100,
                loop = true,
                onState = "Motion.Up",
                frames = { { 6, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_Pet",
                time = 300,
                loop = true,
                onState = "Motion.Horizontal",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "None", "Up", "Down", "Horizontal", "Punch" },
                tr = {
                    {
                        from = "Punch|Up|Down|Horizontal",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|None|Down|Horizontal",
                        to = "Up",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "pet.velocity.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|None|Up|Horizontal",
                        to = "Down",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|None|Down|Up",
                        to = "Horizontal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.x",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.y",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "None|Up|Down|Horizontal",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            HideParticlesOnTransform = false,
            IgnorePunchTypeCheck = false,
            PetOffsetDuplication = { -32, 0 }
        },
        ps = {
            PunchParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 10, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.35, 0.35 }, { 1, 0.5, 0.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.35
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Motion.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_KetchupBottle",
                        align = "UPPER_CENTER",
                        rotPt = { 0, 1 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Pet",
                        align = "DOWN_CENTER",
                        off = { -16, 0 }
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 10
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Punch",
                        name = "PunchParticle"
                    } }
            }
        }
    },
    ["crepecape.xml"] = {
        sp = {
            s_Cape = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 11
            },
            s_Collar = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 28
            },
            s_spark = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "s_Wing_idle",
                sprite = "s_Cape",
                time = 50,
                loop = true,
                onState = "Action.Idle",
                frames = { { 0, 11 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_jump",
                sprite = "s_Cape",
                time = 200,
                loop = true,
                onState = "Action.JumpStraight",
                frames = { { 0, 12 }, { 1, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_fall",
                sprite = "s_Cape",
                time = 200,
                loop = true,
                onState = "Action.FallStraight",
                frames = { { 2, 12 }, { 3, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "s_spark_frames",
                sprite = "s_spark",
                frames = { { 18, 0 }, { 18, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_walk",
                sprite = "s_Cape",
                time = 700,
                loop = true,
                onState = "Action.Walk",
                frames = { { 1, 11 }, { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 } }
            } },
        sm = {
            {
                name = "Action",
                states = { "Idle", "Walk", "JumpStraight", "FallStraight" },
                tr = { {
                        from = "FallStraight|Walk",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "FallStraight|Idle|JumpStraight",
                        to = "Walk",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle|FallStraight|Walk",
                        to = "JumpStraight",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "JumpStraight|Idle|Walk",
                        to = "FallStraight",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            },
            {
                name = "TrailAction",
                states = { "Idle", "Move" },
                tr = { {
                        from = "Move",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Move",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            }
        },
        ps = {
            ps_luteTrailMove = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_spark"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -11, -10 },
                            max = { 11, 10 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.25, 0.25 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.75, 0.75 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, 0 },
                            max = { -30, 0 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "gravityVector",
                            min = { 0, 20 },
                            max = { 0, 30 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 30 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -90,
                            max = 90
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = -90,
                            max = 90
                        }, {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "TrailAction.Move",
                        name = "ps_luteTrailMove"
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_Cape",
                        off = { -1, -16 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_luteTrailMove"
                    } }
            },
            RenderFrontpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Collar",
                        align = "DOWN_CENTER",
                        off = { 0.5, 0.5 }
                    } }
            }
        }
    },
    ["crystalballhead.xml"] = {
        sp = {
            s_brain = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 18
            },
            s_punchStart = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 23
            },
            s_punchContinue = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 23
            },
            s_punchEnd = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 23
            },
            s_projectile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 23
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_brainNonPunch",
                sprite = "s_brain",
                time = 2600,
                loop = true,
                onState = "Punch.False",
                frames = { { 18, 18 }, { 19, 18 }, { 20, 18 }, { 21, 18 }, { 22, 18 }, { 23, 18 }, { 24, 18 }, { 25, 18 }, { 26, 18 }, { 27, 18 }, { 28, 18 }, { 29, 18 }, { 30, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_brainPunch",
                sprite = "s_brain",
                time = 1300,
                loop = true,
                onState = "Punch.True",
                frames = { { 18, 19 }, { 19, 19 }, { 20, 19 }, { 21, 19 }, { 22, 19 }, { 23, 19 }, { 24, 19 }, { 25, 19 }, { 26, 19 }, { 27, 19 }, { 28, 19 }, { 29, 19 }, { 30, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchContinue",
                sprite = "s_punchContinue",
                time = 500,
                loop = true,
                onState = "PunchAnim.Continue",
                frames = { { 5, 23 }, { 6, 23 }, { 7, 23 }, { 8, 23 }, { 9, 23 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchEnd",
                sprite = "s_punchEnd",
                time = 500,
                onState = "PunchAnim.End",
                frames = { { 0, 23 }, { 4, 23 }, { 3, 23 }, { 2, 23 }, { 1, 23 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchStart",
                sprite = "s_punchStart",
                time = 500,
                onState = "PunchAnim.Start",
                frames = { { 4, 23 }, { 0, 23 }, { 1, 23 }, { 2, 23 }, { 3, 23 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_projectile",
                sprite = "s_projectile",
                frames = { { 10, 23 }, { 11, 23 } }
            }
        },
        sm = { {
                name = "Punch",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            }, {
                name = "PunchAnim",
                states = { "Off", "Start", "Continue", "End" },
                tr = { {
                        from = "Off|End",
                        to = "Start",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Start",
                        to = "Continue",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_punchStart"
                                } }
                        }
                    }, {
                        from = "Continue|Start",
                        to = "End",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "End",
                        to = "Off",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_punchEnd"
                                } }
                        }
                    } }
            } },
        ps = {
            punch_start_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -64 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchStart"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        } }
                }
            },
            punch_continue_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -64 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.24
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchContinue"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        } }
                }
            },
            punch_end_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -64 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchEnd"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        } }
                }
            },
            ps_punchProjectile = {
                updateStage = "OnDamagedTile",
                updateState = "Punch.True",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.1,
                            max = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useTargetTileColorForTint",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_projectile"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -220 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -8 },
                            max = { 10, 8 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 50,
                            max = 360
                        } }
                }
            }
        },
        rr = {
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 0
                        }
                    } }
            },
            Update = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "punch_continue_particle"
                    } }
            },
            OnPunchBegin = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_end_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "punch_start_particle"
                    } }
            },
            OnPunchStop = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_start_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "punch_end_particle"
                    } }
            },
            RenderHair = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_brain",
                        align = "DOWN_CENTER",
                        off = { 0, -16 }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        onState = "PunchAnim.Start",
                        name = "punch_start_particle"
                    }, {
                        t = "ParticleSystemRender",
                        onState = "PunchAnim.Continue",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemRender",
                        onState = "PunchAnim.End",
                        name = "punch_end_particle"
                    } }
            }
        }
    },
    ["cuchulainnsmythicallance.xml"] = {
        sp = {
            s_hit = {
                s = "particles_large5.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 12
            },
            s_mist = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 0
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 0
            },
            s_staff = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 7
            }
        },
        an = { {
                t = "CurveAnimationVec4",
                name = "a_staff",
                sprite = "s_staff",
                time = 150,
                loop = true,
                onState = "Action.Punch",
                curves = { {
                        name = "staff_rotation2",
                        kf = { { 0, 0, 0, 0, 1 }, { 0.32, 0, 0, 0, 1 }, { 0.33, 15, 0, 0, 1 }, { 0.65, 15, 0, 0, 1 }, { 0.66, -15, 0, 0, 1 }, { 1, -15, 0, 0, 1 } }
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "a_punch",
                sprite = "s_punch",
                loop = true,
                auto = true,
                params = { {
                        name = "alpha",
                        period = 300,
                        scale = 0.5,
                        offset = 0.5
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_hit",
                sprite = "s_hit",
                time = 400,
                frames = { { 10, 12 }, { 11, 12 }, { 12, 12 }, { 13, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_mist",
                sprite = "s_mist",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 14, 0 }, { 15, 0 }, { 16, 0 } }
            } },
        sm = {
            {
                name = "Facing",
                states = { "Left", "Right" },
                tr = { {
                        from = "Right",
                        to = "Left",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Left",
                        to = "Right",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            },
            {
                name = "Motion",
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Moving",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            },
            {
                name = "Action",
                states = { "None", "Punch" },
                tr = { {
                        from = "Punch",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            },
            {
                name = "AlternatePunch",
                states = { "Off", "On" },
                tr = { {
                        from = "Off",
                        to = "On",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsSitting",
                                    v = false,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            }
        },
        opt = {
            IncludeAllActions = true,
            IgnoreDefaultDamagedTileEffect = true,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            DefaultRenderMannequinHandItem = false,
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false
        },
        var = {
            staff_rotation = { 0, 0, 0, 1 },
            staff_rotation2 = { 0, 0, 0, 1 },
            ["target.direction"] = { 0, 0, 0, 1 }
        },
        ps = {
            p_hit = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_hit"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            p_pumch2 = {
                updateStage = "OnPunchStart",
                updateState = "AlternatePunch.On",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 1 }, { 1, 2.5, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.2,
                            angle = 0,
                            offset = "targetPosOffset"
                        } }
                }
            },
            p_punch = {
                em = {
                    att = "contextRotation",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.7 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 1 }, { 1, 2.5, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.None",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -90
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 300
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 0.5, 0 }, { 0.51, -90 }, { 1, -90 } }
                            } }
                    } }
            },
            RenderBackHandItem = {
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    },
                    {
                        t = "ParticleSystemRender",
                        onState = "Action.None",
                        name = "p_mist"
                    },
                    {
                        t = "Group",
                        onState = "Action.Punch",
                        acts = { {
                                t = "Rotate",
                                v = "target.direction",
                                force = true
                            }, {
                                t = "Rotate",
                                v = "staff_rotation2"
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Left",
                                name = "s_staff",
                                align = "CENTER",
                                off = { 0, 4 },
                                flip = { 1, 0 }
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Right",
                                name = "s_staff",
                                align = "CENTER",
                                off = { 0, 4 }
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "p_punch"
                            }, {
                                t = "ParticleSystemRender",
                                name = "p_punch"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "Group",
                                acts = { {
                                        t = "Rotate",
                                        v = { 90, 0, 0, 1 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_mist",
                                        align = "CENTER",
                                        blend = "ADDITIVE",
                                        shadow = false,
                                        off = { 3, -20 },
                                        scale = { 1, 1.2 },
                                        rotPt = { 0, 1 }
                                    } }
                            }, {
                                t = "SpriteRender",
                                name = "s_staff",
                                align = "CENTER",
                                rotOff = true,
                                off = { -3, 4 },
                                rotPt = { 0, 1 }
                            } }
                    }
                }
            }
        }
    },
    ["cumulus.xml"] = {
        sp = {
            s_Left = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 26
            },
            s_Right = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 27
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 16
            },
            s_jumpCloudsHorizontal = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 16
            },
            s_jumpCloudsVertical = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 16
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_LeftIdle",
                sprite = "s_Left",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 19, 26 }, { 20, 26 }, { 21, 26 }, { 22, 26 }, { 23, 26 }, { 24, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "a_RightIdle",
                sprite = "s_Right",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 19, 27 }, { 20, 27 }, { 21, 27 }, { 22, 27 }, { 23, 27 }, { 24, 27 } }
            }, {
                t = "SpriteAnimation",
                name = "a_LeftMove",
                sprite = "s_Left",
                time = 600,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 25, 26 }, { 26, 26 }, { 27, 26 }, { 28, 26 }, { 29, 26 }, { 30, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "a_RightMove",
                sprite = "s_Right",
                time = 600,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 25, 27 }, { 26, 27 }, { 27, 27 }, { 28, 27 }, { 29, 27 }, { 30, 27 } }
            } },
        sm = { {
                name = "Motion",
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Moving",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            } },
        opt = {
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = -14,
            UserNameOffset = 12,
            RenderShoesWithMermaidTail = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IgnorePunchTypeCheck = true,
            ShouldHover = true,
            IsToRenderPants = false,
            IsRidingBird = true
        },
        ps = {
            ps_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -16, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.01
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.5 }, { 1, 0.75, 0.1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_jumpClouds = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_jumpCloudsHorizontal\"", "\"s_jumpCloudsHorizontal\"", "\"s_jumpCloudsVertical\"" }
                        }, {
                            k = "Select",
                            n = "flipX",
                            vals = { false, true, false }
                        }, {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { -40, 0 }, { 40, 0 }, { 0, 40 } }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_MINI_YOU"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_trail"
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_Left",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true,
                        off = { 0, 10 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Right",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true,
                        off = { 0, 10 }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_MINI_YOU"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Moving",
                                name = "ps_trail"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPSTART|JUMPDOUBLE",
                                name = "ps_jumpClouds"
                            } }
                    } }
            }
        }
    },
    ["cursedstonechestplate.xml"] = {
        sp = {
            s_leftWing = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 20
            },
            s_rightWing = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 20
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_leftWing",
                        align = "DOWN_CENTER",
                        off = { -16, -2 }
                    }, {
                        t = "SpriteRender",
                        name = "s_rightWing",
                        align = "DOWN_CENTER",
                        off = { 16, -2 }
                    } }
            }
        }
    },
    ["curseofthepinkpearl.xml"] = {
        sp = {
            s_NecklaceDim = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 16
            },
            s_NecklaceGlow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 16
            },
            s_Sparkle = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 28
            },
            s_skinHead = {
                s = "player_head_skin8.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_skinSit = {
                s = "player_sit_skins.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 1
            },
            s_skinSleep = {
                s = "player_head_sleep.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 1
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_NecklaceGlow",
                sprite = "s_NecklaceGlow",
                time = 2000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            } },
        opt = {
            ["Head.Sprite"] = "s_skinHead",
            ["Head.Sprite.Sit"] = "s_skinSit",
            ["Head.Sprite.Sleep"] = "s_skinSleep"
        },
        ps = {
            ps_Sparkle = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Sparkle"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -22 },
                            max = { 8, -9 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 0.3, 0.5, 0.5 }, { 0.5, 1.5, 1.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { 180, -180 }
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_NecklaceDim",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        name = "s_NecklaceGlow",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["customhairitem1.xml"] = {
        sp = {
            item_Sprite = {
                s = "firefly_particles_large.png",
                w = 64,
                h = 64,
                fx = 2,
                fy = 2
            }
        },
        opt = {
            UserNameOffset = 4
        },
        rr = {
            OnDrawCustomOutline = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = "getCurrent"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = 3,
                            brightness = 1,
                            contrast = 0.1
                        }
                    }, {
                        t = "AvatarOutline"
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = 1,
                            brightness = 1,
                            contrast = 0.1
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = "reset"
                        }
                    } }
            },
            RenderHair = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0.6 }
                    } }
            }
        }
    },
    ["customhanditem1.xml"] = {
        sp = {
            hand_sprite = {
                s = "firefly.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 0
            },
            wave_eft = {
                s = "firefly_particle.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            hit_Sprite = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 14
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "shock_waves",
                sprite = "wave_eft",
                auto = false,
                frames = { { 2, 0 }, { 1, 0 }, { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 } }
            } },
        opt = {
            HideParticlesOnTransform = false,
            IgnoreDefaultDestroyedTileEffect = true,
            PunchSoundOverride = "HAND"
        },
        ps = {
            slash_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 16, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "wave_eft"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        } }
                }
            },
            hit_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = {
                        {
                            k = "Set",
                            n = "sprite",
                            v = "hit_Sprite"
                        },
                        {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        },
                        {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        },
                        {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        },
                        {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        },
                        {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        },
                        {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 15
                        },
                        {
                            k = "Set",
                            n = "finalRotationRate",
                            v = 5
                        },
                        {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        },
                        {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        },
                        {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        },
                        {
                            k = "Random",
                            n = "finalScale",
                            min = { 0.2, 0.2 },
                            max = { 0.5, 0.5 }
                        },
                        {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        },
                        {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        },
                        {
                            k = "Random",
                            n = "finalAngle",
                            min = -360,
                            max = 360
                        },
                        {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 30,
                            aMax = 330,
                            rMin = 13.5,
                            rMax = 150,
                            useFacing = false
                        },
                        {
                            k = "Random",
                            n = "posOffset",
                            min = { 0, 0 },
                            max = { 16, 16 }
                        }
                    }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "hand_sprite",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "hit_particle"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "slash_particle"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    } }
            }
        }
    },
    ["customhanditem11.xml"] = {
        sp = {
            StaffSprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 1,
                fy = 3
            },
            PunchSprite = {
                s = "firefly_particle.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 1
            },
            TileSprite = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 13
            }
        },
        opt = {
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            IgnoreDefaultDamagedTileEffect = true,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true
        },
        ps = {
            TileHitParticle = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "TileSprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -32 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.4,
                            max = 1.2
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -7 },
                            max = { 8, 7 }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "PUNCH",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 270
                        }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "StaffSprite",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 7.3, 7.3 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        onAction = "PUNCH",
                        name = "PunchSprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "ADDITIVE",
                        shadow = false,
                        stretch = true,
                        off = { 0, -24.5 },
                        tint = { 72, 186, 236, 255 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            }
        },
        ts = {
            s = "tiles_page1.png",
            FrameCount = 1,
            EndFrame = { 0, 16 }
        }
    }
};