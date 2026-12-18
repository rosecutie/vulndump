-- Decompiled with Potassium's decompiler.

return {
    ["maverickarmor.xml"] = {
        sp = {
            s_Projectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 12
            },
            s_ProjectileHit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 12
            },
            s_Shirt = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 4
            },
            s_ShirtGlow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 4
            },
            s_ShirtPunch = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 4
            },
            s_Transform = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 9
            },
            s_flash = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 9
            },
            s_shard = {
                s = "particles7.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 14
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "a_ShirtGlow",
                sprite = "s_ShirtGlow",
                time = 2000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Projectile",
                sprite = "s_Projectile",
                time = 400,
                frames = { { 19, 12 }, { 18, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_AirPunch",
                sprite = "s_Transform",
                time = 400,
                loop = true,
                onState = "Main.AirPunch",
                frames = { { 4, 10 }, { 5, 10 }, { 6, 10 }, { 7, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_LandIdle",
                sprite = "s_Transform",
                time = 1600,
                loop = true,
                onState = "Main.LandIdle",
                frames = { { 0, 9 }, { 1, 9 }, { 2, 9 }, { 3, 9 }, { 4, 9 }, { 5, 9 }, { 6, 9 }, { 7, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_LandMove",
                sprite = "s_Transform",
                time = 600,
                loop = true,
                onState = "Main.LandMove",
                frames = { { 8, 9 }, { 9, 9 }, { 10, 9 }, { 11, 9 }, { 12, 9 }, { 13, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_LandPunch",
                sprite = "s_Transform",
                time = 100,
                loop = true,
                onState = "Main.LandPunch",
                frames = { { 14, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_ToAir",
                sprite = "s_Transform",
                time = 600,
                onState = "Main.TransformToAir",
                frames = { { 10, 10 }, { 9, 10 }, { 8, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_Air",
                sprite = "s_Transform",
                time = 400,
                loop = true,
                onState = "Main.Air|Main.AirUp",
                frames = { { 0, 10 }, { 1, 10 }, { 2, 10 }, { 3, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_ToGround",
                sprite = "s_Transform",
                time = 600,
                onState = "Main.TransformToLand",
                frames = { { 8, 10 }, { 9, 10 }, { 11, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shards",
                sprite = "s_shard",
                time = 200,
                frames = { { 10, 14 }, { 11, 14 } }
            }
        },
        sm = {
            {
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
            },
            {
                name = "IsTransformed",
                states = { "No", "Yes", "Changing" },
                tr = { {
                        from = "Changing",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Changing",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "Changing",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Changing",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    } }
            },
            {
                name = "Main",
                states = { "LandIdle", "LandMove", "TransformToAir", "Air", "AirUp", "TransformToLand", "LandPunch", "AirPunch" },
                tr = {
                    {
                        from = "LandIdle|LandPunch|TransformToLand",
                        to = "LandMove",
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
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "LandMove|LandPunch|TransformToLand",
                        to = "LandIdle",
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
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "LandIdle|LandMove|AirPunch|TransformToLand",
                        to = "LandPunch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "AirTimer"
                                } }
                        }
                    },
                    {
                        from = "LandIdle|LandMove",
                        to = "TransformToAir",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    },
                    {
                        from = "TransformToAir|AirPunch|AirUp",
                        to = "Air",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "AirTimer"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    },
                    {
                        from = "Air",
                        to = "AirUp",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    },
                    {
                        from = "Air|AirUp",
                        to = "TransformToLand",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "AirTimer"
                                } }
                        }
                    },
                    {
                        from = "Air|AirUp|LandPunch",
                        to = "AirPunch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "AirTimer"
                                } }
                        }
                    }
                }
            }
        },
        var = {
            DeltaTime = 0,
            AirTimer = 5,
            projectileOffset = { 0, -16 }
        },
        ps = {
            ps_Projectile1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            src = "projectileOffset"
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
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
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
                            v = 0
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Projectile"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 8, 0 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Select",
                            n = "finalAlpha",
                            vals = { 1.4, 1, 1.4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "initialAngle",
                            offset = "targetPosOffset"
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "finalAngle",
                            offset = "targetPosOffset"
                        }, {
                            k = "Select",
                            n = "initialAngle",
                            vals = { 45, 0, -45 }
                        }, {
                            k = "Select",
                            n = "finalAngle",
                            vals = { -45, 0, 45 }
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_Projectile2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            src = "projectileOffset"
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
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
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
                            v = 0
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Projectile"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -8, 0 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Select",
                            n = "finalAlpha",
                            vals = { 1, 1.4, 1.4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "initialAngle",
                            offset = "targetPosOffset"
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "finalAngle",
                            offset = "targetPosOffset"
                        }, {
                            k = "Select",
                            n = "initialAngle",
                            vals = { 0, -45, 45 }
                        }, {
                            k = "Select",
                            n = "finalAngle",
                            vals = { 0, 45, -45 }
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_ProjectileHit = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_ProjectileHit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0, 0 } }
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
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -720, 720 }
                        } }
                }
            },
            ps_flash = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Changing",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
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
                            v = "s_flash"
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
                            kf = { { 0, 1, 1 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_flashShards = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Changing",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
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
                            v = 16
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_shard"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.8, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 120,
                            rMax = 170,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "Group",
                        onState = "IsTransformed.Yes",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_PLAYER_SHADOW"
                                        } }
                                }
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Main.TransformToAir|Main.AirUp",
                                lhs = "AirTimer",
                                rhs = "5",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Main.Air",
                                lhs = "AirTimer",
                                rhs = "DeltaTime",
                                op = "Substract"
                            } }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "Group",
                        onState = "IsTransformed.Yes",
                        acts = { {
                                t = "ArithmethicOperation",
                                onState = "Main.LandPunch",
                                lhs = "projectileOffset",
                                rhs = "8,-26",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Main.AirPunch",
                                lhs = "projectileOffset",
                                rhs = "8,-24",
                                op = "Set"
                            } }
                    }, {
                        t = "Group",
                        onState = "IsTransformed.No",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "projectileOffset",
                                rhs = "8,-18",
                                op = "Set"
                            } }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_Projectile2"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_Projectile1"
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
                            armAngle = 60
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -60
                        }
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "Translate",
                        v = { 0, -8, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Transform",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            RenderShirt = {
                acts = { {
                        t = "Group",
                        onState = "Punch.No",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_Shirt",
                                align = "DOWN_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                name = "s_ShirtGlow",
                                align = "DOWN_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    }, {
                        t = "Group",
                        onState = "Punch.Yes",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_ShirtPunch",
                                align = "DOWN_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    } }
            }
        }
    },
    ["me11essnowshine.xml"] = {
        sp = {
            s_chest = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 3
            },
            s_glow = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 3
            },
            s_snowflake = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 11
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 11
            },
            s_flash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 11
            },
            s_outline = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 3
            },
            s_death = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                time = 300,
                loop = true,
                frames = { { 24, 11 }, { 25, 11 } }
            }, {
                t = "CurveAnimationFloat",
                name = "snowflake_angle_rotation",
                time = 4000,
                loop = true,
                auto = true,
                curves = { {
                        name = "snowflake_angle",
                        kf = { { 0, 0 }, { 1, 360 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_death",
                sprite = "s_death",
                time = 1200,
                frames = { { 15, 2 }, { 8, 2 }, { 9, 2 }, { 10, 2 }, { 11, 2 }, { 12, 2 }, { 13, 2 }, { 14, 2 }, { 15, 2 }, { 14, 2 }, { 15, 2 }, { 14, 2 } }
            } },
        sm = { {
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
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            IncludeAllActions = true,
            HideAvatarOnDeath = true,
            HideAngelOnDeath = true
        },
        var = {
            snowflake_angle = 0
        },
        ps = {
            ps_snowflake = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = 5000,
                            hAmplitude = 18,
                            hTimeOffset = 0,
                            vAmplitude = 10,
                            vOrbitPeriod = 5000,
                            vTimeOffset = 0,
                            minScale = 0.4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_snowflake"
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
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "snowflake_angle"
                        } }
                }
            },
            ps_trail = {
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
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = 5000,
                            hAmplitude = 18,
                            hTimeOffset = 0,
                            vAmplitude = 10,
                            vOrbitPeriod = 5000,
                            vTimeOffset = 0,
                            minScale = 0.4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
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
                            v = { 0.6, 0.6 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.1,
                            max = 0.3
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
            },
            ps_snowflake1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = 5000,
                            hAmplitude = 18,
                            hTimeOffset = 2500,
                            vAmplitude = 10,
                            vOrbitPeriod = 5000,
                            vTimeOffset = 2500,
                            minScale = 0.4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_snowflake"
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
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "snowflake_angle"
                        } }
                }
            },
            ps_trail1 = {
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
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = 5000,
                            hAmplitude = 18,
                            hTimeOffset = 2500,
                            vAmplitude = 10,
                            vOrbitPeriod = 5000,
                            vTimeOffset = 2500,
                            minScale = 0.4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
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
                            v = { 0.6, 0.6 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.1,
                            max = 0.3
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
            },
            ps_flash = {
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
                            v = "s_flash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.4, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 2, 2 }, { 1, 2.5, 2.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            ps_flashOutline = {
                renderStage = "RenderChestItem",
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
                            v = "s_outline"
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
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.4, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_deathSplash = {
                updateStage = "OnKilled",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.3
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
                            n = "useCharacterPos",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_death"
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
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.2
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
                        onState = "IsDying.False",
                        name = "ps_snowflake"
                    }, {
                        t = "ParticleSystemRender",
                        onState = "IsDying.False",
                        name = "ps_trail"
                    }, {
                        t = "ParticleSystemRender",
                        onState = "IsDying.False",
                        name = "ps_snowflake1"
                    }, {
                        t = "ParticleSystemRender",
                        onState = "IsDying.False",
                        name = "ps_trail1"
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
                        onState = "IsDying.False",
                        name = "ps_trail"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IsDying.False",
                        name = "ps_snowflake"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IsDying.False",
                        name = "ps_trail1"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IsDying.False",
                        name = "ps_snowflake1"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IsDying.False",
                        onAction = "JUMPDOUBLE",
                        name = "ps_flash"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IsDying.False",
                        onAction = "JUMPDOUBLE",
                        name = "ps_flashOutline"
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_chest",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "IsDying.False",
                        name = "s_glow",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 }
                    } }
            }
        }
    },
    ["mechasaurusrex.xml"] = {
        sp = {
            s_goggles = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 29
            },
            s_gun = {
                s = "p_mechasaurus_rex.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 1
            },
            s_muzzleFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 2
            },
            s_pet = {
                s = "p_mechasaurus_rex.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 2
            },
            s_target = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_gun",
                sprite = "s_gun",
                time = 300,
                loop = true,
                onState = "Pet.Punch",
                frames = { { 2, 1 }, { 3, 1 }, { 4, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_petFall",
                sprite = "s_pet",
                time = 100,
                onState = "Pet.Down",
                frames = { { 7, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_petIdle",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_petJump",
                sprite = "s_pet",
                time = 100,
                onState = "Pet.Up",
                frames = { { 6, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_petMove",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.Horizontal",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_petPunch",
                sprite = "s_pet",
                time = 100,
                onState = "Pet.Punch",
                frames = { { 1, 1 } }
            } },
        sm = {
            {
                name = "Pet",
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
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "pet.facingLeft"
                                } }
                        }
                    }, {
                        from = "Left",
                        to = "Right",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "pet.facingLeft"
                                } }
                        }
                    } }
            }
        },
        opt = {
            NeedRenderPet = true,
            PlayDefaultPunchAudio = true,
            DefaultPunchSound = "audio/machinegun.wav",
            PetUpdatesFacing = true
        },
        var = {
            ["target.angle"] = 0,
            ["target.origin.offset"] = { -16, -12, 0 },
            t0 = { -12, -12, 0 },
            t1 = { -4, 0, 0 }
        },
        ps = {
            ps_muzzleFlash = {
                updateState = "Pet.Punch",
                renderStage = "RenderPet",
                em = {
                    att = "contextRotation",
                    p = { {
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
                            v = "s_muzzleFlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 0.7 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        } }
                }
            },
            ps_punch = {
                updateState = "Pet.Punch",
                renderStage = "RenderPet",
                em = {
                    att = "contextRotation",
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        }, {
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
                            v = "s_punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_target = {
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
                            v = "s_target"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -720, 720 }
                        } }
                }
            }
        },
        rr = {
            RenderHat = {
                acts = { {
                        t = "Translate",
                        v = { 0, -16, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_goggles",
                        align = "DOWN_CENTER"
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
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 20
                        }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pet",
                        align = "DOWN_CENTER"
                    }, {
                        t = "Group",
                        onState = "Pet.Punch",
                        acts = { {
                                t = "Translate",
                                v = { -10, -13, 0 }
                            }, {
                                t = "Translate",
                                onState = "Facing.Left",
                                v = { 4, 2, 0 }
                            }, {
                                t = "Rotate",
                                v = "target.angle",
                                force = true
                            }, {
                                t = "Group",
                                onState = "Facing.Right",
                                acts = { {
                                        t = "SpriteRender",
                                        name = "s_gun",
                                        align = "LEFT_CENTER"
                                    }, {
                                        t = "Translate",
                                        v = { 12, 2, 0 }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        name = "ps_muzzleFlash"
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        name = "ps_punch"
                                    } }
                            }, {
                                t = "Group",
                                onState = "Facing.Left",
                                acts = { {
                                        t = "SpriteRender",
                                        name = "s_gun",
                                        align = "LEFT_CENTER",
                                        flip = { 1, 0 }
                                    }, {
                                        t = "Translate",
                                        v = { -17, 2, 0 }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        name = "ps_muzzleFlash"
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        name = "ps_punch"
                                    } }
                            } }
                    } }
            }
        }
    },
    ["mechasharkjira.xml"] = {
        sp = {
            foot1_sprite = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64
            },
            foot2_sprite = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64
            },
            trail_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            punch_laser_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 17
            },
            plasma_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 17
            },
            break_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            Hit_fx_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "plasma_anim",
                sprite = "plasma_sprite",
                time = 500,
                loop = true,
                onState = "playerState.Punch",
                curves = { {
                        name = "scale",
                        kf = { { 0, 0.1, 0.75 }, { 0.5, 0.75, 0.5 }, { 1, 1.25, 0.75 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_idle_anim",
                sprite = "foot1_sprite",
                time = 1500,
                loop = true,
                onState = "playerState.Idle",
                frames = { { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 4, 6 }, { 5, 6 }, { 6, 6 }, { 7, 6 }, { 8, 6 }, { 9, 6 }, { 10, 6 }, { 11, 6 }, { 12, 6 }, { 13, 6 }, { 14, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_idle_anim",
                sprite = "foot2_sprite",
                time = 1500,
                loop = true,
                onState = "playerState.Idle",
                frames = { { 0, 7 }, { 1, 7 }, { 2, 7 }, { 3, 7 }, { 4, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 }, { 8, 7 }, { 9, 7 }, { 10, 7 }, { 11, 7 }, { 12, 7 }, { 13, 7 }, { 14, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_move_anim",
                sprite = "foot1_sprite",
                time = 1500,
                loop = true,
                onState = "playerState.Move",
                frames = { { 0, 8 }, { 1, 8 }, { 2, 8 }, { 3, 8 }, { 4, 8 }, { 5, 8 }, { 6, 8 }, { 7, 8 }, { 8, 8 }, { 9, 8 }, { 10, 8 }, { 11, 8 }, { 12, 8 }, { 13, 8 }, { 14, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_move_anim",
                sprite = "foot2_sprite",
                time = 1500,
                loop = true,
                onState = "playerState.Move",
                frames = { { 0, 9 }, { 1, 9 }, { 2, 9 }, { 3, 9 }, { 4, 9 }, { 5, 9 }, { 6, 9 }, { 7, 9 }, { 8, 9 }, { 9, 9 }, { 10, 9 }, { 11, 9 }, { 12, 9 }, { 13, 9 }, { 14, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_punch_anim",
                sprite = "foot1_sprite",
                time = 400,
                loop = true,
                onState = "playerState.Punch",
                frames = { { 0, 10 }, { 1, 10 }, { 2, 10 }, { 3, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_punch_anim",
                sprite = "foot2_sprite",
                time = 400,
                loop = true,
                onState = "playerState.Punch",
                frames = { { 0, 11 }, { 1, 11 }, { 2, 11 }, { 3, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "trail_Sprites",
                sprite = "trail_sprite",
                auto = false,
                frames = { { 26, 17 }, { 27, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_laser_Sprites",
                sprite = "punch_laser_sprite",
                time = 200,
                loop = true,
                auto = false,
                onState = "playerState.Punch",
                frames = { { 23, 17 }, { 24, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "hit_fx_Sprites",
                sprite = "Hit_fx_Sprite",
                auto = false,
                frames = { { 14, 4 }, { 15, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "break_fx",
                sprite = "break_sprite",
                time = 500,
                auto = false,
                frames = { { 9, 17 }, { 10, 17 }, { 11, 17 }, { 12, 17 }, { 13, 17 }, { 14, 17 }, { 15, 17 }, { 16, 17 }, { 17, 17 }, { 18, 17 } }
            }
        },
        sm = { {
                name = "playerState",
                states = { "Idle", "Move", "Punch" },
                tr = { {
                        from = "Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Move|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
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
            }, {
                name = "trailParticleState",
                states = { "Idle", "Move" },
                tr = { {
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
                    }, {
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
                    } }
            } },
        opt = {
            PunchSoundOverride = "SHOES",
            PlayDefaultPunchAudio = false,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsSurfboard = true,
            IsVehicle = true,
            IsRidingBird = true,
            ClothingOffsetFromShoes = -28,
            UserNameOffset = 32,
            ShouldHover = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            AllowChangePunchType = true
        },
        ps = {
            trail_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 10
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -28, -20 }
                        }, {
                            k = "Select",
                            n = "rgbTint",
                            vals = { "", { 1, 1, 1 }, { 0, 1, 0 } }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trail_sprite"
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
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 2, 2 } }
                        } }
                }
            },
            hit_particle = {
                em = {
                    p = { {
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
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "Hit_fx_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -75,
                            max = 75
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 0.5, 1.25, 1.25 }, { 1, 1.25, 1.25 } }
                        } }
                }
            },
            break_particle = {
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
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "break_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 2, 2 }
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "foot1_sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { -3, -4 }
                    }, {
                        t = "SpriteRender",
                        name = "foot2_sprite",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { -3, -4 }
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
                        onState = "trailParticleState.Move",
                        name = "trail_particle"
                    }, {
                        t = "SpriteRender",
                        onState = "playerState.Punch",
                        name = "plasma_sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        stretch = true,
                        off = { 30, 4 },
                        flip = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "playerState.Punch",
                        name = "punch_laser_sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        stretch = true,
                        off = { 30, 4 },
                        flip = { 1, 0 }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "trail_particle"
                    } }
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
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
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
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "break_particle"
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 22, 17 }
        }
    },
    ["merrowstail.xml"] = {
        sp = {
            item_sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 12
            },
            aura_sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 15
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "equip_anim",
                sprite = "item_sprite",
                time = 800,
                loop = true,
                onAction = "IDLE",
                frames = { { 8, 12 }, { 9, 12 }, { 10, 12 }, { 11, 12 }, { 12, 12 }, { 13, 12 }, { 14, 12 }, { 15, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "punch_anim",
                sprite = "item_sprite",
                time = 400,
                loop = true,
                onAction = "PUNCH",
                frames = { { 8, 12 }, { 9, 12 }, { 10, 12 }, { 11, 12 }, { 12, 12 }, { 13, 12 }, { 14, 12 }, { 15, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "move_anim",
                sprite = "item_sprite",
                time = 400,
                loop = true,
                onAction = "WALK|JUMP|FALL",
                frames = { { 11, 11 }, { 12, 11 }, { 13, 11 }, { 14, 11 } }
            }, {
                t = "SpriteAnimation",
                name = "aura_anim",
                sprite = "aura_sprite",
                time = 800,
                loop = true,
                onAction = "PUNCH",
                frames = { { 8, 15 }, { 9, 15 }, { 10, 15 }, { 11, 15 }, { 12, 15 }, { 13, 15 }, { 14, 15 }, { 15, 15 } }
            } },
        opt = {
            PunchSoundOverride = "SHOES",
            PlayDefaultPunchAudio = false,
            IsToRenderPants = false,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsSurfboard = true,
            ClothingOffsetFromShoes = -7,
            ShouldHover = true,
            UserNameOffset = 8
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_sprite",
                        tint = "PANTS",
                        off = { 0, -9 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "JUMP_UP"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 120,
                            pulseArmScale = 5,
                            pulseArmRate = 250
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -120,
                            pulseArmScale = 5,
                            pulseArmRate = 250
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
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onAction = "PUNCH",
                        name = "aura_sprite",
                        off = { 0, -20 }
                    } }
            },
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
                        onAction = "IDLE",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 45
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "IDLE",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 310
                        }
                    } }
            }
        }
    },
    ["mightyeagle.xml"] = {
        sp = {
            s_Glove = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 22
            },
            s_Pet = {
                s = "p_leag.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_PetPunch = {
                s = "p_leag.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PetIdle",
                sprite = "s_Pet",
                time = 600,
                loop = true,
                onState = "Pet.Idle",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PetMoving",
                sprite = "s_Pet",
                time = 600,
                loop = true,
                onState = "Pet.Moving",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PetPunch",
                sprite = "s_PetPunch",
                time = 600,
                loop = true,
                onState = "Player.Punch",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 } }
            } },
        sm = {
            {
                name = "Pet",
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.length",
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
                                    n = "pet.velocity.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            },
            {
                name = "Player",
                states = { "Idle", "Sleep", "Punch", "Dance", "Move" },
                tr = { {
                        from = "Idle|Punch|Dance|Move",
                        to = "Sleep",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "SLEEP"
                                } }
                        }
                    }, {
                        from = "Punch|Sleep|Dance|Move",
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
                        from = "Idle|Sleep|Dance|Move",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Idle|Sleep|Punch|Move",
                        to = "Dance",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DANCE"
                                } }
                        }
                    }, {
                        from = "Idle|Sleep|Punch|Dance",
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
        opt = {
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            IgnorePunchTypeCheck = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true,
            PetOffsetDuplication = { -20, 0 }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Glove",
                        rotOff = true,
                        off = { 0, 16 },
                        flip = { 0, 0 },
                        rotPt = { 0, 1 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Player.Idle|Player.Sleep|Player.Dance|Player.Move",
                        name = "s_Pet",
                        off = { 0, -6 }
                    }, {
                        t = "SpriteRender",
                        onState = "Player.Punch",
                        name = "s_PetPunch",
                        off = { 0, -6 }
                    } }
            },
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Player.Idle",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 90
                        }
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetFlySit",
                        sets = {
                            ["PetFlySit.speed"] = 100,
                            ["PetFlySit.offset"] = { -12, -14 },
                            ["PetFlySit.flyTime"] = 2
                        }
                    } }
            }
        }
    },
    ["missiletoadpet.xml"] = {
        sp = {
            s_medal = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 9
            },
            s_pet = {
                s = "p_missiletoad.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_missileRed = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 11
            },
            s_missileGreen = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 11
            },
            s_missileWhite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 11
            },
            s_shrapnelRed = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 11
            },
            s_shrapnelGreen = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 11
            },
            s_shrapnelWhite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 11
            },
            s_muzzleFlash = {
                s = "particles6.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 1
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Attack",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 4, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Motion.Down",
                frames = { { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_pet",
                time = 400,
                loop = true,
                onState = "Motion.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Motion.Up",
                frames = { { 2, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_pet",
                time = 600,
                loop = true,
                onState = "Motion.Horizontal",
                frames = { { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 0, 1 }, { 1, 1 } }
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
            PunchSoundOverride = "CHESTITEM",
            PlayDefaultPunchAudio = false,
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            HideParticlesOnTransform = false,
            IgnorePunchTypeCheck = false,
            PetOffsetDuplication = { -36, 0 }
        },
        ps = {
            ps_rockets = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 10, -26 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 3
                        }, {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_missileRed\"", "\"s_missileGreen\"", "\"s_missileWhite\"" }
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
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 1 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1.15,
                            angle = 30
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -12, -11 },
                            max = { 12, 11 }
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1.15,
                            angle = -30,
                            offset = "targetPosOffset"
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_shrapnel = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 7
                        } }
                },
                pt = {
                    UseParentVariantId = true,
                    p = { {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_shrapnelRed\"", "\"s_shrapnelGreen\"", "\"s_shrapnelWhite\"" }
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
                            kf = { { 0, 1, 1 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 25,
                            rMax = 50,
                            useFacing = false
                        } }
                }
            },
            ps_muzzleFlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 14, -20 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            v = "s_muzzleFlash"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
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
                            v = 0.4
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_medal",
                        align = "DOWN_CENTER",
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
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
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
                                    t = "IsTrnsformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Punch",
                        name = "ps_muzzleFlash"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Punch",
                        name = "ps_rockets"
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 20
                        }
                    } }
            }
        }
    },
    ["misthioshugo.xml"] = {
        sp = {
            s_leash = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 21
            },
            s_pet = {
                s = "p_hugo.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_transform = {
                s = "p_hugo.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_punch = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 6
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_transform",
                time = 300,
                loop = true,
                onState = "Transform.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_walk",
                sprite = "s_transform",
                time = 300,
                loop = true,
                onState = "Transform.Walk",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_transform",
                time = 100,
                loop = true,
                onState = "Transform.Jump",
                frames = { { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_transform",
                time = 100,
                loop = true,
                onState = "Transform.Fall",
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Transform.Punch",
                frames = { { 0, 1 }, { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Attack",
                sprite = "s_pet",
                time = 400,
                loop = true,
                onState = "Pet.Punch",
                frames = { { 0, 1 }, { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.Down",
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.Up",
                frames = { { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.Horizontal",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            }
        },
        sm = {
            {
                name = "Pet",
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
                name = "Transform",
                states = { "Idle", "Walk", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Walk|Fall|Punch|Jump",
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
                        from = "Idle|Fall|Punch|Jump",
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
                        from = "Idle|Walk|Fall|Punch",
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
                        from = "Jump|Idle|Walk|Punch",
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
            },
            {
                name = "IsTransformed",
                states = { "No", "Yes" },
                tr = { {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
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
                                } }
                        }
                    } }
            }
        },
        opt = {
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            PlayDefaultPunchAudio = true,
            DefaultPunchSound = "audio/chorizobark.wav",
            PetOffsetDuplication = { -32, 0 }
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
                            v = 0.2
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
                        t = "SpriteRender",
                        name = "s_leash",
                        align = "UPPER_CENTER",
                        rotPt = { 0, 1 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Pet.Punch|Transform.Punch",
                        name = "PunchParticle"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_pet",
                        align = "DOWN_CENTER",
                        off = { -16, 0 }
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 10
                        }
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_transform",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 8 }
                    } }
            }
        }
    },
    ["mixedfruitblender.xml"] = {
        sp = {
            s_fruit = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_fruit1 = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_fruit2 = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_splash = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_chunks = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_Pineapple = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 20
            },
            s_Kiwi = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 20
            },
            s_Dragonfruit = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 20
            },
            s_Watermelon = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 20
            },
            s_Papaya = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 20
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_fruit1",
                sprite = "s_fruit1",
                frames = { { 5, 20 }, { 6, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fruit2",
                sprite = "s_fruit2",
                frames = { { 3, 20 }, { 4, 20 }, { 7, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fruit",
                sprite = "s_fruit",
                frames = { { 7, 20 }, { 6, 20 }, { 5, 20 }, { 3, 20 }, { 4, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_splash",
                sprite = "s_splash",
                frames = { { 7, 21 }, { 6, 21 }, { 5, 21 }, { 3, 21 }, { 4, 21 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_chunks",
                sprite = "s_chunks",
                frames = { { 7, 22 }, { 6, 22 }, { 5, 22 }, { 3, 22 }, { 4, 22 } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Pineapple",
                sprite = "s_Pineapple",
                auto = true,
                params = { {
                        name = "pos",
                        period = 1000,
                        scale = 1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Kiwi",
                sprite = "s_Kiwi",
                auto = true,
                params = { {
                        name = "pos",
                        period = 1000,
                        scale = 1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Dragonfruit",
                sprite = "s_Dragonfruit",
                auto = true,
                params = { {
                        name = "pos",
                        period = 1000,
                        scale = -1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Watermelon",
                sprite = "s_Watermelon",
                auto = true,
                params = { {
                        name = "pos",
                        period = 1000,
                        scale = -1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Papaya",
                sprite = "s_Papaya",
                auto = true,
                params = { {
                        name = "pos",
                        period = 1000,
                        scale = 1
                    } }
            }
        },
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
            IsToRenderParticlesWhenShrunken = true,
            IgnoreDefaultDestroyedTileEffect = true
        },
        ps = {
            Arc1 = {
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
                            v = 1
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_fruit1"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitStart",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.2, 0.2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 6
                        }, {
                            k = "Set",
                            n = "orbitPeriod",
                            v = 6
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 180
                        }, {
                            k = "Set",
                            n = "applyOrbit",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbit",
                            v = { -24, 3 }
                        }, {
                            k = "Set",
                            n = "orbitScaleVariation",
                            v = 0.08
                        }, {
                            k = "Set",
                            n = "orbitSkew",
                            v = -3
                        } }
                }
            },
            Arc2 = {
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
                            v = 1
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_fruit2"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitStart",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.2, 0.2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 6
                        }, {
                            k = "Set",
                            n = "orbitPeriod",
                            v = 6
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 180
                        }, {
                            k = "Set",
                            n = "applyOrbit",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbit",
                            v = { -24, 3 }
                        }, {
                            k = "Set",
                            n = "orbitScaleVariation",
                            v = 0.08
                        }, {
                            k = "Set",
                            n = "orbitSkew",
                            v = 3
                        } }
                }
            },
            Chunks = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 20
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_chunks"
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 40,
                            rMax = 100,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 30 }
                        } }
                }
            },
            Punch = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Punch",
                secondary = "Splash",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 10, -12 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.015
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
                            v = 5
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_fruit"
                        }, {
                            k = "Select",
                            n = "targetPosOffset",
                            vals = { { -10, 10 }, { 10, 10 }, { 0, 0 }, { -10, -10 }, { 10, -10 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.25, 0.25 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        } }
                }
            },
            Splash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 10, -12 }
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
                            n = "delayTimer",
                            v = 0.5
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_splash"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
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
                            kf = { { 0, 0.25, 0.25 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "gravityVector",
                            min = { 0, 15 },
                            max = { 0, 25 }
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
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        onAction = "PUNCH",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 500
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 1, -360 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        onAction = "PUNCH",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 500
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, -180 }, { 1, -540 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "JUMP_DOWN"
                        }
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
                        t = "SpriteRender",
                        name = "s_Watermelon",
                        off = { -18, -24 },
                        scale = { 0.2, 0.2 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Dragonfruit",
                        off = { -6, -20 },
                        scale = { 0.25, 0.25 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Watermelon",
                        off = { 3, -14 },
                        scale = { 0.25, 0.25 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Dragonfruit",
                        off = { 15, -10 },
                        scale = { 0.25, 0.25 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Watermelon",
                        off = { 24, -6 },
                        scale = { 0.2, 0.2 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Pineapple",
                        off = { -18, -8 },
                        scale = { 0.2, 0.2 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Papaya",
                        off = { -6, -11 },
                        scale = { 0.25, 0.25 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Kiwi",
                        off = { 5, -14 },
                        scale = { 0.25, 0.25 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Pineapple",
                        off = { 15, -18 },
                        scale = { 0.25, 0.25 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Papaya",
                        off = { 24, -24 },
                        scale = { 0.2, 0.2 }
                    } }
            }
        }
    },
    ["mixedfruitwings.xml"] = {
        sp = {
            s_Wing = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 9
            },
            s_strap = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 28
            },
            double_jump_particle_Sprite = {
                s = "particles10.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "double_jump_particle_Sprite_frames",
                sprite = "double_jump_particle_Sprite",
                time = 100,
                loop = false,
                auto = false,
                frames = { { 6, 25 }, { 6, 23 }, { 6, 26 }, { 6, 27 }, { 6, 24 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_idle",
                sprite = "s_Wing",
                time = 100,
                loop = true,
                onState = "Action.Idle",
                frames = { { 8, 9 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_jump",
                sprite = "s_Wing",
                time = 200,
                loop = true,
                onState = "Action.JumpStraight|Action.FallStraight",
                frames = { { 9, 9 }, { 10, 9 }, { 11, 9 }, { 12, 9 } }
            } },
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
            }, {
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
        opt = {
            ShouldHover = true
        },
        ps = {
            double_jump_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 4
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
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "double_jump_particle_Sprite"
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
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
                            rMin = 200,
                            rMax = 250,
                            useFacing = false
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
            RenderFrontpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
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
                        name = "s_Wing",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -13.6 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "double_jump_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "double_jump_particle"
                    } }
            }
        }
    },
    ["mobilesuitwings.xml"] = {
        sp = {
            item_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 12
            },
            thruster_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 12
            },
            sparkle_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 12
            },
            jump_trail_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 12
            },
            jump_sparkle_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 12
            },
            jump_heart_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 12
            }
        },
        opt = {
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true
        },
        ps = {
            thrusterLeft = {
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
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -18, -2 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "thruster_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        } }
                }
            },
            thrusterRight = {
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
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 18, -2 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "thruster_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        } }
                }
            },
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
                            v = { -18, -3 }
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
                            v = { 18, -3 }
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
                            v = { -18, 8 }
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
                            v = { 18, 8 }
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
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -32 }
                    }, {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 0, -32 },
                        flip = { 1, 0 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH",
                        name = "thrusterLeft"
                    }, {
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
                        name = "thrusterRight"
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
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "thrusterLeft"
                    }, {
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
                        name = "thrusterRight"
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
                    } }
            }
        }
    },
    ["moongreatsword.xml"] = {
        sp = {
            s_mist = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 28
            },
            s_snowflakes = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 28
            },
            s_snowflakesHit = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 28
            },
            s_sword = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 3,
                fy = 5
            },
            s_swordGlow = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 4,
                fy = 5
            },
            s_punchCurve = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 9
            },
            s_punchStraight = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 28
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_glow",
                sprite = "s_swordGlow",
                time = 3000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_snowflakes",
                sprite = "s_snowflakes",
                frames = { { 13, 28 }, { 14, 28 }, { 15, 28 } }
            }, {
                t = "SpriteAnimation",
                name = "a_snowflakesHit",
                sprite = "s_snowflakesHit",
                frames = { { 13, 28 }, { 14, 28 }, { 15, 28 } }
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
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            DefaultRenderMannequinHandItem = false,
            RenderBackArmBuild = false,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            UserNameOffset = 15,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true
        },
        ps = {
            ps_swordMist = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.False",
                renderStage = "RenderBackHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -24, -38 },
                            max = { -6, -34 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.28,
                            max = 0.56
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
                            v = "s_mist"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.4,
                            max = 0.8
                        } }
                }
            },
            ps_hitSparkles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_snowflakesHit"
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Random",
                            n = "offset",
                            min = 0,
                            max = 16
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 45,
                            aMax = 315,
                            rMin = 40,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            },
            ps_breakSparkles = {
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
                            v = "s_snowflakesHit"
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Random",
                            n = "offset",
                            min = 0,
                            max = 16
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 40,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            },
            ps_breakMist = {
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
                            v = 24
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
                            v = "s_mist"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -30, -20 },
                            max = { 30, 20 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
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
                            rMax = 50,
                            useFacing = false
                        } }
                }
            },
            ps_frontHandMist = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 8 }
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
                            v = "s_mist"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 3
                        } }
                }
            },
            ps_frontHandSnow = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 8 }
                        }, {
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
                            n = "sprite",
                            v = "s_snowflakes"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -2 },
                            max = { 4, 2 }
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
                            kf = { { 0, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.35,
                            max = 0.75
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -30 },
                            max = { 0, -20 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_backHandSnow = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.False",
                renderStage = "RenderBackHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -24, -42 },
                            max = { 4, -32 }
                        }, {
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
                            n = "sprite",
                            v = "s_snowflakes"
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
                            kf = { { 0, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.35,
                            max = 0.75
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -30 },
                            max = { 0, -20 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_punchCurved = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "s_punchCurve"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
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
                            k = "Set",
                            n = "initialScale",
                            v = { 2, 2 }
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
            ps_punchStraight = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "s_punchStraight"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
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
                            k = "Set",
                            n = "initialScale",
                            v = { 1.25, 1.25 }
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
                        onState = "Punch.False",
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
                        name = "s_sword",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 13, 2 },
                        flip = { 0, 1 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_swordGlow",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 13, 2 },
                        flip = { 0, 1 },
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
                            armAngle = 1200,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 700
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 215 }, { 0.3, 360 }, { 0.8, 360 }, { 0.81, 215 }, { 1, 215 } }
                            } }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitSparkles"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_breakSparkles"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_breakMist"
                    } }
            }
        },
        ts = {
            RenderObjectName = "MoonGreatswordTileStamp",
            RenderDefaultCracks = true
        }
    },
    ["motormerah.xml"] = {
        sp = {
            mavuika = {
                s = "motormerah.png",
                w = 170,
                h = 124
            },
            p_effect = {
                s = "pmavuika.png",
                w = 96,
                h = 96,
                fx = 0,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "mavuika_idle",
                sprite = "mavuika",
                time = 8500,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 0, 3 }, { 5, 2 }, { 4, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 0, 3 }, { 0, 3 }, { 5, 2 }, { 4, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 0, 3 }, { 0, 3 }, { 5, 2 }, { 4, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 0, 3 }, { 5, 2 }, { 4, 2 }, { 3, 2 }, { 2, 2 }, { 1, 2 }, { 0, 2 }, { 5, 1 }, { 4, 1 }, { 3, 1 }, { 2, 1 }, { 1, 1 }, { 0, 1 }, { 5, 0 }, { 4, 0 }, { 3, 0 }, { 2, 0 }, { 1, 0 }, { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "mavuika_walk",
                sprite = "mavuika",
                time = 7000,
                loop = true,
                onState = "Motion.Move",
                frames = { { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 0, 4 }, { 5, 3 }, { 0, 4 }, { 5, 3 }, { 0, 4 }, { 5, 3 }, { 0, 4 }, { 5, 3 }, { 0, 4 }, { 5, 3 }, { 0, 4 }, { 5, 3 }, { 0, 4 }, { 5, 3 }, { 0, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "mavuika_jump",
                sprite = "mavuika",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 1, 4 }, { 2, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "mavuika_fall",
                sprite = "mavuika",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 3, 4 }, { 4, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "mavuika_punch",
                sprite = "mavuika",
                time = 500,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 5, 4 }, { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 } }
            }
        },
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
            UserNameOffset = 58,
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
                        name = "mavuika",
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
    ["muniscaspiro.xml"] = {
        sp = {
            s_whiteFoot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 26
            },
            s_whiteFoot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 27
            },
            s_blackFoot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 26
            },
            s_blackFoot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 27
            },
            s_death = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 1
            },
            s_backLayer = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            },
            s_frontLayer = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_pet1 = {
                s = "p_mcaspiro1.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 0
            },
            s_pet2 = {
                s = "p_mcaspiro2.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_backLayer",
                sprite = "s_backLayer",
                time = 2000,
                loop = true,
                auto = true,
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 }, { 7, 2 }, { 8, 2 }, { 9, 2 }, { 10, 2 }, { 11, 2 }, { 12, 2 }, { 13, 2 }, { 14, 2 }, { 15, 2 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer",
                sprite = "s_frontLayer",
                time = 2000,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 8, 0 }, { 9, 0 }, { 10, 0 }, { 11, 0 }, { 12, 0 }, { 13, 0 }, { 14, 0 }, { 15, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet1_move",
                sprite = "s_pet1",
                time = 300,
                loop = true,
                onState = "PetMotion.Horizontal",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet1_up",
                sprite = "s_pet1",
                time = 300,
                loop = true,
                onState = "PetMotion.Up",
                frames = { { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet1_down",
                sprite = "s_pet1",
                time = 300,
                loop = true,
                onState = "PetMotion.Down",
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet1_idle",
                sprite = "s_pet1",
                time = 300,
                loop = true,
                onState = "PetMotion.None",
                frames = { { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet2_move",
                sprite = "s_pet2",
                time = 300,
                loop = true,
                onState = "PetMotion.Horizontal",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet2_up",
                sprite = "s_pet2",
                time = 300,
                loop = true,
                onState = "PetMotion.Up",
                frames = { { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet2_down",
                sprite = "s_pet2",
                time = 300,
                loop = true,
                onState = "PetMotion.Down",
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet2_idle",
                sprite = "s_pet2",
                time = 300,
                loop = true,
                onState = "PetMotion.None",
                frames = { { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_death",
                sprite = "s_death",
                time = 800,
                loop = false,
                onState = "PlayerDead.Yes",
                frames = { { 15, 1 }, { 8, 1 }, { 9, 1 }, { 10, 1 }, { 11, 1 }, { 12, 1 }, { 13, 1 }, { 14, 1 } }
            }
        },
        sm = {
            {
                name = "PlayerMoving",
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
            },
            {
                name = "DrawRealPet",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 32,
                                    n = "distanceToPet",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.length",
                                    op = "Less",
                                    abs = true
                                }, {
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
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 32,
                                    n = "distanceToPet",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            },
            {
                name = "PetMotion",
                states = { "None", "Pre", "Up", "Down", "Horizontal" },
                tr = {
                    {
                        from = "Pre|Horizontal|Up|Down",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "DIE"
                                } }
                        }
                    },
                    {
                        from = "None",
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
                                    v = "DIE",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "None",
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
                                    v = "DIE",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "None",
                        to = "Pre",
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
                                    v = "DIE",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Pre",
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
                                    v = "DIE",
                                    op = "NotEqual"
                                } }
                        }
                    }
                }
            },
            {
                name = "Shoes",
                states = { "White", "Black" },
                tr = { {
                        from = "White",
                        to = "Black",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "BLACK_SHOES"
                                } }
                        }
                    }, {
                        from = "Black",
                        to = "White",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "BLACK_SHOES",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            },
            {
                name = "PlayerDead",
                states = { "No", "Yes" },
                tr = { {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    } }
            }
        },
        opt = {
            NeedRenderPet = true,
            RenderShoesWithMermaidTail = false,
            UsePetForceFaceTime = false,
            HideAvatarOnDeath = true,
            HasDeathParticles = true,
            IncludeAllActions = true,
            OnEquipTag = "BLACK_SHOES",
            PetOffsetDuplication = { -32, 0 }
        },
        var = {
            leftFootYPos = { 0, 0, 0 },
            rightFootYPos = { 0, 0, 0 }
        },
        ps = {
            p_DeathParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 26 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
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
                            v = "s_death"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "rightFootYPos"
                            }, {
                                t = "SpriteRender",
                                onState = "Shoes.White",
                                name = "s_whiteFoot2",
                                align = "DOWN_CENTER"
                            }, {
                                t = "SpriteRender",
                                onState = "Shoes.Black",
                                name = "s_blackFoot2",
                                align = "DOWN_CENTER"
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "leftFootYPos"
                            }, {
                                t = "SpriteRender",
                                onState = "Shoes.White",
                                name = "s_whiteFoot1",
                                align = "DOWN_CENTER"
                            }, {
                                t = "SpriteRender",
                                onState = "Shoes.Black",
                                name = "s_blackFoot1",
                                align = "DOWN_CENTER"
                            } }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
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
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isInPetBattle"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isBattleLeash"
                                } }
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "Group",
                        onState = "PlayerDead.No",
                        acts = { {
                                t = "Group",
                                onState = "DrawRealPet.No",
                                acts = { {
                                        t = "Translate",
                                        v = { 0, 2, 0 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_frontLayer",
                                        align = "DOWN_CENTER",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        tint = { 255, 255, 255, 255 }
                                    } }
                            } }
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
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
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isInPetBattle"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isBattleLeash"
                                } }
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "Group",
                        onState = "PlayerDead.No",
                        acts = { {
                                t = "Group",
                                onState = "DrawRealPet.No",
                                acts = { {
                                        t = "Translate",
                                        v = { 0, 2, 0 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_backLayer",
                                        align = "DOWN_CENTER",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        tint = { 255, 255, 255, 255 }
                                    } }
                            } }
                    } }
            },
            OnKilled = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "p_DeathParticle"
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "Group",
                        onState = "PlayerDead.No",
                        acts = { {
                                t = "Group",
                                onState = "DrawRealPet.Yes",
                                acts = { {
                                        t = "Translate",
                                        v = { 16, 0, 0 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_pet1",
                                        align = "DOWN_CENTER"
                                    }, {
                                        t = "Translate",
                                        v = { -24, 0, 0 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_pet2",
                                        align = "DOWN_CENTER"
                                    } }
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
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                } }
                        }
                    } }
            }
        }
    },
    ["muscleminigun.xml"] = {
        sp = {
            s_FrontArm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 20
            },
            s_Minigun = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 20
            },
            s_MuzzleFlash = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 10
            },
            s_Projectile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 26
            },
            s_ProjectileHit = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 26
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PunchGun",
                sprite = "s_Minigun",
                time = 250,
                loop = true,
                onState = "Punch.True",
                frames = { { 4, 20 }, { 5, 20 }, { 6, 20 }, { 7, 20 }, { 8, 20 } }
            }, {
                t = "SpriteAnimation",
                name = "a_NonPunchGun",
                sprite = "s_Minigun",
                time = 100,
                loop = true,
                onState = "Punch.False",
                frames = { { 4, 20 } }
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
            RenderFrontArmInfected = true
        },
        ps = {
            MuzzleFlash = {
                updateStage = "RenderHandItem",
                updateState = "Punch.True",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, 12 }
                        }, {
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
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MuzzleFlash"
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        } }
                }
            },
            Punch = {
                updateStage = "RenderHandItem",
                updateState = "Punch.True",
                secondary = "BulletHit",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 18, 8 },
                            max = { 18, 16 }
                        }, {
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
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Projectile"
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
                        } }
                }
            },
            BulletHit = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            n = "delayTimer",
                            v = 0.2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ProjectileHit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -720, 720 }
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
                        tint = "SKIN",
                        off = { 0, -1 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Minigun",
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
            RenderFrontArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Punch.True",
                        type = "PositionSinPulse",
                        sets = {
                            period = 100,
                            scale = -0.5,
                            clamp = true
                        }
                    } }
            }
        }
    },
    ["musicalmaestro.xml"] = {
        sp = {
            s_Punch = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 26
            },
            s_Turntable = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 15
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_TurntablePos1",
                sprite = "s_Turntable",
                time = 4000,
                loop = true,
                auto = true,
                curves = { {
                        name = "pos",
                        kf = { { 0, 0, 0 }, { 0.2856, 0, 1 }, { 0.7854, 0, -1 }, { 1, 0, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_Turntable",
                sprite = "s_Turntable",
                loop = true,
                onState = "Motion.Idle",
                frames = { { 6, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "a_TurntablePulse",
                sprite = "s_Turntable",
                time = 400,
                loop = true,
                onState = "Motion.Dance|Motion.Punch",
                frames = { { 6, 15 }, { 7, 15 }, { 8, 15 }, { 9, 15 } }
            } },
        sm = { {
                name = "Motion",
                states = { "Idle", "Punch", "Dance", "Sleep" },
                tr = { {
                        from = "Punch|Dance|Sleep",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsDancing",
                                    v = false
                                }, {
                                    t = "IsAction",
                                    v = "SLEEP",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Idle|Dance|Sleep",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Idle|Punch|Sleep",
                        to = "Dance",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDancing",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Idle|Punch|Dance",
                        to = "Sleep",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "SLEEP"
                                } }
                        }
                    } }
            } },
        opt = {
            IncludeAllActions = true,
            PlayDefaultPunchAudio = false
        },
        ps = {
            ps_Dance = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 4, -6 }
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
                            v = "s_Punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 30,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            },
            ps_Punch = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 4, -6 }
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
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "MusicSource",
                        onState = "Motion.Dance|Motion.Punch",
                        ItemID = "ITEM_ID_MUSICAL_MAESTRO",
                        FadeOutTimeMs = 500
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Sleep|Motion.Idle|Motion.Punch",
                        cls = "ActionUpdate",
                        sets = {
                            action = "CLEAR"
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Dance",
                        cls = "ActionUpdate",
                        sets = {
                            action = "NOD"
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Dance|Motion.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -80,
                            pulseArmScale = 10,
                            pulseArmRate = 500
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Dance|Motion.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 180,
                            pulseArmScale = 10,
                            pulseArmRate = 500
                        }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "ActionUpdate",
                        sets = {
                            action = "CLEAR"
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Dance",
                        name = "ps_Dance"
                    } }
            },
            RenderInFront = {
                val = "playerCenter",
                acts = { {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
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
                        name = "s_Turntable",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Emotion",
                        sets = {
                            emotion = "ECSTATIC"
                        }
                    } }
            }
        }
    },
    ["mythictortoisecharm.xml"] = {
        sp = {
            s_chest = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 24
            },
            s_chestGlow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 24
            },
            s_punchAura = {
                s = "particles_large9.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 15
            },
            s_punchFlash = {
                s = "particles_large9.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 15
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_chestGlow",
                sprite = "s_chestGlow",
                time = 2500,
                loop = true,
                onState = "Punch.Off",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_chestGlowPunch",
                sprite = "s_chestGlow",
                time = 2500,
                loop = true,
                onState = "Punch.Start|Punch.Update",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
            } },
        sm = { {
                name = "Punch",
                states = { "Off", "Start", "Update" },
                tr = { {
                        from = "Off",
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
                        to = "Update",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Update",
                        to = "Off",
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
            IgnorePunchTypeCheck = true
        },
        ps = {
            ps_punchAura = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.Update",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.01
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
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.2 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 0.5, 0.65, 0.65 }, { 1, 0.8, 0.8 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            ps_punchAuraBehind = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.Update",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.01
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
                            kf = { { 0, 0.2 }, { 0.5, 0.6 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 0.5, 1, 1 }, { 1, 1.2, 1.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            ps_punchFlash = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.Start",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.01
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
                            kf = { { 0, 0 }, { 0.2, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.6, 1.6 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_chest",
                        align = "DOWN_CENTER"
                    }, {
                        t = "SpriteRender",
                        name = "s_chestGlow",
                        align = "DOWN_CENTER",
                        shadow = false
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
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    } }
            }
        }
    },
    ["naga.xml"] = {
        sp = {
            naga = {
                s = "pet_drg.png",
                w = 128,
                h = 64
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "naga_mad",
                sprite = "naga",
                time = 500,
                loop = true,
                onAction = "PUNCH",
                frames = { { 1, 0 }, { 1, 1 }, { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "naga_idle",
                sprite = "naga",
                time = 500,
                loop = true,
                auto = true,
                onAction = "IDLE|JUMP|FALL|WALK",
                frames = { { 0, 0 }, { 0, 1 }, { 0, 2 } }
            } },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "naga",
                        off = { 0, -42 }
                    } }
            }
        }
    },
    ["nagarajamantle.xml"] = {
        sp = {
            s_strap = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 10
            },
            s_strapGlow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 10
            },
            s_mantle = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 7
            },
            s_cloud = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 20
            },
            s_waterDrop = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 19
            },
            s_waterSplash = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 14
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_mantle_idle",
                sprite = "s_mantle",
                time = 800,
                loop = true,
                onState = "Punch.No",
                frames = { { 7, 7 }, { 8, 7 }, { 9, 7 }, { 10, 7 }, { 11, 7 }, { 12, 7 }, { 13, 7 }, { 14, 7 } }
            }, {
                t = "SpriteAnimation",
                name = "a_mantle_punch",
                sprite = "s_mantle",
                time = 200,
                loop = true,
                onState = "Punch.Yes",
                frames = { { 13, 8 }, { 14, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_cloud",
                sprite = "s_cloud",
                time = 200,
                frames = { { 5, 20 }, { 6, 20 } }
            }, {
                t = "SpriteAnimation",
                name = "a_waterDrop",
                sprite = "s_waterDrop",
                time = 200,
                frames = { { 5, 19 }, { 6, 19 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_strapGlow",
                sprite = "s_strapGlow",
                time = 2000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 0.5, 0 }, { 1, 1 } }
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
                name = "PunchAnim",
                states = { "Off", "Start", "Continue" },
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
                        to = "Off",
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
            IgnoreDefaultDamagedTileEffect = true
        },
        var = {
            ["Punch.GetPosition"] = { 0, 0, 0 },
            ["Context.GetPosition"] = { 0, 0, 0 },
            ["Cloud.Position"] = { 0, 0 }
        },
        ps = {
            ps_cloud = {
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
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_cloud"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -1, -4 },
                            max = { 1, 4 }
                        }, {
                            k = "Set",
                            n = "worldPos",
                            src = "Cloud.Position"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 1.5,
                            max = 2
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 2,
                            max = 3
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -10, -1 },
                            max = { 10, 1 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        } }
                }
            },
            ps_rain = {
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
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_waterDrop"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -6, 12 },
                            max = { 6, 14 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.75,
                            max = 1
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 120 }
                        }, {
                            k = "Set",
                            n = "worldPos",
                            src = "Cloud.Position"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 1 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_waterSplash = {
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
                            min = 2,
                            max = 6
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_waterSplash"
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
                            kf = { { 0, 1, 1 }, { 1, 0.5, 0.5 } }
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
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        name = "s_strapGlow",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_mantle",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "ps_rain"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_cloud"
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
            },
            Update = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "Cloud.Position.x",
                        rhs = "Punch.GetPosition.x",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "Cloud.Position.y",
                        rhs = "Punch.GetPosition.y",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "Cloud.Position.y",
                        rhs = "-70",
                        op = "Add"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "PunchAnim.Continue",
                        name = "ps_cloud"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "PunchAnim.Continue",
                        name = "ps_rain"
                    } }
            }
        }
    },
    ["naginimount.xml"] = {
        sp = {
            s_back = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 1
            },
            s_front = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 1
            },
            s_cannon = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 4
            },
            s_splash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 4
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_back_idle",
                sprite = "s_back",
                time = 400,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 9, 1 }, { 10, 1 }, { 11, 1 }, { 12, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front_idle",
                sprite = "s_front",
                time = 800,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 8, 6 }, { 9, 6 }, { 10, 6 }, { 11, 6 }, { 12, 6 }, { 13, 6 }, { 14, 6 }, { 15, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_back_move",
                sprite = "s_back",
                time = 800,
                loop = true,
                onState = "Motion.Move",
                frames = { { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front_move",
                sprite = "s_front",
                time = 800,
                loop = true,
                onState = "Motion.Move",
                frames = { { 8, 6 }, { 9, 6 }, { 10, 6 }, { 11, 6 }, { 12, 6 }, { 13, 6 }, { 14, 6 }, { 15, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_back_jump",
                sprite = "s_back",
                time = 200,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 14, 1 }, { 15, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front_jump",
                sprite = "s_front",
                time = 200,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 14, 2 }, { 15, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_back_fall",
                sprite = "s_back",
                time = 200,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 12, 3 }, { 13, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front_fall",
                sprite = "s_front",
                time = 200,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 12, 4 }, { 13, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_back_punch",
                sprite = "s_back",
                time = 800,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 8, 7 }, { 9, 7 }, { 10, 7 }, { 11, 7 }, { 12, 7 }, { 13, 7 }, { 14, 7 }, { 15, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front_punch",
                sprite = "s_front",
                time = 800,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 8, 6 }, { 9, 6 }, { 10, 6 }, { 11, 6 }, { 12, 6 }, { 13, 6 }, { 14, 6 }, { 15, 6 } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Punch",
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
                        from = "Fall|Idle|Move|Punch",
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
                        from = "Fall|Jump|Idle|Move",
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
            IgnoreDefaultDamagedTileEffect = true,
            AllowChangePunchType = true,
            NeedRenderBareFeetWithShoesItem = false,
            ClothingOffsetFromShoes = -4,
            IsToRenderPants = false
        },
        ps = {
            ps_cannon = {
                em = {
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 22, -20 }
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
                            v = "s_cannon"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 1 }, { 0.71, 0 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.5, 0.75 },
                            max = { 0.75, 1.25 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_splash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_splash"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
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
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 20 }
                        } }
                }
            },
            ps_drops = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 14
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_cannon"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4 }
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
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.25,
                            max = 0.4
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 30,
                            rMax = 40,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 40 }
                        } }
                }
            }
        },
        rr = {
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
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
                        t = "Translate",
                        v = { 0, -4, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_back",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "Translate",
                        v = { 4, 4, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_front",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true
                    } }
            },
            OnPunchStart = {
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
                            armAngle = -90
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_cannon"
                    } }
            }
        }
    },
    ["natureswrath.xml"] = {
        sp = {
            s_equip = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 27
            },
            s_flower = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 27
            },
            s_punchBranch = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 27
            },
            HitSpark_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 18
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "HitSpark_Anim",
                sprite = "HitSpark_Sprite",
                time = 200,
                loop = false,
                auto = false,
                frames = { { 30, 18 }, { 30, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flowerIdle",
                sprite = "s_flower",
                time = 100,
                loop = true,
                onState = "FlowerPunchAnim.Off",
                frames = { { 5, 27 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flowerPunchStart",
                sprite = "s_flower",
                time = 400,
                onState = "FlowerPunchAnim.Start",
                frames = { { 6, 27 }, { 7, 27 }, { 8, 27 }, { 9, 27 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flowerPunchContinue",
                sprite = "s_flower",
                time = 100,
                loop = true,
                onState = "FlowerPunchAnim.Continue",
                frames = { { 9, 27 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flowerPunchEnd",
                sprite = "s_flower",
                time = 400,
                onState = "FlowerPunchAnim.End",
                frames = { { 9, 27 }, { 8, 27 }, { 7, 27 }, { 6, 27 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_branchPunchStart",
                sprite = "s_punchBranch",
                time = 400,
                onState = "BranchPunchAnim.Start",
                frames = { { 1, 27 }, { 2, 27 }, { 3, 27 }, { 4, 27 }, { 4, 27 }, { 4, 27 }, { 4, 27 }, { 4, 27 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_branchPunchContinue",
                sprite = "s_punchBranch",
                time = 100,
                loop = true,
                onState = "BranchPunchAnim.Continue",
                frames = { { 4, 27 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_branchPunchEnd",
                sprite = "s_punchBranch",
                time = 400,
                onState = "BranchPunchAnim.End",
                frames = { { 4, 27 }, { 3, 27 }, { 2, 27 }, { 1, 27 }, { 1, 27 }, { 1, 27 }, { 1, 27 }, { 1, 27 } }
            }
        },
        sm = {
            {
                name = "FlowerPunchAnim",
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
                                    v = "a_flowerPunchStart"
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
                                    v = "a_flowerPunchEnd"
                                } }
                        }
                    } }
            },
            {
                name = "BranchPunchAnim",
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
                                    v = "a_branchPunchStart"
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
                                    v = "a_branchPunchEnd"
                                } }
                        }
                    } }
            }
        },
        opt = {
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            hitSpark_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.3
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
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            v = { 0.22, 0.62, 0.32, 1 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "HitSpark_Sprite"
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
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.1,
                            max = 0.4
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 80,
                            rMax = 100,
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
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_equip",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        name = "s_flower",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -3 }
                    }, {
                        t = "SpriteRender",
                        onState = "BranchPunchAnim.Start|BranchPunchAnim.Continue|BranchPunchAnim.End",
                        name = "s_punchBranch",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "hitSpark_particle"
                    } }
            }
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            EndFrame = { 12, 1 }
        }
    },
    ["neonledmask.xml"] = {
        sp = {
            s_item = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 22
            },
            s_notes = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 28
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_notes",
                sprite = "s_notes",
                frames = { { 9, 28 }, { 10, 28 }, { 11, 28 }, { 12, 28 } }
            } },
        sm = { {
                name = "Dance",
                states = { "False", "True" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDancing",
                                    v = true
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDancing",
                                    v = false
                                } }
                        }
                    } }
            } },
        ps = {
            ps_note = {
                updateStage = "AddClothingParticles",
                updateState = "Dance.True",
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
                            k = "Random",
                            n = "offset",
                            min = { -20, -25 },
                            max = { 20, -25 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_notes"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -10, -20 },
                            max = { 10, -20 }
                        }, {
                            k = "Random",
                            n = "finalVelocity",
                            min = { -10, -30 },
                            max = { 10, -30 }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.5, 0.5 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -45,
                            max = 45
                        } }
                }
            }
        },
        rr = {
            RenderFaceItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_item",
                        align = "DOWN_CENTER",
                        off = { 1, -1.8 }
                    } }
            }
        }
    },
    ["neptunesgauntlet.xml"] = {
        sp = {
            s_gaunlet = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 9
            },
            s_necklace = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 9
            },
            s_water = {
                s = "particles4.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 15
            },
            s_waterhit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 19
            },
            s_waterdrop = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 14
            },
            s_whale = {
                s = "fish_page1.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 1
            },
            s_goldfish = {
                s = "fish_page1.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_catfish = {
                s = "fish_page1.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 0
            },
            s_dogfish = {
                s = "fish_page1.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 1
            },
            s_sandshark = {
                s = "fish_page1.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 1
            },
            s_stonefish = {
                s = "fish_page1.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 2
            },
            s_gar = {
                s = "fish_page1.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 3
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_water",
                sprite = "s_water",
                time = 400,
                frames = { { 11, 15 }, { 8, 15 }, { 9, 15 }, { 10, 15 } }
            } },
        sm = { {
                name = "Action",
                states = { "None", "PunchL", "PunchR" },
                tr = { {
                        from = "PunchL|PunchR",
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
                        to = "PunchL",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "None",
                        to = "PunchR",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            } },
        opt = {
            IsToRenderParticlesWhenShrunken = true,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            HideParticlesOnTransform = false
        },
        var = {
            ["Player.GetSittingOffset"] = { 0, 0, 0 },
            ["Player.GetFacing"] = 0,
            offset_fish = { -60, -10 },
            offset_water = { -52, -24 },
            ps_offset_fish = { 0, 0 },
            ps_offset_water = { 0, 0 }
        },
        ps = {
            ps_fishR = {
                updateStage = "AddClothingParticles",
                updateState = "Action.PunchR",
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
                            min = 0.2,
                            max = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "ps_offset_fish"
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 7
                        }, {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_whale\"", "\"s_goldfish\"", "\"s_catfish\"", "\"s_dogfish\"", "\"s_sandshark\"", "\"s_stonefish\"", "\"s_gar\"" }
                        }, {
                            k = "Select",
                            n = "initialScale",
                            vals = { { 1, 1 }, { 0.4, 0.4 }, { 0.6, 0.6 }, { 0.6, 0.6 }, { 0.75, 0.75 }, { 0.75, 0.75 }, { 0.75, 0.75 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            angle = 30
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = -30
                        } }
                }
            },
            ps_fishL = {
                updateStage = "AddClothingParticles",
                updateState = "Action.PunchL",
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
                            min = 0.2,
                            max = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "ps_offset_fish"
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 7
                        }, {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_whale\"", "\"s_goldfish\"", "\"s_catfish\"", "\"s_dogfish\"", "\"s_sandshark\"", "\"s_stonefish\"", "\"s_gar\"" }
                        }, {
                            k = "Select",
                            n = "initialScale",
                            vals = { { 1, 1 }, { 0.4, 0.4 }, { 0.6, 0.6 }, { 0.6, 0.6 }, { 0.75, 0.75 }, { 0.75, 0.75 }, { 0.75, 0.75 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            angle = 30
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = -30
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            ps_WaterR = {
                updateStage = "AddClothingParticles",
                updateState = "Action.PunchR",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            src = "ps_offset_water"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            v = "s_water"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.42
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        } }
                }
            },
            ps_WaterL = {
                updateStage = "AddClothingParticles",
                updateState = "Action.PunchL",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            src = "ps_offset_water"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            v = "s_water"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.42
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            ps_WaterHitImpact = {
                updateStage = "OnDamagedTile",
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_waterhit"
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
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.75, 1.75 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_WaterHitSpray = {
                updateStage = "OnDamagedTile",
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
                            min = 6,
                            max = 10
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_waterdrop"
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
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.5, 0.5 } }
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
            Update = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "ps_offset_fish",
                        rhs = "offset_fish",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "ps_offset_fish.y",
                        rhs = "Player.GetSittingOffset.y",
                        op = "Add"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "ps_offset_water",
                        rhs = "offset_water",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "ps_offset_water.y",
                        rhs = "Player.GetSittingOffset.y",
                        op = "Add"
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
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_gaunlet",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_necklace",
                        align = "DOWN_CENTER",
                        useFixRot = true,
                        fixRot = 0
                    } }
            }
        }
    },
    ["neptunespendant.xml"] = {
        sp = {
            s_bg = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 2
            },
            s_bubble = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 3
            },
            s_fish = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 3
            },
            s_pendant = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 29
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_bg_alpha",
                sprite = "s_bg",
                time = 3000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.3 }, { 0.5, 0.7 }, { 1, 0.3 } }
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "a_bg_stretchX",
                sprite = "s_bg",
                time = 1000,
                loop = true,
                auto = true,
                params = { {
                        name = "scale.x",
                        offset = 1,
                        period = 2000,
                        scale = 0.05
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "a_bg_stretchY",
                sprite = "s_bg",
                time = 1000,
                loop = true,
                auto = true,
                params = { {
                        name = "scale.y",
                        offset = 1,
                        period = 5000,
                        scale = 0.03
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "a_bg_rotate",
                sprite = "s_bg",
                time = 1000,
                loop = true,
                auto = true,
                params = { {
                        name = "rotation",
                        offset = 0,
                        period = 700,
                        scale = 0.2
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_fish",
                sprite = "s_fish",
                time = 300,
                frames = { { 20, 3 }, { 21, 3 }, { 22, 3 } }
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
                name = "Sit",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = false
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            IgnorePunchTypeDamagedTileCheck = true
        },
        var = {
            ["target.pos"] = { 0, 0 },
            ["target.pos.3f"] = { 0, 0, 0 },
            ["context.pos"] = { 0, 0 },
            ["punch.transform"] = { 0, 0, 0 },
            punchFacing = { 0, 0, 0 }
        },
        ps = {
            ps_bubble = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -4 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.1,
                            max = 1.4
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
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -22, -4 },
                            max = { 22, 4 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, 0, -30 }, { 0.25, 10, -30 }, { 0.5, 0, -30 }, { 0.75, -5, -30 }, { 1, 0, -30 } }
                        } }
                }
            },
            ps_fish_backLR = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.No",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -32, -5 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 2.5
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
                            v = "s_fish"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -32 },
                            max = { 0, 0 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.6, 0.7, 0.9 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.8, 0.8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 40, 0 }
                        } }
                }
            },
            ps_fish_backRL = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.No",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 32, -5 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 2.4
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
                            v = "s_fish"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -32 },
                            max = { 0, 0 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.6, 0.7, 0.9 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.8, 0.8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -40, 0 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            ps_fish_frontLR = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.No",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -32, -5 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1.4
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
                            v = "s_fish"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -32 },
                            max = { 0, 0 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.2, 1.2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 40, 0 }
                        } }
                }
            },
            ps_fish_frontRL = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.No",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 32, -10 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1.9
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
                            v = "s_fish"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -22 },
                            max = { 0, 10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.2, 1.2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -40, 0 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            ps_punch_fish_frontRL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.75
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
                            v = "s_fish"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -16 },
                            max = { 0, 16 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.2, 1.2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -50, 0 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            ps_punch_fish_frontLR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, 2 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.55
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
                            v = "s_fish"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -14 },
                            max = { 0, 14 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.2, 1.2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 50, 0 }
                        } }
                }
            },
            ps_hit_bubble = {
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
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, 16 },
                            max = { 16, 12 }
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, 0, -30 }, { 0.25, 10, -30 }, { 0.5, 0, -30 }, { 0.75, -5, -30 }, { 1, 0, -30 } }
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "punch.transform",
                                rhs = "target.pos",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "punch.transform",
                                rhs = "context.pos",
                                op = "Substract"
                            }, {
                                t = "Group",
                                onState = "Sit.No",
                                acts = { {
                                        t = "ArithmethicOperation",
                                        lhs = "punch.transform",
                                        rhs = "punchFacing",
                                        op = "Multiply"
                                    } }
                            }, {
                                t = "Translate",
                                v = "punch.transform"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Punch.Yes",
                                name = "ps_punch_fish_frontRL"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Punch.Yes",
                                name = "ps_punch_fish_frontLR"
                            } }
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pendant",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "ContextUpdate",
                                type = "SetFlip",
                                sets = {
                                    flip = { 0, 0 }
                                }
                            }, {
                                t = "SpriteRender",
                                name = "s_bg",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHAd",
                                shadow = false,
                                off = { 0, -32 }
                            } }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_fish_backRL"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_fish_backLR"
                    } }
            }
        }
    },
    ["newwoolswhipofknit.xml"] = {
        sp = {
            s_woolFront = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 8
            },
            s_woolBack = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 8
            },
            s_backNeedle = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 1,
                fy = 10
            },
            s_thread = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 8
            },
            s_smoke = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 7
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_thread",
                sprite = "s_thread",
                frames = { { 12, 8 }, { 13, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_smoke",
                sprite = "s_smoke",
                time = 500,
                frames = { { 23, 7 }, { 14, 7 }, { 15, 7 }, { 16, 7 }, { 17, 7 }, { 18, 7 }, { 19, 7 }, { 20, 7 }, { 21, 7 }, { 22, 7 } }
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
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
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
                    } }
            } },
        opt = {
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true
        },
        ps = {
            ps_punchProjectile = {
                updateStage = "RenderChestItem",
                updateState = "Punch.Yes",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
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
                            v = "s_thread"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        }, {
                            k = "Set",
                            n = "isBeamParticle",
                            v = true
                        } }
                }
            },
            ps_explosion = {
                updateStage = "OnPunchStart",
                em = {
                    att = "targetPos",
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
                            v = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.15
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_smoke"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 2, 2 }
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
                            armAngle = 0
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
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_woolFront",
                        off = { -15, -15.5 }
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
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_woolBack",
                        off = { 6, -16 }
                    }, {
                        t = "Rotate",
                        v = { 22, 0, 0, 1 }
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.No",
                        name = "s_backNeedle",
                        off = { 5, -12 }
                    } }
            }
        }
    },
    ["nezhaswheels.xml"] = {
        sp = {
            s_wheel1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 24
            },
            s_wheel2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 25
            },
            s_wheelShadow = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 13
            },
            s_flame = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 13
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 13
            }
        },
        an = { {
                t = "CurveAnimationVec4",
                name = "a_wheel.rotation1",
                time = 1700,
                loop = true,
                auto = true,
                curves = { {
                        name = "wheel.rotation1",
                        kf = { { 0, 0, 0, 0, 1 }, { 1, 360, 0, 0, 1 } }
                    } }
            }, {
                t = "CurveAnimationVec4",
                name = "a_wheel.rotation2",
                time = 1700,
                loop = true,
                auto = true,
                curves = { {
                        name = "wheel.rotation2",
                        kf = { { 0, 180, 0, 0, 1 }, { 1, 540, 0, 0, 1 } }
                    } }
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
            } },
        opt = {
            AdditionalClothingOffset = 0,
            AllowChangePunchType = false,
            ClothingOffsetFromShoes = -13,
            DefaultRenderMannequinHandItem = true,
            DisableDefaultAncestralParticleEffects = false,
            DisableWalkAnimation = true,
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
            NeedRenderBareFeetWithShoesItem = true,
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
            ShoesShouldIgnoreRaptorLegsOffset = true,
            ShouldHover = false,
            SleepHidesPlayer = false,
            UseActionsWithStates = false,
            UsePetForceFaceTime = true,
            UseRecoilAnim = false,
            UserNameOffset = 0
        },
        var = {
            ["wheel.rotation1"] = { 0, 0, 0, 0 },
            ["wheel.rotation2"] = { 0, 0, 0, 0 },
            ["wheel.offset1"] = { 0, -5, 0 },
            ["wheel.offset2"] = { -0.5, -5.5, 0 }
        },
        ps = {
            PS_TrailB1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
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
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -1 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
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
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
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
                            v = 0.5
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
                            n = "sprite",
                            v = "s_flame"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -2, 2 },
                            max = { -2, 2 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        } }
                }
            },
            PS_TrailB2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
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
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -1 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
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
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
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
                            v = 0.5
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
                            n = "sprite",
                            v = "s_flame"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -2, 2 },
                            max = { -2, 2 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        } }
                }
            },
            PS_TrailF1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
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
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -1 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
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
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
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
                            v = 0.5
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
                            n = "sprite",
                            v = "s_flame"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -2, 2 },
                            max = { -2, 2 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        } }
                }
            },
            PS_TrailF2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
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
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -1 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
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
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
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
                            v = 0.5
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
                            n = "sprite",
                            v = "s_flame"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -2, 2 },
                            max = { -2, 2 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        } }
                }
            },
            PS_Flame1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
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
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -7, -8 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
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
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.7 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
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
                            v = 0.35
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
                            k = "Random",
                            n = "initialScale",
                            min = { 0.39, 0.75 },
                            max = { 0.78, 0.975 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_flame"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -12, 8 },
                            max = { 12, -10 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        } }
                }
            },
            PS_Flame2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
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
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 7, -8 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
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
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.7 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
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
                            v = 0.35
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
                            k = "Random",
                            n = "initialScale",
                            min = { 0.39, 0.75 },
                            max = { 0.78, 0.975 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_flame"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -12, 8 },
                            max = { 12, -10 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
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
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "Translate",
                        force = false,
                        v = { -5, 7, 0 }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                force = false,
                                v = { 11, 0, 0 }
                            }, {
                                t = "Rotate",
                                v = "wheel.rotation1",
                                force = false
                            }, {
                                t = "SpriteRender",
                                name = "s_wheel1",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true,
                                rotOff = true,
                                rotPt = { -0.5, -0.5 }
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                force = false,
                                v = { 9, -10.5, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_wheelShadow",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = false
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Rotate",
                                v = "wheel.rotation2",
                                force = false
                            }, {
                                t = "SpriteRender",
                                name = "s_wheel2",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true,
                                rotOff = true,
                                rotPt = { -0.5, -0.5 }
                            } }
                    }, {
                        t = "ParticleSystemRender",
                        name = "PS_Flame2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "PS_Flame1"
                    } }
            },
            AddClothingParticles = {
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
                        t = "Translate",
                        force = false,
                        v = { -5, 5.5, 0 }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                name = "PS_Flame2"
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "Rotate",
                                        v = "wheel.rotation2",
                                        force = false
                                    }, {
                                        t = "Translate",
                                        force = false,
                                        v = { 0, -5, 0 }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Moving.Yes",
                                        name = "PS_TrailF1"
                                    } }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "Rotate",
                                        v = "wheel.rotation2",
                                        force = false
                                    }, {
                                        t = "Translate",
                                        force = false,
                                        v = { 0, 5, 0 }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Moving.Yes",
                                        name = "PS_TrailF2"
                                    } }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                name = "PS_Flame1"
                            }, {
                                t = "Translate",
                                force = false,
                                v = { 11, 0, 0 }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "Rotate",
                                        v = "wheel.rotation1",
                                        force = false
                                    }, {
                                        t = "Translate",
                                        force = false,
                                        v = { 0, -5, 0 }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Moving.Yes",
                                        name = "PS_TrailB1"
                                    } }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "Rotate",
                                        v = "wheel.rotation1",
                                        force = false
                                    }, {
                                        t = "Translate",
                                        force = false,
                                        v = { 0, 5, 0 }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Moving.Yes",
                                        name = "PS_TrailB2"
                                    } }
                            } }
                    }
                }
            }
        }
    },
    ["nix.xml"] = {
        sp = {
            s_flash = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 2
            },
            s_hit = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 15
            },
            s_pendant = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 25
            },
            s_shard = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 6
            },
            s_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 0
            },
            s_transform = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_hit",
                sprite = "s_hit",
                time = 600,
                frames = { { 3, 15 }, { 0, 15 }, { 1, 15 }, { 2, 15 }, { 3, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_transform",
                time = 900,
                loop = true,
                onState = "Main.Fall|Main.Idle|Main.Jump|Main.Walk",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 }, { 7, 2 }, { 8, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_transform",
                time = 500,
                loop = true,
                onState = "Main.PunchInAir|Main.PunchOnGround",
                frames = { { 9, 2 }, { 10, 2 }, { 11, 2 }, { 12, 2 }, { 13, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_shards",
                sprite = "s_shard",
                time = 200,
                frames = { { 30, 6 }, { 31, 6 } }
            } },
        sm = {
            {
                name = "Main",
                states = { "Idle", "Walk", "Jump", "Fall", "PunchOnGround", "PunchInAir" },
                tr = {
                    {
                        from = "Walk|Fall|PunchOnGround|Jump|PunchInAir",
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
                        from = "Idle|Fall|PunchOnGround|PunchInAir|Jump",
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
                        from = "Idle|Walk|Fall|PunchInAir|PunchOnGround",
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
                        from = "Jump|Idle|Walk|PunchInAir|PunchOnGround",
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
                        from = "Idle|Walk|PunchInAir|Jump|Fall",
                        to = "PunchOnGround",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|Jump|Fall|PunchOnGround",
                        to = "PunchInAir",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }
                }
            },
            {
                name = "IsTransformed",
                states = { "No", "Yes", "Changing" },
                tr = { {
                        from = "Changing",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Changing",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "Changing",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Changing",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    } }
            }
        },
        opt = {
            IncludeAllActions = false,
            IgnoreDefaultDamagedTileEffect = true,
            AllowChangePunchType = true
        },
        ps = {
            p_flash = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Changing",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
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
                            v = "s_flash"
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
                            kf = { { 0, 1, 1 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            p_flashShards = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Changing",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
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
                            v = 16
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_shard"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.8, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 120,
                            rMax = 170,
                            useFacing = false
                        } }
                }
            },
            p_hit = {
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
                            v = "s_hit"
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
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.2, 1.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        } }
                }
            },
            p_punch = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 10, -26 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = true,
                    autoLifeTimeToTarget = true,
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
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 2, 2 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 0,
                            rMin = 160,
                            rMax = 160,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pendant",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_transform",
                        off = { 0, -8 }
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
            }
        }
    },
    ["noblephoenix.xml"] = {
        sp = {
            s_Pet = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 5
            },
            s_punchLines = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 20
            },
            s_curvedFeather = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 20
            },
            s_death = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 6
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 20
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                time = 1200,
                frames = { { 19, 20 }, { 14, 20 }, { 15, 20 }, { 16, 20 }, { 17, 20 }, { 18, 20 }, { 19, 20 }, { 19, 20 }, { 19, 20 }, { 19, 20 }, { 19, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_death",
                sprite = "s_death",
                time = 1000,
                frames = { { 6, 6 }, { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 4, 6 }, { 5, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetIdle",
                sprite = "s_Pet",
                time = 700,
                loop = true,
                onState = "Action.None",
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetPunch",
                sprite = "s_Pet",
                time = 600,
                loop = true,
                onState = "Action.Punch",
                frames = { { 7, 5 }, { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 }, { 12, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_curvedFeather",
                sprite = "s_curvedFeather",
                frames = { { 13, 20 }, { 14, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchLines",
                sprite = "s_punchLines",
                frames = { { 11, 20 }, { 12, 20 } }
            }
        },
        sm = { {
                name = "Action",
                states = { "Spawn", "None", "Punch", "Dying" },
                tr = { {
                        from = "Punch|Spawn",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DIE",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None|Spawn",
                        to = "Punch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAction",
                                    v = "DIE",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None|Punch",
                        to = "Dying",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                } }
                        }
                    }, {
                        from = "Dying",
                        to = "Spawn",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    } }
            }, {
                name = "Motion",
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 100,
                                    n = "pet.velocity.length",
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
                                    v = 100,
                                    n = "pet.velocity.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            } },
        opt = {
            NeedRenderPet = true,
            HideParticlesOnTransform = false,
            HasDeathParticles = true,
            IncludeAllActions = true,
            PetOffsetDuplication = { -48, 0 }
        },
        ps = {
            ps_punchFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 8, -24 }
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
                            v = 3
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_curvedFeather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.25,
                            max = 0.5
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -360,
                            max = 360
                        } }
                }
            },
            ps_punchLines = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 8, -24 }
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchLines"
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
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 2, 1 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_destroyFeathers = {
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
                            v = 10
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_curvedFeather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 100,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -360,
                            max = 360
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.65, 0.65 }, { 1, 0.15, 0.15 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_trail = {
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
                            v = 2
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -20, -8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -32 },
                            max = { 8, -16 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.2
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 230,
                            aMax = 310,
                            rMin = 5,
                            rMax = 25,
                            useFacing = false
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "gravityVector",
                            min = { 0, 45 },
                            max = { 0, 60 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -60,
                            max = 60
                        } }
                }
            },
            ps_death = {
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
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_death"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            }
        },
        rr = {
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_destroyFeathers"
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
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Action.None|Action.Punch",
                        name = "s_Pet",
                        align = "DOWN_CENTER"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Action.Dying",
                        name = "ps_death"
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
                        onState = "Action.Punch",
                        name = "ps_punchLines"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Action.Punch",
                        name = "ps_punchFeathers"
                    }, {
                        t = "Group",
                        onState = "Action.None|Action.Punch",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Moving",
                                name = "ps_trail"
                            } }
                    } }
            }
        }
    },
    ["occeanseternalwake.xml"] = {
        sp = {
            s_waves = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 13
            },
            s_wings = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 9
            },
            s_droplet = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 3
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_equip",
                sprite = "s_wings",
                time = 300,
                loop = true,
                onState = "Action.Idle",
                frames = { { 13, 9 }, { 14, 9 }, { 15, 9 } }
            }, {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_wings",
                time = 400,
                onState = "Action.Jump",
                frames = { { 11, 2 }, { 12, 2 }, { 13, 2 }, { 12, 2 }, { 13, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_wings",
                time = 300,
                loop = true,
                onState = "Action.Fall",
                frames = { { 13, 2 }, { 12, 2 }, { 11, 2 }, { 12, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_waves",
                sprite = "s_waves",
                time = 300,
                loop = true,
                auto = true,
                frames = { { 12, 13 }, { 13, 13 }, { 14, 13 } }
            } },
        sm = { {
                name = "Action",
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
        opt = {
            IgnorePunchTypeCheck = true,
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true
        },
        ps = {
            ps_doubleJump = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 8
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
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_droplet"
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
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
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
                            rMin = 100,
                            rMax = 150,
                            useFacing = false
                        } }
                }
            },
            drop_particles_left = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -32 }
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
                    velocityRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_droplet"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -6, -8 },
                            max = { 6, 8 }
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
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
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
            drop_particles_right = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -32 }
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
                    velocityRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_droplet"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -6, -8 },
                            max = { 6, 8 }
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
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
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
            }
        },
        rr = {
            RenderInFront = {
                val = "playerGround",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isInvisible"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Action.Idle",
                        name = "s_waves",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_wings",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -7, -13 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wings",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 7, -13 },
                        flip = { 1, 0 }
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
    ["omrithebestbrain.xml"] = {
        sp = {
            s_brain = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 9
            },
            s_brainGlow = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 9
            },
            lineSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 29
            },
            sparkSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 29
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_brainGlow",
                sprite = "s_brainGlow",
                time = 3000,
                loop = true,
                onState = "Punch.False",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_brainGlowPunch",
                sprite = "s_brainGlow",
                time = 3000,
                loop = true,
                onState = "Punch.True",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
            } },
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
            } },
        opt = {
            IgnorePunchTypeCheck = true
        },
        ps = {
            LineAura = {
                updateStage = "RenderHat",
                updateState = "Punch.True",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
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
                updateStage = "RenderHat",
                updateState = "Punch.True",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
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
                updateStage = "RenderHat",
                updateState = "Punch.True",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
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
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_brain",
                        align = "DOWN_CENTER",
                        off = { -1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_brainGlow",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { -1, 0 }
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
    ["ooopsisancientlich.xml"] = {
        sp = {
            s_staff = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 16
            },
            s_pet = {
                s = "p_ancientlitch.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_projectile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 6
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Attack",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Motion.PunchRight|Motion.PunchLeft",
                frames = { { 8, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Motion.Down",
                frames = { { 7, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_pet",
                time = 900,
                loop = true,
                onState = "Motion.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Motion.Up",
                frames = { { 6, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Motion.Horizontal",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_projectile",
                sprite = "s_projectile",
                time = 200,
                loop = true,
                frames = { { 31, 6 }, { 31, 7 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "None", "Up", "Down", "Horizontal", "PunchLeft", "PunchRight" },
                tr = {
                    {
                        from = "PunchRight|PunchLeft|Up|Down|Horizontal",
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
                        from = "PunchRight|PunchLeft|None|Down|Horizontal",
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
                        from = "PunchRight|PunchLeft|None|Up|Horizontal",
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
                        from = "PunchRight|PunchLeft|None|Down|Up",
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
                        from = "None|Up|Down|Horizontal|PunchRight",
                        to = "PunchLeft",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "pet.facingLeft"
                                } }
                        }
                    },
                    {
                        from = "None|Up|Down|Horizontal|PunchLeft",
                        to = "PunchRight",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "pet.facingLeft"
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
            RenderFrontArmInfected = true,
            RenderFrontArmInTheFront = true,
            DefaultRenderMannequinHandItem = false,
            PetOffsetDuplication = { -36, 0 }
        },
        var = {
            ["context.pos"] = { 0, 0 }
        },
        ps = {
            ps_punchProjectileRight = {
                em = {
                    att = "targetPos",
                    p = { {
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
                            n = "targetPos",
                            src = "context.pos"
                        }, {
                            k = "Set",
                            n = "targetPosOffset",
                            v = { -32, -16 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1.5, 1.5 }, { 1, 0.5, 0.5 } }
                        } }
                }
            },
            ps_punchProjectileLeft = {
                em = {
                    att = "targetPos",
                    p = { {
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
                            v = "s_projectile"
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
                            n = "targetPos",
                            src = "context.pos"
                        }, {
                            k = "Set",
                            n = "targetPosOffset",
                            v = { 32, -16 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1.5, 1.5 }, { 1, 0.5, 0.5 } }
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Motion.None|Motion.Up|Motion.Down|Motion.Horizontal",
                        name = "s_staff",
                        rotOff = true,
                        off = { 0, 8 },
                        flip = { 1, 0 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.PunchRight|Motion.PunchLeft",
                        name = "s_staff",
                        rotOff = true,
                        off = { -3.5, 8 },
                        flip = { 0, 1 },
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
                        onState = "Motion.PunchRight|Motion.PunchLeft",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 270
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.PunchRight|Motion.PunchLeft",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 90
                        }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pet",
                        align = "DOWN_CENTER",
                        off = { -32, 0 }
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
                        onState = "Motion.PunchRight",
                        name = "ps_punchProjectileRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.PunchLeft",
                        name = "ps_punchProjectileLeft"
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 20
                        }
                    } }
            }
        }
    },
    ["orion.xml"] = {
        sp = {
            s_pendant = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 7
            },
            s_transform = {
                s = "tf_page5.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_flash = {
                s = "tf_page5.png",
                w = 64,
                h = 64,
                fx = 3,
                fy = 1
            },
            s_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 13
            },
            s_shard = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 13
            },
            s_shard2 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 13
            },
            s_hit = {
                s = "tf_page5.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 1
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_transform",
                time = 800,
                loop = true,
                onState = "Main.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_walk",
                sprite = "s_transform",
                time = 600,
                loop = true,
                onState = "Main.Walk",
                frames = { { 8, 0 }, { 9, 0 }, { 10, 0 }, { 11, 0 }, { 12, 0 }, { 13, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_transform",
                time = 100,
                loop = true,
                onState = "Main.Jump",
                frames = { { 14, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_transform",
                time = 200,
                loop = true,
                onState = "Main.Fall",
                frames = { { 15, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_transform",
                time = 1100,
                loop = true,
                onState = "Main.PunchOnGround",
                frames = { { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 }, { 8, 1 }, { 9, 1 }, { 10, 1 }, { 11, 1 }, { 12, 1 }, { 13, 1 }, { 14, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchFallJump",
                sprite = "s_transform",
                time = 300,
                loop = true,
                onState = "Main.PunchInAir",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shards",
                sprite = "s_shard",
                frames = { { 28, 13 }, { 29, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shards2",
                sprite = "s_shard2",
                frames = { { 30, 13 }, { 31, 13 } }
            }
        },
        sm = {
            {
                name = "Main",
                states = { "Idle", "Walk", "Jump", "Fall", "PunchOnGround", "PunchInAir" },
                tr = {
                    {
                        from = "Walk|Fall|PunchOnGround|Jump|PunchInAir",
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
                        from = "Idle|Fall|PunchOnGround|PunchInAir|Jump",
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
                        from = "Idle|Walk|Fall|PunchInAir|PunchOnGround",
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
                        from = "Jump|Idle|Walk|PunchInAir|PunchOnGround",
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
                        from = "Idle|Walk|PunchInAir|Jump|Fall",
                        to = "PunchOnGround",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|Jump|Fall|PunchOnGround",
                        to = "PunchInAir",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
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
            }
        },
        opt = {
            IncludeAllActions = false,
            IgnoreDefaultDamagedTileEffect = true,
            AllowChangePunchType = true
        },
        ps = {
            p_flash = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Transition",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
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
                            v = "s_flash"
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
                            kf = { { 0, 1, 1 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                            v = { 0, -32 }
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
                            v = 16
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_shard"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.8, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 120,
                            rMax = 170,
                            useFacing = false
                        } }
                }
            },
            p_hit = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.1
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
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.2, 1.2 } }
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
            p_punch = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 10, -26 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = true,
                    autoLifeTimeToTarget = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_slash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 2, 2 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 0,
                            rMin = 160,
                            rMax = 160,
                            useFacing = false
                        } }
                }
            },
            ps_hitEmbers = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_shard"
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -3 },
                            max = { 4, 3 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            },
            ps_destroyEmbers = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_shard2"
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -3 },
                            max = { 4, 3 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pendant",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_transform",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -8 }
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
            }
        }
    },
    ["pancakeflipper.xml"] = {
        sp = {
            s_flipper = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 7
            },
            s_punchFlipper = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 7
            },
            s_punchPancake = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 13
            },
            s_punchHit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 13
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "s_Idle",
                sprite = "s_flipper",
                time = 100,
                loop = true,
                auto = false,
                onState = "Flip.No",
                frames = { { 6, 7 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Flip",
                sprite = "s_flipper",
                time = 500,
                loop = false,
                auto = false,
                onState = "Flip.Yes",
                frames = { { 6, 7 }, { 7, 7 }, { 8, 7 }, { 9, 7 }, { 10, 7 } }
            } },
        sm = { {
                name = "Flip",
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
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "s_Flip"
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
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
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
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderFrontArmInTheFront = true,
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            ps_punchProjectile = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 7, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            v = "s_punchPancake"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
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
                            k = "SetVar",
                            n = "projectile_offset"
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -300,
                            max = -450
                        } }
                }
            },
            ps_hit = {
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
                            v = "s_punchHit"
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
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "Translate",
                        v = { -1, 13, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.No",
                        name = "s_flipper",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.Yes",
                        name = "s_punchFlipper",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true
                    } }
            },
            Update = {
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
                        t = "AvatarTransform",
                        onState = "Punch.No",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 0
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_punchProjectile"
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
                            animTime = 400
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 30 }, { 0.3, -90 }, { 1, 30 } }
                            } }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hit"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hit"
                    } }
            }
        }
    }
};