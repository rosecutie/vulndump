-- Decompiled with Potassium's decompiler.

return {
    ["guardiancharm.xml"] = {
        sp = {
            Sprite10 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 0
            },
            Sprite39 = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 7
            },
            Sprite152 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 5
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "Sprite39",
                time = 300,
                loop = true,
                onState = "Punch.No",
                frames = { { 0, 7 }, { 1, 7 }, { 2, 7 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Punch",
                sprite = "Sprite39",
                time = 400,
                loop = true,
                onState = "Punch.Yes",
                frames = { { 4, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "a_Sprite39",
                sprite = "Sprite39",
                auto = true,
                params = { {
                        name = "alpha",
                        period = 5000,
                        scale = 0.2,
                        offset = 0.7
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "a_bob",
                sprite = "Sprite39",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 3000,
                        scale = 4,
                        offset = 0
                    } }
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
            }, {
                name = "PunchParticle",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = {}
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
            IgnoreDefaultDamagedTileEffect = true
        },
        var = {
            ["arrow.target.offset"] = { 0, 0 }
        },
        ps = {
            PS124 = {
                em = {
                    att = "targetPos2",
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
                            k = "Random",
                            n = "offset",
                            min = { -14, -112 },
                            max = { 14, -112 }
                        }, {
                            k = "SetVar",
                            n = "arrow.target.offset"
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
                    p = { {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 1 } }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "Sprite152"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 280 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        } }
                }
            },
            ps_hit = {
                em = {
                    att = "targetPos2",
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.3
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
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "arrow.target.offset"
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.3
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                            v = "Sprite152"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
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
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "Group",
                        onState = "PunchParticle.Yes",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                name = "PS124"
                            } }
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Sprite10",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true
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
                                } }
                        }
                    }, {
                        t = "Translate",
                        v = { -13, -8, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "Sprite39",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "arrow.target.offset.y",
                        rhs = "0",
                        op = "Set"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_hit"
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
                            pointTowardsPunchTarget = true
                        }
                    } }
            }
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            EndFrame = { 28, 5 }
        }
    },
    ["hairlongbow.xml"] = {
        sp = {
            s_bow = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 6,
                fy = 10
            },
            s_bowGlow = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 7,
                fy = 10
            },
            s_sleeve = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 6
            },
            s_sleeveGlow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 6
            },
            s_chest = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 6
            },
            s_chestGlow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 6
            },
            s_arrow = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 16
            },
            s_tileArrow = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 16
            },
            s_tileDestroyArrow = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 16
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_bow",
                sprite = "s_bow",
                time = 2000,
                loop = true,
                onState = "Punch.False",
                frames = { { 6, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bowPunch",
                sprite = "s_bow",
                time = 200,
                loop = true,
                onState = "Punch.True",
                frames = { { 7, 10 }, { 7, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bowGlowNoPunch",
                sprite = "s_bowGlow",
                time = 2000,
                loop = true,
                onState = "Punch.False",
                frames = { { 7, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bowGlowPunchSprite",
                sprite = "s_bowGlow",
                time = 200,
                loop = true,
                onState = "Punch.True",
                frames = { { 7, 10 }, { 7, 11 } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_bowGlow",
                sprite = "s_bowGlow",
                time = 2000,
                loop = true,
                onState = "Punch.False",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_sleeveGlow",
                sprite = "s_sleeveGlow",
                time = 2000,
                loop = true,
                onState = "Punch.False",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_chestGlow",
                sprite = "s_chestGlow",
                time = 2000,
                loop = true,
                onState = "Punch.False",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_bowGlowPunch",
                sprite = "s_bowGlow",
                time = 3000,
                loop = true,
                onState = "Punch.True",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_sleeveGlowPunch",
                sprite = "s_sleeveGlow",
                time = 3000,
                loop = true,
                onState = "Punch.True",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_chestGlowPunch",
                sprite = "s_chestGlow",
                time = 3000,
                loop = true,
                onState = "Punch.True",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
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
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            RenderBackArmBuild = true,
            IgnoreDefaultDamagedTileEffect = true,
            IncludeAllActions = true,
            HideParticlesOnTransform = true
        },
        var = {
            projectile_angle = 0,
            projectile_offset = { 0, 0 }
        },
        ps = {
            ps_punchProjectile = {
                updateStage = "RenderBackHandItem",
                updateState = "Punch.True",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -3, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_arrow"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "SetVar",
                            n = "projectile_offset"
                        } }
                }
            },
            ps_tileArrow = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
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
                            v = "s_tileArrow"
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
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "projectile_offset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "projectile_angle"
                        } }
                }
            },
            ps_tileDestroyArrow = {
                em = {
                    p = { {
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
                            v = "s_tileDestroyArrow"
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
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "projectile_offset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "projectile_angle"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 0 }, { 0.7, 1 }, { 0.9, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderFrontArm = {
                val = "playerCenter",
                acts = { {
                        t = "SpriteRender",
                        name = "s_chest",
                        blend = "PREMULTIPLIED_ALPHA",
                        useFixRot = true,
                        fixRot = 0,
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_chestGlow",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        useFixRot = true,
                        fixRot = 0,
                        off = { 0, -16 }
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
                        name = "s_bow",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -2, -2 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_bowGlow",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        rotOff = true,
                        off = { -2, -2 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_sleeve",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -3, 11 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_sleeveGlow",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        rotOff = true,
                        off = { -3, 11 },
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
                            armAngle = 1500,
                            isAdditive = true
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_tileArrow"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_tileDestroyArrow"
                    } }
            }
        },
        ts = {
            s = "particles10.png",
            FrameCount = 4,
            EndFrame = { 21, 1 }
        }
    },
    ["hairofeostre.xml"] = {
        sp = {
            s_front_hair = {
                s = "particles_large17.png",
                w = 64,
                h = 64
            },
            s_back_hair = {
                s = "particles_large17.png",
                w = 64,
                h = 64
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_front_hair",
                sprite = "s_front_hair",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 8, 4 }, { 9, 4 }, { 10, 4 }, { 11, 4 }, { 12, 4 }, { 13, 4 }, { 14, 4 }, { 15, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "a_back_hair",
                sprite = "s_back_hair",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 } }
            } },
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
                        t = "SpriteRender",
                        name = "s_back_hair",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            RenderHair = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_front_hair",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["hairoffionn.xml"] = {
        sp = {
            item_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "item_animation",
                sprite = "item_Sprite",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 8, 13 }, { 9, 13 }, { 10, 13 }, { 11, 13 }, { 12, 13 }, { 13, 13 } }
            } },
        rr = {
            RenderHair = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["haloofautumnleaves.xml"] = {
        sp = {
            s_back = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 6
            },
            s_godRays = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 6
            },
            s_leaves = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 5
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_back",
                sprite = "s_back",
                time = 2000,
                loop = true,
                auto = true,
                curves = { {
                        name = "pos.y",
                        kf = { { 0, -2 }, { 0.5, 2 }, { 1, -2 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_godRays",
                sprite = "s_godRays",
                frames = { { 12, 6 }, { 13, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "a_leaves",
                sprite = "s_leaves",
                frames = { { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            UserNameOffset = 8
        },
        ps = {
            ps_godrays = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -28 }
                        }, {
                            k = "Set",
                            n = "enable",
                            v = true
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = false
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
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_godRays"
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
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_leaves_right = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -32 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.75,
                            max = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_leaves"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -16 },
                            max = { 0, 16 }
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
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.3,
                            max = 0.4
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 5, 10 }
                        }, {
                            k = "Random",
                            n = "gravityVector",
                            min = { 0, 5 },
                            max = { 0, 10 }
                        } }
                }
            },
            ps_leaves_left = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -32 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.75,
                            max = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.7
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_leaves"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 16 },
                            max = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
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
                            kf = { { 0, 0.5 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.3,
                            max = 0.4
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 5, 10 }
                        }, {
                            k = "Random",
                            n = "gravityVector",
                            min = { 0, 5 },
                            max = { 0, 10 }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_back",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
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
            }
        }
    },
    ["harpoflove.xml"] = {
        sp = {
            item_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32
            },
            heart_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 14
            },
            sparkle_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            musicNote_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 14
            },
            musicStav_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 15
            },
            hit_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            danceParticle_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 14
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Idle_Anim",
                sprite = "item_Sprite",
                onAction = "IDLE|WALK|JUMP|FALL",
                frames = { { 16, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "Punch_Anim",
                sprite = "item_Sprite",
                time = 800,
                loop = true,
                onAction = "PUNCH|DANCE",
                frames = { { 17, 10 }, { 18, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "MusicStav_Anim",
                sprite = "musicStav_Sprite",
                time = 800,
                loop = true,
                onAction = "PUNCH",
                frames = { { 24, 15 }, { 25, 15 }, { 26, 15 }, { 27, 15 }, { 28, 15 }, { 29, 15 }, { 30, 15 }, { 31, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "Sparkle_Anim",
                sprite = "sparkle_Sprite",
                auto = false,
                frames = { { 30, 14 }, { 31, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "Hit_Anim",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 30, 14 }, { 31, 14 }, { 28, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "DanceParticle_Anim",
                sprite = "danceParticle_Sprite",
                auto = false,
                frames = { { 29, 14 }, { 28, 14 } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            IgnoreDefaultDamagedTileEffect = true,
            IncludeAllActions = true
        },
        ps = {
            note_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.3
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    autoLifeTimeToTarget = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "musicNote_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -10,
                            aMax = 10,
                            rMin = 150,
                            rMax = 160,
                            useFacing = false
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.6, 0.6 }, { 1, 1, 1 } }
                        } }
                }
            },
            heart_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.3
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    autoLifeTimeToTarget = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "heart_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -10,
                            aMax = 10,
                            rMin = 150,
                            rMax = 160,
                            useFacing = false
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Select",
                            n = "initialScale",
                            vals = { { 0.5, 0.5 }, { 1, 1 } }
                        } }
                }
            },
            sparkle_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.3
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    autoLifeTimeToTarget = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -10,
                            aMax = 10,
                            rMin = 150,
                            rMax = 160,
                            useFacing = false
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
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
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 10
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "hit_Sprite"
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 40,
                            rMax = 60,
                            useFacing = false
                        } }
                }
            },
            dance_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -26 }
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.4
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "danceParticle_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -15, 0 },
                            max = { 15, 0 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, -10 },
                            max = { 5, -20 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                val = "0,16",
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        stretch = false,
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
                        onAction = "PUNCH",
                        name = "musicStav_Sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        stretch = true,
                        off = { 0, 0 },
                        flip = { 1, 0 },
                        tint = { 255, 255, 255, 255 }
                    } }
            },
            Update = {
                acts = { {
                        t = "MusicSource",
                        onAction = "DANCE",
                        MusicFile = "audio/aibellharp.wav"
                    }, {
                        t = "AvatarTransform",
                        onAction = "DANCE",
                        cls = "Emotion",
                        sets = {
                            emotion = "CHILLED|CHILLED2",
                            interval = 1000
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "DANCE",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -90
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "DANCE",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -90,
                            pulseArmScale = 25,
                            pulseArmRate = 500
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "DANCE",
                        name = "dance_particle"
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "note_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "heart_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "sparkle_particle"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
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
                            pointTowardsPunchTarget = true,
                            pulseArmScale = 25,
                            pulseArmRate = 500
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Emotion",
                        sets = {
                            emotion = "CHILLED|CHILLED2",
                            interval = 1000
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "note_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "heart_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "sparkle_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "dance_particle"
                    } }
            }
        }
    },
    ["harvestbroomstick.xml"] = {
        sp = {
            s_Left = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 22
            },
            s_Right = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 23
            },
            s_leaves = {
                s = "particles5.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 13
            },
            s_legs = {
                s = "player_sit.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_leaves",
                sprite = "s_leaves",
                frames = { { 12, 13 }, { 13, 13 }, { 14, 13 }, { 15, 13 }, { 12, 14 }, { 13, 14 }, { 14, 14 }, { 15, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "a_stick_left",
                sprite = "s_Left",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 27, 22 }, { 28, 22 }, { 29, 22 }, { 30, 22 } }
            }, {
                t = "SpriteAnimation",
                name = "a_stick_right",
                sprite = "s_Right",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 27, 23 }, { 28, 23 }, { 29, 23 }, { 30, 23 } }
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
            ClothingOffsetFromShoes = -6,
            UserNameOffset = 12,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsToRenderPants = false,
            IsRidingBird = true,
            IgnorePunchTypeCheck = true,
            ShouldHover = true
        },
        ps = {
            ps_leaves = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.025,
                            max = 0.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_leaves"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { 90, -90 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, -10 }, { 0.2, -20, -10 }, { 0.4, 50, -10 }, { 0.6, -50, -10 }, { 0.8, 50, -10 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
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
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 0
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
            RenderShoes = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { 0, 10, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_Left",
                                alignL = "DOWN_LEFT",
                                alignR = "DOWN_RIGHT",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                name = "s_Right",
                                alignL = "DOWN_RIGHT",
                                alignR = "DOWN_LEFT",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { 0, -7, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_legs",
                                tint = "SKINORPANTS"
                            } }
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
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Moving",
                        name = "ps_leaves"
                    } }
            }
        }
    },
    ["healingantennae.xml"] = {
        sp = {
            s_HealthCross = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 8
            },
            s_antenna = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 28
            },
            s_antenna_glow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 28
            },
            s_antenna_glow2 = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 28
            },
            s_antenna_skin = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 28
            },
            s_aura = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 9
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_antenna_glow",
                sprite = "s_antenna_glow",
                time = 3000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            } },
        sm = { {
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
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            UserNameOffset = 7
        },
        ps = {
            ps_Aura = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Punch",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.15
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
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -3, 3 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.4, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -100 }
                        } }
                }
            },
            ps_HealthCross = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Punch",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 16, -20 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.2,
                            max = 0.4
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
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_HealthCross"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -32, 32 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.1, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 1
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -50 }
                        } }
                }
            }
        },
        rr = {
            RenderFaceItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_antenna_skin",
                        align = "DOWN_CENTER",
                        tint = "SKIN",
                        off = { 0, -15.5 }
                    }, {
                        t = "Group",
                        onState = "Action.Punch",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_antenna_glow2",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -15.5 }
                            } }
                    }, {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_antenna",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { 0, -15.5 }
                            }, {
                                t = "SpriteRender",
                                name = "s_antenna_glow",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -15.5 }
                            } }
                    } }
            }
        }
    },
    ["heavyartillery.xml"] = {
        sp = {
            s_equipFront = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 1
            },
            s_equip = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 8
            },
            s_equipGlow = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 8
            },
            s_muzzle = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 25
            },
            s_projectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 10
            },
            s_hit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 10
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_equipGlow",
                sprite = "s_equipGlow",
                time = 3000,
                loop = true,
                auto = true,
                onState = "Motion.Idle",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_equip",
                time = 1000,
                loop = true,
                auto = true,
                onState = "Motion.Idle",
                frames = { { 7, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_move",
                sprite = "s_equip",
                time = 200,
                loop = true,
                auto = true,
                onState = "Motion.Move",
                frames = { { 9, 8 }, { 10, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_equip",
                time = 1000,
                loop = true,
                auto = true,
                onState = "Motion.Punch",
                frames = { { 11, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_punchMove",
                sprite = "s_equip",
                time = 200,
                loop = true,
                auto = true,
                onState = "Motion.PunchMove",
                frames = { { 12, 8 }, { 13, 8 } }
            } },
        sm = { {
                name = "Motion",
                states = { "Idle", "Move", "Punch", "PunchMove" },
                tr = { {
                        from = "Move|Punch|PunchMove",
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
                    }, {
                        from = "Idle|Punch|PunchMove",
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
                                } }
                        }
                    }, {
                        from = "Idle|Move|PunchMove",
                        to = "Punch",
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
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Idle|Move|Punch",
                        to = "PunchMove",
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
                                    v = "PUNCH"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            ps_projectile = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { 0, -11 }, { 22, -11 } }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_projectile"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            },
            ps_muzzle = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { 10, -11 }, { 32, -11 } }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_muzzle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        } }
                }
            },
            ps_hitFlash = {
                updateStage = "OnDamagedTile",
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
                            v = "s_hit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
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
            RenderBackpack = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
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
                    }, {
                        t = "Translate",
                        v = { 0, -32, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_equip",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle",
                        name = "s_equipGlow",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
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
                                    t = "IsSleepingOnaBed",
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
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Punch|Motion.PunchMove",
                        name = "s_equipFront",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -16, -16 }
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
    ["helicaptor.xml"] = {
        sp = {
            s_hat = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 14
            },
            s_speedline = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 5
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_equip",
                sprite = "s_hat",
                time = 400,
                loop = true,
                onState = "Motion.OnGround",
                frames = { { 0, 14 }, { 1, 14 }, { 2, 14 }, { 3, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "a_jumpfall",
                sprite = "s_hat",
                time = 400,
                loop = true,
                onState = "Motion.InAir",
                frames = { { 4, 14 }, { 5, 14 }, { 6, 14 }, { 7, 14 } }
            } },
        sm = { {
                name = "Motion",
                states = { "OnGround", "InAir" },
                tr = { {
                        from = "InAir",
                        to = "OnGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "OnGround",
                        to = "InAir",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            }, {
                name = "Action",
                states = { "None", "Jump" },
                tr = { {
                        from = "Jump",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None",
                        to = "Jump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    } }
            } },
        opt = {
            IncludeAllActions = true,
            UserNameOffset = 8
        },
        ps = {
            JumpLines = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Jump",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_speedline"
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
            }
        },
        rr = {
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_hat",
                        align = "DOWN_CENTER",
                        off = { 0, -28 }
                    } }
            }
        }
    },
    ["hestia3.xml"] = {
        sp = {
            md_sprite = {
                s = "hestia.png",
                w = 64,
                h = 64
            },
            md_punch = {
                s = "hestia.png",
                w = 64,
                h = 64
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "ge_punch_eff",
                sprite = "md_punch",
                time = 120,
                loop = false,
                frames = { { 2, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Idle_Animation",
                sprite = "md_sprite",
                time = 800,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Punch_Animation",
                sprite = "md_sprite",
                time = 400,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Jump_Animation",
                sprite = "md_sprite",
                time = 600,
                onState = "Motion.Jump",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Fall_Animation",
                sprite = "md_sprite",
                time = 600,
                onState = "Motion.Fall",
                frames = { { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Walk_Animation",
                sprite = "md_sprite",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch", "Respawn" },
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
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isAttacking"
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
                            mode = "and",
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
            JumpEndStateRange = 100,
            ClothingOffsetFromShoes = 10000,
            IsRidingBird = true,
            IsVehicle = true,
            UserNameOffset = 30,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false
        },
        ps = {
            ps_punchCurved = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 30, -10030 }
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "md_punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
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
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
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
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_sprite",
                        shadow = true,
                        off = { 0, -10028 },
                        scale = { 1, 1 }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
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
                    } }
            },
            OnPunchStart = {
                acts = {}
            }
        }
    },
    ["holidaylightsscarf.xml"] = {
        sp = {
            s_scarf = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 14
            },
            s_scarfGlow = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 15
            },
            s_sleeve = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 23
            },
            s_sleeveGlow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 24
            },
            s_sparkles = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 27
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "a_glowingSleeve",
                sprite = "s_sleeveGlow",
                time = 1000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_glowingScarf",
                sprite = "s_scarfGlow",
                time = 1000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_scarfFall",
                sprite = "s_scarf",
                time = 200,
                loop = true,
                onState = "playerState.Fall",
                frames = { { 14, 1 }, { 15, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_scarfGlowFall",
                sprite = "s_scarfGlow",
                time = 200,
                loop = true,
                onState = "playerState.Fall",
                frames = { { 14, 2 }, { 15, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_scarfGlowIdle",
                sprite = "s_scarfGlow",
                time = 800,
                loop = true,
                onState = "playerState.Idle",
                frames = { { 7, 15 }, { 8, 15 }, { 9, 15 }, { 10, 15 }, { 11, 15 }, { 12, 15 }, { 13, 15 }, { 14, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_scarfGlowJump",
                sprite = "s_scarfGlow",
                time = 800,
                loop = true,
                onState = "playerState.Jump",
                frames = { { 15, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_scarfIdle",
                sprite = "s_scarf",
                time = 800,
                loop = true,
                onState = "playerState.Idle",
                frames = { { 7, 14 }, { 8, 14 }, { 9, 14 }, { 10, 14 }, { 11, 14 }, { 12, 14 }, { 13, 14 }, { 14, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_scarfJump",
                sprite = "s_scarf",
                time = 800,
                loop = true,
                onState = "playerState.Jump",
                frames = { { 15, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sleeveFall",
                sprite = "s_sleeve",
                time = 200,
                loop = true,
                onState = "playerState.Fall",
                frames = { { 21, 23 }, { 22, 23 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sleeveGlowFall",
                sprite = "s_sleeveGlow",
                time = 200,
                loop = true,
                onState = "playerState.Fall",
                frames = { { 21, 24 }, { 22, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sleeveGlowIdle",
                sprite = "s_sleeveGlow",
                time = 800,
                loop = true,
                onState = "playerState.Idle",
                frames = { { 24, 24 }, { 25, 24 }, { 26, 24 }, { 27, 24 }, { 28, 24 }, { 29, 24 }, { 30, 24 }, { 31, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sleeveGlowJump",
                sprite = "s_sleeveGlow",
                time = 800,
                loop = true,
                onState = "playerState.Jump",
                frames = { { 23, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sleeveIdle",
                sprite = "s_sleeve",
                time = 800,
                loop = true,
                onState = "playerState.Idle",
                frames = { { 24, 23 }, { 25, 23 }, { 26, 23 }, { 27, 23 }, { 28, 23 }, { 29, 23 }, { 30, 23 }, { 31, 23 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sleeveJump",
                sprite = "s_sleeve",
                time = 800,
                loop = true,
                onState = "playerState.Jump",
                frames = { { 23, 23 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sparkles",
                sprite = "s_sparkles",
                frames = { { 21, 27 }, { 22, 27 }, { 23, 27 } }
            }
        },
        sm = { {
                name = "playerState",
                states = { "Idle", "Fall", "Jump" },
                tr = { {
                        from = "Jump|Fall",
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
                        from = "Fall|Idle",
                        to = "Jump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    }, {
                        from = "Jump|Idle",
                        to = "Fall",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true
        },
        ps = {
            ps_Sparkles = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderChestBackItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.15,
                            max = 0.25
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
                            k = "Random",
                            n = "offset",
                            min = { -32, -32 },
                            max = { 24, -6 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_sparkles"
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
                            kf = { { 0, 0 }, { 0.3, 1 }, { 38, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.8, 0.8 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.3,
                            max = 0.6
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.85
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 15,
                            max = 60
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_sleeve",
                        off = { -19, -13.5 }
                    }, {
                        t = "SpriteRender",
                        name = "s_sleeveGlow",
                        shadow = false,
                        off = { -19, -13.5 }
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_scarf",
                        off = { -4, -32 }
                    }, {
                        t = "SpriteRender",
                        name = "s_scarfGlow",
                        shadow = false,
                        off = { -4, -32 }
                    } }
            }
        }
    },
    ["hornedcrown.xml"] = {
        sp = {
            hatForegroundSprite = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 8
            },
            hatBackgroundSprite = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 8
            },
            lineSprite = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 29
            },
            sparkSprite = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 29
            }
        },
        ps = {
            LineAura = {
                updateStage = "AddClothingParticles",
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
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "lineSprite"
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
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.1, 0.5 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = { 5, 0.5 },
                            max = { 3, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            LineMoveAura = {
                updateStage = "AddClothingParticles",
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
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "lineSprite"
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
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.5, 0.5 },
                            max = { 1.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 60,
                            rMax = 60,
                            useFacing = false
                        } }
                }
            },
            SparksAura = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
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
                            v = "sparkSprite"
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
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 35,
                            rMax = 35,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            RenderBackHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "hatBackgroundSprite",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "hatForegroundSprite",
                        align = "DOWN_CENTER"
                    } }
            }
        }
    },
    ["horsezodiacmedallion2026.xml"] = {
        sp = {
            s_hand = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 3
            },
            s_coin = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 14
            },
            s_coinTrail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 14
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_coin",
                sprite = "s_coin",
                time = 1200,
                loop = true,
                frames = { { 19, 14 }, { 20, 14 }, { 21, 14 }, { 22, 14 }, { 23, 14 }, { 24, 14 }, { 25, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "a_luteTrail",
                sprite = "s_coinTrail",
                time = 300,
                loop = true,
                frames = { { 16, 14 }, { 17, 14 }, { 18, 14 } }
            } },
        opt = {
            IgnorePunchTypeCheck = true
        },
        ps = {
            ps_coin = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1.19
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
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = 6000,
                            hAmplitude = 25,
                            hTimeOffset = 0,
                            vAmplitude = 6,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 0,
                            minScale = 0.4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_coin"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.2
                        } }
                }
            },
            ps_coinTrail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                        }, {
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = 6000,
                            hAmplitude = 25,
                            hTimeOffset = 0,
                            vAmplitude = 6,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 0,
                            minScale = 0.4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_coinTrail"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialRotationRate",
                            kf = { { 0, 15 }, { 1, 5 } }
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
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.3,
                            max = 0.6
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, -3 },
                            max = { 2, 3 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            }
        },
        rr = {
            RenderInFront = {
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
                        name = "ps_coin"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_coinTrail"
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
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_coinTrail"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_coin"
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_hand",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["hutao.xml"] = {
        sp = {
            hutao = {
                s = "hutao.png",
                w = 96,
                h = 64
            },
            p_effect = {
                s = "hutao.png",
                w = 96,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "hutao_idle",
                sprite = "hutao",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "hutao_walk",
                sprite = "hutao",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "hutao_jump",
                sprite = "hutao",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "hutao_fall",
                sprite = "hutao",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 2, 2 }, { 3, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "hutao_punch",
                sprite = "hutao",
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
            UserNameOffset = 40,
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
                        name = "hutao",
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
    ["icydaggersofdeepestwinter.xml"] = {
        sp = {
            s_frontDagger = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 23
            },
            s_backDagger = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 23
            },
            s_aura = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 8
            },
            s_projectile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 26
            },
            s_hitShrapnel = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 28
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_aura",
                sprite = "s_aura",
                frames = { { 13, 8 }, { 14, 8 }, { 15, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_hitShrapnel",
                sprite = "s_hitShrapnel",
                frames = { { 21, 28 }, { 22, 28 } }
            } },
        sm = { {
                name = "Motion",
                states = { "Idle", "Move", "Punch" },
                tr = { {
                        from = "Move|Punch",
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
                    }, {
                        from = "Idle|Punch",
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
                                } }
                        }
                    }, {
                        from = "Idle|Move",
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
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = false,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false,
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            ps_punchProjectile = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Punch",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.01,
                            max = 0.1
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
                            n = "offset",
                            v = { 8, -16 }
                        } }
                },
                pt = {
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
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 0 }, { 0.2, 1 }, { 1, 1 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -8 },
                            max = { 10, 8 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "offset"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_punchSmoke = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.01,
                            max = 0.1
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
                            v = 2.5
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.2, 0.2 }, { 1, 0.4, 0.6 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            ps_frontSmoke = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Idle",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, -12 },
                            max = { 6, -12 }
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
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.2, 0.2 }, { 1, 0.2, 0.3 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        } }
                }
            },
            ps_backSmoke = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Idle",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 14, -12 },
                            max = { 22, -12 }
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
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.2, 0.2 }, { 1, 0.2, 0.3 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        } }
                }
            },
            ps_frontSmokeMove = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.01,
                            max = 0.1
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
                            k = "Random",
                            n = "offset",
                            min = { -2, -15 },
                            max = { 6, -15 }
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
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.2, 0.2 }, { 1, 0.4, 0.6 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        } }
                }
            },
            ps_backSmokeMove = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.01,
                            max = 0.1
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
                            k = "Random",
                            n = "offset",
                            min = { 14, -15 },
                            max = { 22, -15 }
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
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.2, 0.2 }, { 1, 0.4, 0.6 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        } }
                }
            },
            ps_shrapnel = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 16
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_hitShrapnel"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1.1, 1.1 }, { 1, 0, 0 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Random",
                            n = "offset",
                            min = -8,
                            max = 8
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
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
                        t = "ParticleSystemRender",
                        name = "ps_backSmoke"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_backSmokeMove"
                    }, {
                        t = "SpriteRender",
                        name = "s_backDagger",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -2, 5 },
                        rotPt = { 0, 1 }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_frontDagger",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0.5 }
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
                            animTime = 200
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 1, 360 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 200
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 180 }, { 1, 540 } }
                            } }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_shrapnel"
                    } }
            }
        }
    },
    ["immortaldavinci.xml"] = {
        sp = {
            s_wings = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 6
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_equip",
                sprite = "s_wings",
                time = 1200,
                loop = true,
                onState = "Action.Equip",
                frames = { { 7, 6 } }
            }, {
                t = "SequenceAnimation",
                name = "a_BackJump",
                onState = "Action.Jump",
                seq = { {
                        t = "SpriteAnimation",
                        name = "a_BackJump1",
                        sprite = "s_wings",
                        time = 100,
                        frames = { { 10, 6 }, { 7, 6 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_BackJump2",
                        sprite = "s_wings",
                        time = 200,
                        frames = { { 8, 6 }, { 9, 6 }, { 10, 6 }, { 10, 6 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_wings",
                time = 1000,
                loop = true,
                onState = "Action.Fall",
                frames = { { 10, 6 } }
            } },
        sm = { {
                name = "Action",
                states = { "Equip", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Jump",
                        to = "Equip",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Equip|Fall",
                        to = "Jump",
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
                        from = "Equip|Jump",
                        to = "Fall",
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
            } },
        opt = {
            IgnorePunchTypeCheck = true
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_wings",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -7, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wings",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 7, -16 },
                        flip = { 1, 0 }
                    } }
            }
        }
    },
    ["immortalnightvisiongoggles.xml"] = {
        sp = {
            equip_Sprite = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 10
            }
        },
        opt = {
            IgnorePunchTypeCheck = true,
            IsNightVision = true,
            NightVisionColour = { 201, 15, 71 }
        },
        rr = {
            RenderFaceItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "equip_Sprite",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["immortalsonicbusterkatana.xml"] = {
        sp = {
            Strap = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 25
            },
            sword_Sprite = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 7,
                fy = 12
            },
            sword_back_Sprite = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 10
            },
            sword_back_glowing_Sprite = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 10
            },
            sword_back_glowing_front_Sprite = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 10
            },
            sword_slash_sparkle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 25
            },
            sword_slash_Sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 25
            },
            hit_Sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 25
            },
            hit_slash_Sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 25
            },
            breakStamp = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 25
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "sword_glowing_Sprite_idle",
                sprite = "sword_back_glowing_front_Sprite",
                time = 5000,
                loop = true,
                onState = "Action.None",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "sword_glowing_Sprite_punch",
                sprite = "sword_back_Sprite",
                time = 100,
                loop = true,
                onState = "Action.Punch",
                curves = {}
            }, {
                t = "SpriteAnimation",
                name = "sword_slash_frames",
                sprite = "sword_slash_Sprite",
                auto = false,
                frames = { { 8, 25 }, { 9, 25 } }
            }, {
                t = "SpriteAnimation",
                name = "sword_sparkle_frames",
                sprite = "sword_slash_sparkle",
                auto = false,
                frames = { { 4, 25 }, { 5, 25 }, { 6, 25 }, { 7, 25 } }
            }, {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 0, 25 }, { 1, 25 }, { 2, 25 } }
            } },
        sm = { {
                name = "Action",
                states = { "None", "Punch" },
                tr = { {
                        from = "None",
                        to = "Punch",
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
                        from = "Punch",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    } }
            } },
        opt = {
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDestroyedTileEffect = true,
            PunchSoundOverride = "HAND",
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true
        },
        ps = {
            trail_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 16
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -6, -8 },
                            max = { 6, 8 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "sword_slash_sparkle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                }
            },
            slash_particle = {
                secondary = "trail_particle",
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
                            k = "Random",
                            n = "offset",
                            min = { 0, -12 },
                            max = { 0, 12 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "sword_slash_Sprite"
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
                            min = 0.2,
                            max = 0.5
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
            },
            p_hit_slash = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "particlesToEmit",
                            min = 1,
                            max = 4
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "hit_slash_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -10 },
                            max = { 10, 10 }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.7,
                            max = 1
                        } }
                }
            },
            break_particle_stamp = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "breakStamp"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1.3, 1.3 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                val = "1.23,7.3",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "sword_Sprite"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "hit_particle"
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "SpriteRender",
                        name = "Strap",
                        align = "DOWN_CENTER",
                        useFixRot = true,
                        fixRot = 0
                    } }
            },
            RenderBackArm = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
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
                    }, {
                        t = "SpriteRender",
                        name = "sword_back_Sprite",
                        useFixRot = true,
                        fixRot = 0,
                        off = { -0.2, -32 }
                    }, {
                        t = "StopIf",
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
                        t = "SpriteRender",
                        name = "sword_back_glowing_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        useFixRot = true,
                        fixRot = 0,
                        off = { -0.2, -32 }
                    }, {
                        t = "SpriteRender",
                        name = "sword_back_glowing_front_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        useFixRot = true,
                        fixRot = 0,
                        off = { -0.2, -32 }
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
                            armName = "arm2Angle",
                            armAngle = 1200,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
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
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "break_particle_stamp"
                    } }
            }
        }
    },
    ["immortalswordfishsword.xml"] = {
        sp = {
            s_sword = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 5,
                fy = 11
            },
            s_punchCurve = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 4
            },
            s_punchAura = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 7
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_punchCurve",
                sprite = "s_punchCurve",
                loop = false,
                auto = false,
                frames = { { 14, 4 }, { 15, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "a_punchAura",
                sprite = "s_punchAura",
                time = 350,
                loop = true,
                auto = false,
                frames = { { 6, 7 }, { 0, 7 }, { 1, 7 }, { 2, 7 }, { 3, 7 }, { 4, 7 }, { 5, 7 } }
            } },
        sm = { {
                name = "Punch",
                states = { "False", "True" },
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
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true
        },
        ps = {
            punch_aura = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 12, -16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.35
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
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchAura"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.35
                        } }
                }
            },
            punch_projectile = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 8, -16 }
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchCurve"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 1.5 }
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
            RenderHandItem = {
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
                        name = "s_sword",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, 8 },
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
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 1500,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 0
                        }
                    } }
            }
        }
    },
    ["incognitohat.xml"] = {
        sp = {
            s_hatForeground = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 14
            },
            s_hatBackground = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 14
            },
            s_hatForegroundGlow = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 26
            },
            s_orb1 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 26
            },
            s_orb2 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 26
            },
            s_orb3 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 26
            }
        },
        opt = {
            IsToRenderParticlesWhenShrunken = true
        },
        ps = {
            Arc1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -28 }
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
                        }, {
                            k = "OrbitOffset",
                            maxScale = 1,
                            hasOrbit = true,
                            hOrbitPeriod = -2400,
                            hAmplitude = 40,
                            hTimeOffset = 0,
                            vAmplitude = 8,
                            vOrbitPeriod = -3600,
                            vTimeOffset = 0,
                            minScale = 0.5
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_orb1"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        } }
                }
            },
            Arc2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -28 }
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
                        }, {
                            k = "OrbitOffset",
                            maxScale = 1,
                            hasOrbit = true,
                            hOrbitPeriod = -2400,
                            hAmplitude = 40,
                            hTimeOffset = 800,
                            vAmplitude = 8,
                            vOrbitPeriod = -1800,
                            vTimeOffset = 835,
                            minScale = 0.5
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_orb2"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        } }
                }
            },
            Arc3 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -28 }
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
                        }, {
                            k = "OrbitOffset",
                            maxScale = 1,
                            hasOrbit = true,
                            hOrbitPeriod = -2400,
                            hAmplitude = 40,
                            hTimeOffset = 1600,
                            vAmplitude = 8,
                            vOrbitPeriod = -5000,
                            vTimeOffset = 1670,
                            minScale = 0.5
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_orb3"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "Arc1"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "Arc2"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "Arc3"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "Arc1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "Arc2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "Arc3"
                    } }
            },
            RenderHat = {
                acts = { {
                        t = "Group",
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
                                t = "SpriteRender",
                                name = "s_hatForegroundGlow",
                                align = "DOWN_CENTER",
                                shadow = false,
                                off = { 0, 3 },
                                scale = { 1.1, 1.1 }
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_hatForeground",
                        align = "DOWN_CENTER",
                        off = { 0, 9 },
                        scale = { 1.15, 1.15 }
                    } }
            }
        }
    },
    ["infinityaura.xml"] = {
        sp = {
            fireSprite1 = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            },
            fireSprite2 = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            },
            lightningSprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            windBackSprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            },
            windFrontSprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            },
            windFeetSprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            rocksSprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            speedLinesSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 11
            },
            timeDilation = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 6
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "fireAnimation1",
                sprite = "fireSprite1",
                time = 1600,
                loop = true,
                auto = false,
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "fireAnimation2",
                sprite = "fireSprite2",
                time = 1600,
                loop = true,
                auto = false,
                frames = { { 10, 5 }, { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 }, { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "lightningAnimation",
                sprite = "lightningSprite",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 12, 11 }, { 13, 11 }, { 14, 11 }, { 15, 11 }, { 16, 11 }, { 17, 11 }, { 18, 11 }, { 19, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "windBackAnimation",
                sprite = "windBackSprite",
                time = 800,
                loop = true,
                auto = false,
                frames = { { 4, 6 }, { 5, 6 }, { 6, 6 }, { 7, 6 }, { 8, 6 }, { 9, 6 }, { 10, 6 }, { 11, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "WindFrontAnimation",
                sprite = "windFrontSprite",
                time = 800,
                loop = true,
                auto = false,
                frames = { { 4, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 }, { 8, 7 }, { 9, 7 }, { 10, 7 }, { 11, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "windFeetAnimation",
                sprite = "windFeetSprite",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 0, 11 }, { 1, 11 }, { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "rocksAnimation",
                sprite = "rocksSprite",
                time = 400,
                loop = true,
                auto = false,
                frames = { { 8, 11 }, { 9, 11 }, { 10, 11 }, { 11, 11 } }
            }
        },
        ps = {
            fireParticle1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 8, -20 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                            v = "fireSprite1"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = false
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 0.9 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.5
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -35 },
                            max = { 0, -45 }
                        } }
                }
            },
            fireParticle2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -8, -20 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                            v = "fireSprite2"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 0.9 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.5
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -35 },
                            max = { 0, -45 }
                        } }
                }
            },
            windBackParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                    randomSpriteFrame = false,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "windBackSprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.2, 1.2 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -40 },
                            max = { 0, -50 }
                        } }
                }
            },
            windFrontParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -21 }
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                    randomSpriteFrame = false,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "windFrontSprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.2, 1.2 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -40 },
                            max = { 0, -50 }
                        } }
                }
            },
            windFeetLeftParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -18, -14 }
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                            v = "windFeetSprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.2, 0.5 }, { 0.6, 0.2 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.2,
                            max = 0.3
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -10, 0 },
                            max = { -30, 0 }
                        } }
                }
            },
            windFeetRightParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, -14 }
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                            v = "windFeetSprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.2,
                            max = 0.3
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 10, 0 },
                            max = { 30, 0 }
                        } }
                }
            },
            rocksParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "rocksSprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_NORMAL"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.4, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -30,
                            max = 30
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -10, -60 },
                            max = { 10, -70 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -18, 0 },
                            max = { 18, 0 }
                        } }
                }
            },
            speedLinesParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -4 }
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "speedLinesSprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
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
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 0 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 0.2, 1, 0.3 }, { 1, 2, 0.3 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.2,
                            max = 0.3
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 230,
                            aMax = 310,
                            rMin = 150,
                            rMax = 200,
                            useFacing = false
                        }, {
                            k = "Multiply",
                            n = "offset"
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "fireParticle1"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "fireParticle2"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "windBackParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "rocksParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "windFrontParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "speedLinesParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "windFeetLeftParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "windFeetRightParticle"
                    } }
            },
            RenderAura = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "fireParticle1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "fireParticle2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "windBackParticle"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        name = "lightningSprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -12 },
                        scale = { 1.3, 0.7 }
                    }, {
                        t = "SpriteRender",
                        name = "timeDilation",
                        off = { 0, -24 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "rocksParticle"
                    }, {
                        t = "ParticleSystemRender",
                        name = "speedLinesParticle"
                    }, {
                        t = "ParticleSystemRender",
                        name = "windFrontParticle"
                    }, {
                        t = "ParticleSystemRender",
                        name = "windFeetLeftParticle"
                    }, {
                        t = "ParticleSystemRender",
                        name = "windFeetRightParticle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "fireParticle1"
                    }, {
                        t = "ParticleSystemOff",
                        name = "fireParticle2"
                    }, {
                        t = "ParticleSystemOff",
                        name = "windBackParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "rocksParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "speedLinesParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "windFrontParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "windFeetLeftParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "windFeetRightParticle"
                    } }
            }
        }
    },
    ["jadesdaijostaff.xml"] = {
        sp = {
            Staff_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 1
            },
            Staff_Sprite_Idle = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 1
            },
            Strap = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 13
            },
            BackPack = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 13
            },
            sword_slash_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 18
            },
            hit_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 17
            },
            smoke_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 17
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "staff_rotation_anim",
                sprite = "Staff_Sprite",
                time = 500,
                loop = true,
                onState = "playerState.Punch",
                facing = "RIGHT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 }, { 1, 360 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "staff_rotation_anim_left",
                sprite = "Staff_Sprite",
                time = 500,
                loop = true,
                onState = "playerState.Punch",
                facing = "LEFT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 }, { 1, -360 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "staff_idle_anim",
                sprite = "Staff_Sprite_Idle",
                time = 100,
                loop = true,
                onState = "playerState.Idle|playerState.ZombiePunch",
                facing = "RIGHT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 20 }, { 1, 20 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "staff_idle_anim_left",
                sprite = "Staff_Sprite_Idle",
                time = 100,
                loop = true,
                onState = "playerState.Idle|playerState.ZombiePunch",
                facing = "LEFT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, -20 }, { 1, -20 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "staff_punch_anim",
                sprite = "Staff_Sprite",
                time = 50,
                auto = false,
                onState = "playerState.Punch",
                frames = { { 15, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "staff_idle",
                sprite = "Staff_Sprite_Idle",
                time = 50,
                auto = false,
                onState = "playerState.Idle",
                frames = { { 15, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "smoke_anim",
                sprite = "smoke_sprite",
                time = 500,
                auto = false,
                frames = { { 9, 19 }, { 10, 19 }, { 11, 19 }, { 12, 19 }, { 13, 19 }, { 14, 19 }, { 15, 19 }, { 16, 19 }, { 17, 19 }, { 18, 19 } }
            }
        },
        sm = { {
                name = "playerState",
                states = { "Idle", "Punch", "ZombiePunch" },
                tr = { {
                        from = "ZombiePunch|Punch",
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
                        from = "ZombiePunch|Idle",
                        to = "Punch",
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
                        from = "Idle|Punch",
                        to = "ZombiePunch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    } }
            } },
        opt = {
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PunchSoundOverride = "HAND",
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sword_slash_Sprite"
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
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.3, 0.3 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 2, 2.5 }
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
                            v = 0
                        }, {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 6,
                            max = 8
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "hit_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "finalRotationRate",
                            v = 5
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.2,
                            max = 0.5
                        }, {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 80,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { 0, 0 },
                            max = { 16, 16 }
                        } }
                }
            },
            smoke_particle = {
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
                            v = "smoke_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.3, 1.3 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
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
                            armAngle = 1280,
                            isAdditive = true
                        }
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_STAR_FIGHTER_REBEL_RAIDER",
                                    slot = "SHOES"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_STAR_FIGHTER_IMPERIAL_ENFORCER",
                                    slot = "SHOES"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "PUNCH",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -60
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
                        onState = "playerState.Punch",
                        name = "Staff_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -0.1, 8.3 }
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "SpriteRender",
                        name = "Strap",
                        align = "DOWN_CENTER",
                        useFixRot = true,
                        fixRot = 0
                    } }
            },
            RenderInFront = {
                acts = {}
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
            RenderBackArm = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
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
                    }, {
                        t = "SpriteRender",
                        onState = "playerState.Idle|playerState.ZombiePunch",
                        name = "Staff_Sprite_Idle",
                        useFixRot = true,
                        fixRot = 0,
                        off = { 0, -12 }
                    }, {
                        t = "SpriteRender",
                        onAction = "JUMP|JUMPSTART|FALL|IDLE|WALK|PUNCH|SWIM",
                        name = "BackPack",
                        useFixRot = true,
                        fixRot = 0,
                        off = { 0.5, -16 }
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
                        name = "smoke_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "smoke_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "smoke_particle"
                    } }
            }
        }
    },
    ["justdancefilter.xml"] = {
        sp = {
            Sprite27 = {
                s = "",
                w = 128,
                h = 128,
                fx = 0,
                fy = 0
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
        var = {
            saturationValue = 0.5,
            brightnessValue = 4,
            contrastValue = -0.75,
            sittingOffset = { 0, 0, 0 },
            sittingOffsetTemp = { -1, -1, -1 }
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
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PLAYER_SHADOW"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_COLORED_SHADOW"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RENDER_TARGET"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_ENCHANTED_ROBE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_WINGS_OF_INFINITY",
                                    slot = "BACKPACK"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = "saturationValue",
                            brightness = "brightnessValue",
                            contrast = "contrastValue"
                        }
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PLAYER_SHADOW"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_COLORED_SHADOW"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RENDER_TARGET"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_ENCHANTED_ROBE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_WINGS_OF_INFINITY",
                                    slot = "BACKPACK"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "CHESTITEM",
                            seedFG = false
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "SHIRT",
                            seedFG = false
                        }
                    } }
            }
        }
    },
    ["justicelens.xml"] = {
        sp = {
            Sprite9 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 1
            },
            Sprite32 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 1
            },
            Sprite185 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 14
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Animation329",
                sprite = "Sprite185",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 0, 14 }, { 1, 14 }, { 2, 14 }, { 3, 14 } }
            } },
        sm = { {
                name = "Moving",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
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
                        from = "No",
                        to = "Yes",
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
            AdditionalClothingOffset = 0,
            AllowChangePunchType = false,
            ClothingOffsetFromShoes = 0,
            DefaultRenderMannequinHandItem = true,
            DisableDefaultAncestralParticleEffects = false,
            DisableWalkAnimation = false,
            EnableBobbingOffset = false,
            HasDeathParticles = false,
            HideAngelOnDeath = false,
            HideAvatarOnDeath = false,
            HideParticlesOnSleepingInBed = false,
            HideParticlesOnTheaterSeat = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = false,
            IgnoreDefaultDestroyedTileEffect = false,
            IgnoreParticlesInShadowMods = true,
            IgnorePunchTypeCheck = true,
            IgnorePunchTypeCheckForNormalPunchOnly = false,
            IgnorePunchTypeDamagedTileCheck = false,
            IncludeAllActions = false,
            IsBed = false,
            IsCar = false,
            IsFacingChangeDisabled = false,
            IsHorse = false,
            IsNightVision = false,
            IsPetWithLight = false,
            IsPulseShoes = false,
            IsRidingBird = false,
            IsRv = false,
            IsSkateboard = false,
            IsSurfboard = false,
            IsToRenderPants = true,
            IsToRenderParticlesWhenShrunken = false,
            IsVehicle = false,
            JumpEndStateRange = 0,
            NeedRenderBareFeetWithShoesItem = false,
            NeedRenderPet = false,
            PetOffsetDuplication = { 32, 0 },
            PlayDefaultPunchAudio = true,
            RenderBackArmAfterItem = false,
            RenderBackArmBuild = true,
            RenderBackArmInTheFront = false,
            RenderBackArmInfected = false,
            RenderFrontArmInTheFront = false,
            RenderFrontArmInfected = false,
            RenderShoesWithMermaidTail = true,
            RenderWhenZombie = true,
            ShoesHidesBodyLegs = false,
            ShoesShouldIgnoreRaptorLegsOffset = false,
            ShouldHover = true,
            SleepHidesPlayer = false,
            UseActionsWithStates = false,
            UsePetForceFaceTime = true,
            UseRecoilAnim = false,
            UserNameOffset = 0
        },
        ps = {
            PS119 = {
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
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -1, -26 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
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
                    randomSpriteFrame = true,
                    UseParentEmitterAngle = false,
                    UseParentScale = false,
                    UseParentVariantId = false,
                    usePlayerFacing = true,
                    velocityRelativeToPlayerSpeed = false,
                    p = { {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite185"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        } }
                }
            },
            PS343 = {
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
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 8, -26 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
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
                    randomSpriteFrame = true,
                    UseParentEmitterAngle = false,
                    UseParentScale = false,
                    UseParentVariantId = false,
                    usePlayerFacing = true,
                    velocityRelativeToPlayerSpeed = false,
                    p = { {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite185"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        } }
                }
            },
            PS383 = {
                em = {
                    att = "targetPos",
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
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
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
                    randomSpriteFrame = true,
                    UseParentEmitterAngle = false,
                    UseParentScale = false,
                    UseParentVariantId = false,
                    usePlayerFacing = true,
                    velocityRelativeToPlayerSpeed = false,
                    p = { {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = false
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite185"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        } }
                }
            }
        },
        rr = {
            RenderFaceItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Sprite32",
                        align = "DOWN_CENTER",
                        blend = "NORMAL",
                        shadow = false
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "FACEITEM",
                            seedFG = false
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "SHIRT",
                            seedFG = false
                        }
                    }, {
                        t = "SpriteRender",
                        name = "Sprite9",
                        align = "DOWN_CENTER",
                        blend = "NORMAL",
                        shadow = false
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "Group",
                        onState = "Punch.No",
                        acts = { {
                                t = "ParticleSystemOff",
                                name = "PS119"
                            }, {
                                t = "ParticleSystemOff",
                                name = "PS343"
                            } }
                    }, {
                        t = "Group",
                        onState = "Punch.Yes",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                name = "PS119"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "PS343"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "PS383"
                            } }
                    } }
            },
            Update = {
                acts = { {
                        t = "Group",
                        onState = "Moving.No",
                        acts = {}
                    }, {
                        t = "Group",
                        onState = "Moving.Yes",
                        acts = { {
                                t = "Group",
                                onState = "Punch.No",
                                acts = { {
                                        t = "AvatarTransform",
                                        cls = "ArmAngle",
                                        sets = {
                                            armName = "arm2Angle",
                                            armAngle = 45
                                        }
                                    }, {
                                        t = "AvatarTransform",
                                        cls = "ArmAngle",
                                        sets = {
                                            armName = "arm1Angle",
                                            armAngle = -45
                                        }
                                    } }
                            }, {
                                t = "Group",
                                onState = "Punch.Yes",
                                acts = {}
                            } }
                    }, {
                        t = "AvatarTransform",
                        cls = "FootPosition",
                        sets = {
                            foot1y = 0.1,
                            foot2y = 0.1
                        }
                    } }
            },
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
                            slot = "FACEITEM",
                            seedFG = false
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "SHIRT",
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
            }
        }
    },
    ["kaido.xml"] = {
        sp = {
            kaido = {
                s = "KAIDO.png",
                w = 150,
                h = 150
            },
            p_effect = {
                s = "pkaido.png",
                w = 124,
                h = 96,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "kaido_idle",
                sprite = "kaido",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "kaido_walk",
                sprite = "kaido",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "kaido_jump",
                sprite = "kaido",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "kaido_fall",
                sprite = "kaido",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "kaido_punch",
                sprite = "kaido",
                time = 400,
                loop = false,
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
            UserNameOffset = 55,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true,
            ShouldHover = true
        },
        ps = {
            puncheffect = {
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.002,
                            max = 0.004
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 30, -67 }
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
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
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
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.6, 0.6 }, { 3, 2, 1 } }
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
                        name = "kaido",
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
    ["keqing.xml"] = {
        sp = {
            keqing = {
                s = "keqing.png",
                w = 96,
                h = 64
            },
            p_effect = {
                s = "keqing.png",
                w = 96,
                h = 64,
                fx = 2,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "keqing_idle",
                sprite = "keqing",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "keqing_walk",
                sprite = "keqing",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "keqing_jump",
                sprite = "keqing",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "keqing_fall",
                sprite = "keqing",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 4, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "keqing_punch",
                sprite = "keqing",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 2, 3 }, { 3, 3 }, { 1, 3 }, { 0, 3 } }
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
            UserNameOffset = 40,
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
                        name = "keqing",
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
    ["kiwijetpack.xml"] = {
        sp = {
            s_jetpack = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 14
            },
            s_strap = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 14
            },
            s_particle = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 19
            }
        },
        sm = { {
                name = "Mobility",
                states = { "OnGround", "InAir" },
                tr = { {
                        from = "InAir",
                        to = "OnGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "OnGround",
                        to = "InAir",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            } },
        opt = {
            ShouldHover = true,
            HideParticlesOnTheaterSeat = true
        },
        ps = {
            JuiceDrop1 = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -23, -16 }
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
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_particle"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -5, 0 },
                            max = { 5, 0 }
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 10, 10 },
                            max = { -10, 30 }
                        } }
                }
            },
            JuiceDrop2 = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 23, -16 }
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
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_particle"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -5, 0 },
                            max = { 5, 0 }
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 10, 10 },
                            max = { -10, 30 }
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
                        onState = "Mobility.OnGround",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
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
            RenderFrontpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_jetpack",
                        align = "DOWN_CENTER",
                        off = { -16, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_jetpack",
                        align = "DOWN_CENTER",
                        off = { 16, 0 },
                        flip = { 1, 0 }
                    } }
            }
        }
    },
    ["kiwikhopeshes.xml"] = {
        sp = {
            s_frontSword = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 28
            },
            s_backSword = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 28
            },
            sword_slash_Sprite = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 23
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "sword_slash_frames",
                sprite = "sword_slash_Sprite",
                auto = false,
                frames = { { 0, 23 }, { 1, 23 } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInTheFront = true
        },
        ps = {
            slash_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 9, -18 }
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
                            v = "sword_slash_Sprite"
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
                            n = "initialScale",
                            v = { 1, 1 }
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
                            x = 0.8,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.8,
                            angle = 0
                        } }
                }
            }
        },
        rr = {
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
                        v = { 4, 5, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_backSword",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        rotPt = { 0, 1 }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "Translate",
                        v = { 7.5, 1.5, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_frontSword",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotPt = { 0, 1 }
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
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "slash_particle"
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
                            animTime = 300
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 1, 360 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 300
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 180 }, { 1, 540 } }
                            } }
                    } }
            }
        }
    },
    ["kiwiumbrella.xml"] = {
        sp = {
            s_umbrella = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 8
            },
            s_juiceDrops = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 25
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_umbrellaClosed",
                sprite = "s_umbrella",
                time = 1000,
                loop = true,
                onState = "Motion.OnGround",
                frames = { { 13, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_umbrellaOpen",
                sprite = "s_umbrella",
                time = 1000,
                loop = true,
                onState = "Motion.InAir",
                frames = { { 14, 8 } }
            } },
        sm = { {
                name = "Motion",
                states = { "OnGround", "InAir" },
                tr = { {
                        from = "InAir",
                        to = "OnGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "OnGround",
                        to = "InAir",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            RenderFrontArmInTheFront = true
        },
        ps = {
            ps_doubleJump = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -36 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 16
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
                            v = "s_juiceDrops"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 75,
                            rMax = 125,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Motion.InAir",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -140
                        }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Motion.OnGround",
                        name = "s_umbrella",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 3, 17 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.InAir",
                        name = "s_umbrella",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        useFixRot = true,
                        fixRot = 0,
                        off = { 6, 16 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_doubleJump"
                    } }
            }
        }
    },
    ["kurama.xml"] = {
        sp = {
            item_Sprite = {
                s = "kurama.png",
                w = 320,
                h = 320,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "fireAnimation1",
                sprite = "item_Sprite",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 4, 0 }, { 3, 0 }, { 2, 0 }, { 1, 0 }, { 0, 0 } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "item_stretch",
                sprite = "item_Sprite",
                onState = "playerState.Punch|playerState.Idle",
                params = { {
                        name = "scale.x",
                        offset = 1,
                        period = 1500,
                        scale = 0.03
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "item_stretch",
                sprite = "item_Sprite",
                onState = "playerState.Punch|playerState.Idle",
                params = { {
                        name = "scale.y",
                        offset = 1,
                        period = 1750,
                        scale = 0.03
                    } }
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
        rr = {
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { -32, -160 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Emotion",
                        sets = {
                            emotion = "ANGRY"
                        }
                    } }
            }
        }
    },
    ["kuwiistutelar.xml"] = {
        sp = {
            Sprite27 = {
                s = "",
                w = 128,
                h = 128,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "Animation131",
                sprite = "Sprite27",
                time = 100,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.5 }, { 1, 0.5 } }
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "Animation145",
                sprite = "Sprite27",
                auto = true,
                onState = "GroundAir.OnGround",
                params = { {
                        name = "scale.x",
                        offset = 1.5,
                        period = 3000,
                        scale = 0.05
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "Animation156",
                sprite = "Sprite27",
                auto = true,
                onState = "GroundAir.OnGround",
                params = { {
                        name = "scale.y",
                        offset = 1.5,
                        period = 2500,
                        scale = 0.05
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "Animation175",
                sprite = "Sprite27",
                auto = false,
                onState = "GroundAir.InAir",
                params = { {
                        name = "scale.x",
                        offset = 1.5,
                        period = 1250,
                        scale = 0.05
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "Animation185",
                sprite = "Sprite27",
                auto = false,
                onState = "GroundAir.InAir",
                params = { {
                        name = "scale.y",
                        offset = 1.5,
                        period = 1500,
                        scale = 0.05
                    } }
            } },
        sm = { {
                name = "GroundAir",
                states = { "OnGround", "InAir" },
                tr = { {
                        from = "InAir",
                        to = "OnGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "OnGround",
                        to = "InAir",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            } },
        opt = {
            AdditionalClothingOffset = 0,
            AllowChangePunchType = false,
            ClothingOffsetFromShoes = 0,
            DefaultRenderMannequinHandItem = true,
            DisableDefaultAncestralParticleEffects = true,
            DisableWalkAnimation = false,
            EnableBobbingOffset = false,
            HasDeathParticles = false,
            HideAngelOnDeath = false,
            HideAvatarOnDeath = false,
            HideParticlesOnSleepingInBed = false,
            HideParticlesOnTheaterSeat = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = false,
            IgnoreDefaultDestroyedTileEffect = false,
            IgnoreParticlesInShadowMods = true,
            IgnorePunchTypeCheck = false,
            IgnorePunchTypeCheckForNormalPunchOnly = false,
            IgnorePunchTypeDamagedTileCheck = false,
            IncludeAllActions = false,
            IsBed = false,
            IsCar = false,
            IsFacingChangeDisabled = false,
            IsHorse = false,
            IsNightVision = false,
            IsPetWithLight = false,
            IsPulseShoes = false,
            IsRidingBird = false,
            IsRv = false,
            IsSkateboard = false,
            IsSurfboard = false,
            IsToRenderPants = true,
            IsToRenderParticlesWhenShrunken = false,
            IsVehicle = false,
            JumpEndStateRange = 0,
            NeedRenderBareFeetWithShoesItem = false,
            NeedRenderPet = false,
            PetOffsetDuplication = { 32, 0 },
            PlayDefaultPunchAudio = true,
            RenderBackArmAfterItem = false,
            RenderBackArmBuild = true,
            RenderBackArmInTheFront = false,
            RenderBackArmInfected = false,
            RenderFrontArmInTheFront = false,
            RenderFrontArmInfected = false,
            RenderShoesWithMermaidTail = true,
            RenderWhenZombie = true,
            ShoesHidesBodyLegs = false,
            ShoesShouldIgnoreRaptorLegsOffset = false,
            ShouldHover = false,
            SleepHidesPlayer = false,
            UseActionsWithStates = false,
            UsePetForceFaceTime = true,
            UseRecoilAnim = false,
            UserNameOffset = 0
        },
        rr = {
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "PlayerSpriteRender"
                    }, {
                        t = "Translate",
                        force = false,
                        v = { -6, -20, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "Sprite27",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = false
                    } }
            }
        }
    },
    ["laceparasol.xml"] = {
        sp = {
            closed_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 11
            },
            open_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 18
            },
            jump_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 11
            },
            heart_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 18
            },
            heartSparkle_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 18
            }
        },
        an = {
            {
                t = "SequenceAnimation",
                name = "idle_sequence",
                onAction = "IDLE",
                seq = { {
                        t = "VisibilityAnimation",
                        sprite = "open_Sprite"
                    }, {
                        t = "VisibilityAnimation",
                        sprite = "closed_Sprite"
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "VisibilityAnimation",
                        sprite = "closed_Sprite"
                    }, {
                        t = "VisibilityAnimation",
                        sprite = "open_Sprite"
                    }, {
                        t = "SpriteCurveAnimation",
                        sprite = "open_Sprite",
                        time = 2000,
                        loop = true,
                        curves = { {
                                name = "rotation",
                                kf = { { 0, 0 }, { 1, 360 } }
                            } }
                    } }
            },
            {
                t = "VisibilityAnimation",
                name = "show_closed",
                sprite = "closed_Sprite",
                onAction = "WALK|PUNCH"
            },
            {
                t = "SpriteCurveAnimation",
                name = "rotate_jump_right",
                sprite = "jump_Sprite",
                loop = true,
                onAction = "JUMP|FALL",
                facing = "RIGHT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 140 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "rotate_jump_left",
                sprite = "jump_Sprite",
                loop = true,
                onAction = "JUMP|FALL",
                facing = "LEFT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 220 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "heart_frames",
                sprite = "heart_Sprite",
                frames = { { 1, 18 }, { 2, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "heartSparkle_frames",
                sprite = "heartSparkle_Sprite",
                frames = { { 3, 18 }, { 4, 18 }, { 5, 18 } }
            }
        },
        opt = {
            IgnorePunchTypeCheck = true
        },
        ps = {
            smoke_hearts = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 25
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "heart_Sprite"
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
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -40, -20 },
                            max = { 40, 20 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -30,
                            max = 30
                        } }
                }
            },
            fall_heartSparkle = {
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
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 7
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.15
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "heartSparkle_Sprite"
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
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 250 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -15, -40 },
                            max = { 15, -20 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        } }
                }
            },
            jump_hearts = {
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
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 20
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "heartSparkle_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -25, -80 },
                            max = { 25, 0 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 0.5 }, { 1, 0 } }
                        } }
                }
            },
            jump_heartSparkle = {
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
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 20
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "heartSparkle_Sprite"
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
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, 0 },
                            max = { 0, 10 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -25, -50 },
                            max = { 25, 20 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 0.5 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onAction = "JUMP|JUMPDOUBLE|FALL",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -140
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "smoke_hearts"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "FALL",
                        name = "fall_heartSparkle"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "jump_heartSparkle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "smoke_hearts"
                    }, {
                        t = "ParticleSystemOff",
                        name = "fall_heartSparkle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jump_heartSparkle"
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onAction = "IDLE|WALK|PUNCH",
                        name = "closed_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, 16 }
                    }, {
                        t = "SpriteRender",
                        onAction = "IDLE",
                        name = "open_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -2, 5 },
                        scale = { 0.75, 0.75 },
                        rotPt = { 0, -1.6 }
                    }, {
                        t = "SpriteRender",
                        onAction = "JUMP|FALL",
                        name = "jump_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 5, 16 }
                    } }
            }
        }
    },
    ["ladybugshell.xml"] = {
        sp = {
            s_Wing = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "s_Wing_idle",
                sprite = "s_Wing",
                time = 50,
                loop = true,
                onState = "Action.Idle",
                frames = { { 12, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_jump",
                sprite = "s_Wing",
                time = 100,
                loop = true,
                onState = "Action.JumpStraight|Action.FallStraight",
                frames = { { 10, 0 }, { 11, 0 } }
            } },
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
                        name = "s_Wing",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -3.45, -13.6 }
                    } }
            }
        }
    },
    ["lanternschronoreaper.xml"] = {
        sp = {
            s_death = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_feather = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 4
            },
            s_fog = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 4
            },
            s_projectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 4
            },
            s_scythe = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 10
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
            },
            {
                t = "SpriteAnimation",
                name = "a_death",
                sprite = "s_death",
                time = 800,
                onState = "IsDying.True",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 15, 0 } }
            }
        },
        sm = {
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
                name = "IsDying",
                states = { "False", "True" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE",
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
            }
        },
        opt = {
            IncludeAllActions = true,
            HideAngelOnDeath = true,
            HideAvatarOnDeath = true,
            RenderFrontArmInfected = true,
            RenderFrontArmInTheFront = true,
            DefaultRenderMannequinHandItem = false,
            IsPetWithLight = true
        },
        var = {
            ["context.pos"] = { 1120, 768 },
            ["boomerang.Offset"] = { 0, -8 },
            ["target.pos"] = { 912, 688 },
            calculatedPos = { 1120, 768 },
            boomerangAngle = 24.5,
            sittingOffset = { 0, 0, 0 }
        },
        ps = {
            ps_feather = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Moving",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -17, -2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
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
                            v = 10
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -15, -10 },
                            max = { 15, -5 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.2
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0.2, -20, 0 }, { 0.4, 50, 0 }, { 0.6, -50, 0 }, { 0.8, 50, 0 }, { 1, 0, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialAngle",
                            kf = { { 0, 0 }, { 0.2, -15 }, { 0.4, 15 }, { 0.6, -15 }, { 0.8, 15 } }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 30 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = false
                        } }
                }
            },
            ps_fogLocal = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Idle",
                em = {
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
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
                            v = "s_fog"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, -16 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.25 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.3465, 0.2567, 0.5343 }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 2, 2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 10,
                            rMax = 30,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_fogWorld = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Moving",
                em = {
                    p = { {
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
                            v = 10
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_fog"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -12, 0 },
                            max = { 12, -24 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.25 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.3036, 0.2214, 0.4755 }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1.25, 1.25 }, { 1, 2, 2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 10,
                            rMax = 20,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_punch_projectile = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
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
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "worldPos",
                            src = "calculatedPos"
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.04
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "boomerangAngle"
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
                        t = "ArithmethicOperation",
                        onState = "PunchAnim.Off",
                        lhs = "calculatedPos.x",
                        rhs = "sittingOffset.x",
                        op = "Substract"
                    }, {
                        t = "ArithmethicOperation",
                        onState = "PunchAnim.Off",
                        lhs = "calculatedPos.y",
                        rhs = "sittingOffset.y",
                        op = "Substract"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isBattleLeash"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "SpriteRender",
                        onState = "IsDying.True",
                        name = "s_death",
                        align = "CENTER",
                        off = { 0, -8 }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "Group",
                        onState = "IsDying.False",
                        acts = { {
                                t = "SpriteRender",
                                onState = "PunchAnim.Off",
                                name = "s_scythe",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                off = { 0, 8 },
                                rotPt = { 0, 1 }
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                                name = "ps_punch_projectile"
                            } }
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
            }
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            EndFrame = { 28, 3 }
        }
    },
    ["lightninglordstrousers.xml"] = {
        sp = {
            s_ElectricAura = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 4
            },
            s_HitEffect = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 8
            },
            s_HitSparkles = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 6
            },
            s_Pants = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 9
            },
            s_PunchParticle = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 7
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_ElectricAura",
                sprite = "s_ElectricAura",
                time = 500,
                loop = true,
                auto = true,
                frames = { { 7, 4 }, { 8, 4 }, { 9, 4 }, { 10, 4 }, { 11, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "a_HitEffect",
                sprite = "s_HitEffect",
                time = 500,
                frames = { { 10, 8 }, { 6, 8 }, { 7, 8 }, { 8, 8 }, { 9, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_HitSparkles",
                sprite = "s_HitSparkles",
                time = 200,
                frames = { { 29, 6 }, { 30, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PunchParticle",
                sprite = "s_PunchParticle",
                time = 400,
                loop = true,
                onState = "Action.Punch",
                frames = { { 29, 7 }, { 30, 7 } }
            } },
        sm = { {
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
            } },
        opt = {
            IncludeAllActions = true,
            IgnorePunchTypeCheck = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            IgnorePunchTypeDamagedTileCheck = true
        },
        ps = {
            ps_HitEffect = {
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
                            v = "s_HitEffect"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_HitSparkles = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 15
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_HitSparkles"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 75,
                            rMax = 120,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            RenderPants = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Pants",
                        align = "DOWN_CENTER"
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
                        name = "s_ElectricAura",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        tint = { 255, 255, 255, 255 }
                    }, {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flipPeriod = true,
                            period = 300,
                            flip = { 0, 1 }
                        }
                    }, {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionTargetOffset",
                        sets = {
                            targetOffsetRange = { 10, 10 }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Action.Punch",
                        name = "s_PunchParticle",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        stretch = true,
                        off = { 0, -12 },
                        tint = { 255, 255, 255, 255 }
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_HitEffect"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_HitSparkles"
                    } }
            }
        }
    },
    ["linksmugunghwa.xml"] = {
        sp = {
            s_flower = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 11
            },
            s_petals = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 5
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_flower",
                sprite = "s_flower",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 12, 11 }, { 13, 11 }, { 14, 11 }, { 15, 11 } }
            }, {
                t = "SpriteAnimation",
                name = "a_petals",
                sprite = "s_petals",
                frames = { { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 } }
            } },
        sm = { {
                name = "Trail",
                states = { "Off", "Move", "Sleep" },
                tr = { {
                        from = "Move|Sleep",
                        to = "Off",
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
                                    v = "SLEEP",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Off|Sleep",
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
                                    v = "SLEEP",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Off|Move",
                        to = "Sleep",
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
                                    v = "SLEEP",
                                    op = "Equal"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            UserNameOffset = 20,
            DisableDefaultAncestralParticleEffects = true,
            IncludeAllActions = true
        },
        ps = {
            ps_petals = {
                updateStage = "AddClothingParticles",
                updateState = "Trail.Move",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -34 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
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
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_petals"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -12, -18 },
                            max = { 12, 12 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.8,
                            max = 1
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { 90, -90 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, 0 }, { 0.2, -20, 0 }, { 0.4, 50, 0 }, { 0.6, -50, 0 }, { 0.8, 50, 0 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_petals_sleep = {
                updateStage = "AddClothingParticles",
                updateState = "Trail.Sleep",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -34 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 1,
                            max = 2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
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
                            v = "s_petals"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -18 },
                            max = { 16, 12 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.8,
                            max = 1
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { 90, -90 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, 0 }, { 0.2, -20, 0 }, { 0.4, 50, 0 }, { 0.6, -50, 0 }, { 0.8, 50, 0 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 40 }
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
            RenderBehind = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_flower",
                        off = { -16, -8 }
                    } }
            }
        }
    },
    ["lokiscepter.xml"] = {
        sp = {
            s_punchProjectileTrail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 29
            },
            s_punchProjectile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 29
            },
            s_stickFire = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 29
            },
            s_stick = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 4,
                fy = 6
            },
            s_stickGlow = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 5,
                fy = 6
            },
            s_tileHit = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 9
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_stickGlow",
                sprite = "s_stickGlow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "stick_fire_animation",
                sprite = "s_stickFire",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 20, 29 }, { 21, 29 }, { 22, 29 }, { 23, 29 }, { 24, 29 }, { 25, 29 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_punchProjectileTrailScale",
                sprite = "s_punchProjectileTrail",
                time = 200,
                loop = true,
                onState = "Punch.True",
                curves = { {
                        name = "scale",
                        kf = { { 0, 0.1, 1 }, { 1, 1, 1 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_punchProjectileTrailAlpha",
                sprite = "s_punchProjectileTrail",
                time = 200,
                loop = true,
                onState = "Punch.True",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                    } }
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
            RenderFrontArmInTheFront = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true,
            IgnoreDefaultDamagedTileEffect = true,
            DefaultRenderMannequinHandItem = false
        },
        var = {
            staff_offset = { 16.5, 8, 0 },
            fire_offset_right = { 14, 0, 0 },
            fire_rotation = { 0, 0, 0, 1 },
            fire_offset_down = { 0, -7, 0 }
        },
        ps = {
            ps_punchProjectile = {
                updateStage = "RenderHandItem",
                updateState = "Punch.True",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 34, 10 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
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
                            v = "s_punchProjectile"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "SetVar",
                            n = "projectile_offset"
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
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.6, 0.6 }, { 1, 1.2, 1.2 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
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
                            emotion = "ANGRY"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            angleOffset = 90,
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
            RenderHandItem = {
                acts = { {
                        t = "Translate",
                        v = "staff_offset"
                    }, {
                        t = "SpriteRender",
                        name = "s_stick",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        name = "s_stickGlow",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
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
                    }, {
                        t = "Translate",
                        v = "fire_offset_right"
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.True",
                        name = "s_punchProjectileTrail",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        stretch = true,
                        flip = { 1, 0 }
                    }, {
                        t = "Rotate",
                        v = "fire_rotation",
                        force = true
                    }, {
                        t = "Translate",
                        v = "fire_offset_down"
                    }, {
                        t = "SpriteRender",
                        name = "s_stickFire",
                        blend = "ADDITIVE",
                        shadow = false
                    } }
            }
        }
    },
    ["lord_ultimate.xml"] = {
        sp = {
            ultimate_lord = {
                s = "LORD_ULTIMATE.png",
                w = 256,
                h = 128
            },
            p_effect = {
                s = "LORD_ULTIMATE.png",
                w = 256,
                h = 128,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "ultimate_lord_idle",
                sprite = "ultimate_lord",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "ultimate_lord_walk",
                sprite = "ultimate_lord",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "ultimate_lord_jump",
                sprite = "ultimate_lord",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "ultimate_lord_fall",
                sprite = "ultimate_lord",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 3, 2 }, { 4, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "ultimate_lord_punch",
                sprite = "ultimate_lord",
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
            UserNameOffset = 40,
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
                        name = "ultimate_lord",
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
    ["loveydoveymantle.xml"] = {
        sp = {
            chestBackgroundSprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 14
            },
            chestForegroundSprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 25
            },
            hearthSprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "MantleAnimation",
                sprite = "chestBackgroundSprite",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 10, 14 }, { 11, 14 }, { 12, 14 }, { 13, 14 }, { 14, 14 }, { 15, 14 }, { 12, 14 }, { 13, 14 }, { 10, 14 }, { 11, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "heartTrail",
                sprite = "hearthSprite",
                time = 200,
                frames = { { 2, 2 }, { 3, 2 } }
            } },
        opt = {
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true
        },
        ps = {
            TrialParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -36 }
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
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "hearthSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -11, 0 },
                            max = { 11, 0 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.1,
                            max = 0.25
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.1,
                            max = 1
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, -30 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        } }
                }
            }
        },
        rr = {
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "chestBackgroundSprite",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "chestForegroundSprite",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "ParticleSystemRender",
                        name = "TrialParticle"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "TrialParticle"
                    } }
            }
        }
    },
    ["magicpearls.xml"] = {
        sp = {
            s_Pearl = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 18
            },
            s_PearlGlow = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 19
            },
            s_GodRay = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 6
            },
            s_Trail = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 23
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_GodRay",
                sprite = "s_GodRay",
                frames = { { 10, 6 }, { 11, 6 }, { 12, 6 }, { 13, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Trail",
                sprite = "s_Trail",
                frames = { { 28, 23 }, { 29, 23 }, { 30, 23 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_pearlGlow",
                sprite = "s_PearlGlow",
                time = 2000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.35, 1 }, { 0.65, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "InterpolationVec2Animation",
                name = "a_punchStart",
                time = 1500,
                onState = "PunchAnim.Start",
                var = "movingPos",
                tVar = "target.pos"
            }, {
                t = "InterpolationVec2Animation",
                name = "a_punchContinue",
                time = 30,
                loop = true,
                onState = "PunchAnim.Continue",
                var = "movingPos",
                tVar = "target.pos"
            }, {
                t = "InterpolationVec2Animation",
                name = "a_punchEnd",
                time = 1000,
                onState = "PunchAnim.End",
                var = "movingPos",
                tVar = "initialPos"
            } },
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
            }
        },
        opt = {
            PunchSoundOverride = "HAND",
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderFrontArmInTheFront = true,
            IgnoreDefaultDamagedTileEffect = true
        },
        var = {
            pearlRotation = { 0, 0, 0, 1 },
            pearlRotationInc = 0,
            pearlRotation2 = { 0, 0, 0, 1 },
            pearlRotationInc2 = 0,
            DeltaTime = 0,
            ["context.pos"] = { 0, 0 },
            ["target.pos"] = { 0, 0 },
            initialPos = { 0, 0 },
            handOffsetPos = { 20, -10 },
            handOffsetPosFacing = { 0, 0 },
            movingPos = { 0, 0 },
            pearlContextOffset = { 0, 0, 0 },
            ["Player.GetFacing"] = 0,
            flipX = false
        },
        ps = {
            ps_GodRay = {
                updateStage = "RenderHandItem",
                updateState = "Punch.True",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -1, 9 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_GodRay"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 2.6, 2.6 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "flipX",
                            src = "flipX"
                        } }
                }
            },
            ps_Trail1 = {
                em = {
                    p = { {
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
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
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
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Trail"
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
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 180
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        } }
                }
            },
            ps_Trail2 = {
                em = {
                    p = { {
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
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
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
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Trail"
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
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 180
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        } }
                }
            },
            ps_Trail3 = {
                em = {
                    p = { {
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
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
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
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Trail"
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
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 180
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        } }
                }
            },
            ps_Hit = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 6
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Trail"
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 90,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            RenderInFront = {
                acts = {
                    {
                        t = "ArithmethicOperation",
                        lhs = "initialPos",
                        rhs = "context.pos",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "handOffsetPosFacing",
                        rhs = "handOffsetPos",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "handOffsetPosFacing.x",
                        rhs = "Player.GetFacing",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "initialPos",
                        rhs = "handOffsetPosFacing",
                        op = "Add"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "PunchAnim.Off",
                        lhs = "movingPos",
                        rhs = "initialPos",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "pearlContextOffset",
                        rhs = "context.pos",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "pearlContextOffset",
                        rhs = "movingPos",
                        op = "Substract"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "pearlContextOffset",
                        rhs = "-1,-1,1",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "pearlContextOffset.x",
                        rhs = "Player.GetFacing",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "Facing.Right",
                        lhs = "flipX",
                        rhs = "false",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "Facing.Left",
                        lhs = "flipX",
                        rhs = "true",
                        op = "Set"
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "SubCondition",
                                    sub = {
                                        mode = "and",
                                        list = { {
                                                t = "IsWearing",
                                                v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                                slot = "SHIRT"
                                            }, {
                                                t = "IsInState",
                                                v = true,
                                                n = "PunchAnim.Off"
                                            } }
                                    }
                                } }
                        }
                    },
                    {
                        t = "Translate",
                        v = "pearlContextOffset"
                    },
                    {
                        t = "Rotate",
                        v = "pearlRotation"
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { 0, 6, 0 }
                            }, {
                                t = "Translate",
                                onState = "PunchAnim.Start|PunchAnim.Continue",
                                v = { 0, 2, 0 }
                            }, {
                                t = "Rotate",
                                v = "pearlRotation2"
                            }, {
                                t = "Translate",
                                onState = "PunchAnim.Start|PunchAnim.Continue",
                                v = { 0, 4, 0 }
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "PunchAnim.Start|PunchAnim.End",
                                name = "ps_Trail1"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_Trail1"
                            }, {
                                t = "SpriteRender",
                                name = "s_Pearl",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                useFixRot = true,
                                scale = { 0.25, 0.25 }
                            }, {
                                t = "SpriteRender",
                                name = "s_PearlGlow",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                useFixRot = true,
                                scale = { 0.25, 0.25 }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { -8, 0, 0 }
                            }, {
                                t = "Translate",
                                onState = "PunchAnim.Start|PunchAnim.Continue",
                                v = { -2, 0, 0 }
                            }, {
                                t = "Rotate",
                                v = "pearlRotation2"
                            }, {
                                t = "Translate",
                                onState = "PunchAnim.Start|PunchAnim.Continue",
                                v = { 4, 0, 0 }
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "PunchAnim.Start|PunchAnim.End",
                                name = "ps_Trail2"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_Trail2"
                            }, {
                                t = "SpriteRender",
                                name = "s_Pearl",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                useFixRot = true,
                                scale = { 0.25, 0.25 }
                            }, {
                                t = "SpriteRender",
                                name = "s_PearlGlow",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                useFixRot = true,
                                scale = { 0.25, 0.25 }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { 0, -6, 0 }
                            }, {
                                t = "Translate",
                                onState = "PunchAnim.Start|PunchAnim.Continue",
                                v = { 0, -2, 0 }
                            }, {
                                t = "Rotate",
                                v = "pearlRotation2"
                            }, {
                                t = "Translate",
                                onState = "PunchAnim.Start|PunchAnim.Continue",
                                v = { 0, -4, 0 }
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "PunchAnim.Start|PunchAnim.End",
                                name = "ps_Trail3"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_Trail3"
                            }, {
                                t = "SpriteRender",
                                name = "s_Pearl",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                useFixRot = true,
                                scale = { 0.25, 0.25 }
                            }, {
                                t = "SpriteRender",
                                name = "s_PearlGlow",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                useFixRot = true,
                                scale = { 0.25, 0.25 }
                            } }
                    }
                }
            },
            Update = {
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
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MANNEQUIN"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -90
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Punch.True",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            pointTowardsPunchTarget = true
                        }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "pearlRotationInc",
                        rhs = "90",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "pearlRotationInc",
                        rhs = "DeltaTime",
                        op = "Multiply"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "pearlRotation.x",
                        rhs = "pearlRotationInc",
                        op = "Add"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "pearlRotationInc2",
                        rhs = "600",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "pearlRotationInc2",
                        rhs = "DeltaTime",
                        op = "Multiply"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "pearlRotation2.x",
                        rhs = "pearlRotationInc2",
                        op = "Add"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_Hit"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_Hit"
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
    ["mahiru_sl.xml"] = {
        sp = {
            md_sprite = {
                s = "mahiru2.png",
                w = 128,
                h = 128
            },
            md_punch = {
                s = "mahiru2.png",
                w = 128,
                h = 128
            },
            s_break = {
                s = "",
                w = 32,
                h = 32,
                fx = 10,
                fy = 23
            },
            md_eff = {
                s = "",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_idleHand = {
                s = "",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "ge_punch_eff",
                sprite = "md_punch",
                time = 600,
                loop = true,
                frames = { { 6, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Idle_Animation",
                sprite = "md_sprite",
                time = 800,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "ge_eff",
                sprite = "md_eff",
                time = 800,
                loop = true,
                onState = "Motion.Punch|Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall",
                frames = { { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 8, 0 }, { 9, 0 }, { 10, 0 }, { 11, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "ge_eff2",
                sprite = "md_eff4",
                time = 1000,
                loop = true,
                onState = "Motion.Punch|Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall",
                frames = { { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 }, { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Punch_Animation",
                sprite = "md_sprite",
                time = 600,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Jump_Animation",
                sprite = "md_sprite",
                time = 600,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 2, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Fall_Animation",
                sprite = "md_sprite",
                time = 600,
                onState = "Motion.Fall",
                frames = { { 4, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Walk_Animation",
                sprite = "md_sprite",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "anim_break",
                sprite = "s_break",
                time = 300,
                frames = { { 10, 23 } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch", "Respawn" },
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
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isAttacking"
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
                            mode = "and",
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
            JumpEndStateRange = 100,
            ClothingOffsetFromShoes = 10000,
            IsRidingBird = true,
            IsVehicle = true,
            UserNameOffset = 10,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false
        },
        ps = {
            punch_particle = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 40, -10040 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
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
                            v = "md_punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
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
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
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
            ps_break = {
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
                            v = "s_break"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.7, 0.7 } }
                        } }
                }
            },
            ps_Hand = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderInFront",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -10, -10010 },
                            max = { 10, -10028 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.2,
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
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_idleHand"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -3 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 0.4 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -90,
                            max = -90
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 0.8
                        } }
                }
            }
        },
        rr = {
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "AvatarSilhouetteRender",
                        onState = "Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch"
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_sprite",
                        shadow = true,
                        off = { -5, -10048 },
                        scale = { 0.8, 0.8 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_eff",
                        shadow = true,
                        off = { -3, -10040 },
                        scale = { 1, 1 }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_break"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_break"
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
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
                    } }
            },
            OnPunchStart = {
                acts = {}
            }
        }
    },
    ["maniacalmobilesuitwings.xml"] = {
        sp = {
            item_Sprite = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 8
            },
            item_glow_Sprite = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 8
            },
            sparkle_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 26
            },
            jump_trail_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 25
            },
            jump_sparkle_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 28
            },
            jump_heart_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 27
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "wing_glow",
                sprite = "item_glow_Sprite",
                time = 4000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            } },
        opt = {
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true
        },
        ps = {
            sparklesLeft = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -18.5, -13 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, 10 },
                            max = { 20, 20 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 2, 0 }
                        } }
                }
            },
            sparklesRight = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 18.5, -13 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, 10 },
                            max = { 20, 20 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 2, 0 }
                        } }
                }
            },
            jumpTrailLeft = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = { -18, 0 }
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_trail_sprite"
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
                            v = { 0.75, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 250 }
                        } }
                }
            },
            jumpTrailRight = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = { 18, 0 }
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_trail_sprite"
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
                            v = { 0.75, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 250 }
                        } }
                }
            },
            jumpSparkleLeft = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = { -18, 8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_sparkle_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -5, 0 },
                            max = { 5, 5 }
                        } }
                }
            },
            jumpSparkleRight = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = { 18, 8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_sparkle_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -5, 0 },
                            max = { 5, 5 }
                        } }
                }
            },
            jumpHeartsLeft = {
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
                            v = { -18, 8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_heart_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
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
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.2 }
                        }, {
                            k = "Increment",
                            n = "initialScale"
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.2, 0.6 }
                        }, {
                            k = "Increment",
                            n = "finalScale"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -30 }
                        }, {
                            k = "Increment",
                            n = "worldPos"
                        } }
                }
            },
            jumpHeartsRight = {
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
                            v = { 18, 8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_heart_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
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
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.2 }
                        }, {
                            k = "Increment",
                            n = "initialScale"
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.2, 0.6 }
                        }, {
                            k = "Increment",
                            n = "finalScale"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -30 }
                        }, {
                            k = "Increment",
                            n = "worldPos"
                        } }
                }
            },
            randomWingSparklesLeft = {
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
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -180, 180 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -32, -32 },
                            max = { -16, 0 }
                        } }
                }
            },
            randomWingSparklesRight = {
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
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -180, 180 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 16, 0 },
                            max = { 32, -32 }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { -4, -32 }
                    }, {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 4, -32 },
                        flip = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "item_glow_Sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { -4, -32 }
                    }, {
                        t = "SpriteRender",
                        name = "item_glow_Sprite",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 4, -32 },
                        flip = { 1, 0 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH",
                        name = "sparklesLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "jumpTrailLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "jumpSparkleLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "jumpHeartsLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH",
                        name = "sparklesRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "jumpTrailRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "jumpSparkleRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "jumpHeartsRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "randomWingSparklesLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "randomWingSparklesRight"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "sparklesLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpTrailLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpSparkleLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpHeartsLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "sparklesRight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpTrailRight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpSparkleRight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpHeartsRight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "randomWingSparklesLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "randomWingSparklesRight"
                    } }
            }
        }
    },
    ["mantleofcorn.xml"] = {
        sp = {
            s_back = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 13
            },
            s_front = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 10
            },
            s_popcorn = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 22
            },
            s_flash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 22
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_back",
                sprite = "s_back",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 7, 13 }, { 8, 13 }, { 9, 13 }, { 10, 13 }, { 11, 13 }, { 12, 13 }, { 13, 13 }, { 14, 13 } }
            }, {
                t = "SpriteAnimation",
                name = "a_popcorn",
                sprite = "s_popcorn",
                time = 200,
                frames = { { 10, 22 }, { 11, 22 } }
            } },
        sm = { {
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
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            UserNameOffset = 8
        },
        ps = {
            ps_flash = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Punch",
                renderStage = "RenderChestBackItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
                        }, {
                            k = "Set",
                            n = "enable",
                            v = true
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = false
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
                            v = "s_flash"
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
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -8 },
                            max = { 16, 0 }
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_popcorn = {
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_popcorn"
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
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 225,
                            aMax = 315,
                            rMin = 60,
                            rMax = 100,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        } }
                }
            }
        },
        rr = {
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_back",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_front",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["march7th_model.xml"] = {
        sp = {
            p_effect = {
                s = "march7th_model.png",
                w = 64,
                h = 96,
                fx = 0,
                fy = 3
            },
            march7th = {
                s = "march7th_model.png",
                w = 64,
                h = 96
            },
            march7th_fall_sprite = {
                s = "march7th_fall.png",
                w = 96,
                h = 96,
                fx = 99,
                fy = 99
            },
            march7th_punch_sprite = {
                s = "march7th_punch.png",
                w = 128,
                h = 128,
                fx = 99,
                fy = 99
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "march7th_idle",
                sprite = "march7th",
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "march7th_walk",
                sprite = "march7th",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "march7th_jump",
                sprite = "march7th",
                time = 300,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "march7th_fall",
                sprite = "march7th_fall_sprite",
                onState = "Motion.Fall",
                frames = { { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "march7th_punch",
                sprite = "march7th_punch_sprite",
                time = 600,
                loop = true,
                auto = true,
                onState = "Action1.Punch",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "bow_slash_frames",
                sprite = "p_effect",
                time = 250,
                loop = true,
                auto = true,
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Move",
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
                        from = "Idle|Move",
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
            },
            {
                name = "Action1",
                states = { "Idle", "Punch", "ZombiePunch" },
                tr = { {
                        from = "ZombiePunch|Punch",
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
                        from = "ZombiePunch|Idle",
                        to = "Punch",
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
                        from = "Idle|Punch",
                        to = "ZombiePunch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    } }
            }
        },
        opt = {
            UserNameOffset = 40,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            HasDeathParticles = true,
            IgnorePunchTypeCheck = true,
            HideAvatarOnDeath = true,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = false,
            PunchSoundOverride = "HAND",
            RenderBackArmBuild = false,
            HideAvatar = true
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
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "puncheffect"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        onAction = "PUNCH",
                        name = "march7th_punch_sprite",
                        align = "DOWN_CENTER",
                        off = { -32, 0 }
                    }, {
                        t = "SpriteRender",
                        onAction = "FALL",
                        name = "march7th_fall_sprite",
                        align = "DOWN_CENTER",
                        off = { -16, 0 }
                    }, {
                        t = "SpriteRender",
                        onAction = "IDLE|WALK|JUMP",
                        name = "march7th",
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
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 12, 16 }
        }
    }
};