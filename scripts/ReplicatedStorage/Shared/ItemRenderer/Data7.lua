-- Decompiled with Potassium's decompiler.

return {
    ["papayagatlinggun.xml"] = {
        sp = {
            s_Minigun = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 29
            },
            s_MuzzleFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 2
            },
            s_Projectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 2
            },
            s_ProjectileHit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PunchGun",
                sprite = "s_Minigun",
                time = 250,
                loop = true,
                onState = "Punch.True",
                frames = { { 17, 29 }, { 18, 29 }, { 19, 29 }, { 20, 29 } }
            }, {
                t = "SpriteAnimation",
                name = "a_NonPunchGun",
                sprite = "s_Minigun",
                time = 100,
                loop = true,
                onState = "Punch.False",
                frames = { { 16, 29 } }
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
            ps_muzzleFlash = {
                updateStage = "RenderHandItem",
                updateState = "Punch.True",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 17 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.072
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
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_MuzzleFlash"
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
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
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
                            min = { -2, 8 },
                            max = { 2, 8 }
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
                        name = "s_Minigun",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, 0 }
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
                            angleOffset = 0,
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
    ["papayapodracer.xml"] = {
        sp = {
            s_podFront = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 27
            },
            s_podBack = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 26
            },
            s_turbine = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 20
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 17
            }
        },
        an = { {
                t = "InterpolationVec3Animation",
                name = "a_jump",
                time = 1000,
                loop = false,
                onState = "Motion.Jump",
                var = "FinalOffset",
                tVar = "JumpTargetOffset"
            }, {
                t = "InterpolationVec3Animation",
                name = "a_fall",
                time = 1000,
                loop = false,
                onState = "Motion.Fall",
                var = "FinalOffset",
                tVar = "FallTargetOffset"
            }, {
                t = "InterpolationVec3Animation",
                name = "a_idle",
                time = 500,
                loop = false,
                onState = "Motion.Idle",
                var = "FinalOffset",
                tVar = "IdleTargetOffset"
            }, {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                auto = false,
                frames = { { 24, 17 }, { 25, 17 } }
            }, {
                t = "SpriteAnimation",
                name = "a_turbine",
                sprite = "s_turbine",
                time = 300,
                loop = true,
                auto = true,
                frames = { { 25, 20 }, { 26, 20 }, { 27, 20 } }
            } },
        sm = {
            {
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
            },
            {
                name = "ArmState",
                states = { "Idle", "InAir", "GroundMove" },
                tr = { {
                        from = "InAir|GroundMove",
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
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle|GroundMove",
                        to = "InAir",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Idle|InAir",
                        to = "GroundMove",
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
                    } }
            },
            {
                name = "trailParticleState",
                states = { "Equip", "HorizontalMove" },
                tr = { {
                        from = "HorizontalMove",
                        to = "Equip",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Equip",
                        to = "HorizontalMove",
                        cond = {
                            mode = "and",
                            list = { {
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
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = -6,
            UserNameOffset = 11,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsToRenderPants = false,
            IsRidingBird = true,
            IsVehicle = true,
            ShouldHover = true,
            IgnorePunchTypeCheck = true
        },
        var = {
            FinalOffset = { 0, 0, 0 },
            JumpTargetOffset = { 0, -10, 0 },
            FallTargetOffset = { 0, 10, 0 },
            IdleTargetOffset = { 0, 0, 0 },
            RopeStartFront = { 20, 5, 0 },
            RopeEndFront = { 50, 0, 0 },
            RopeStartBack = { 22, -1, 0 },
            RopeEndBack = { 50, 0, 0 }
        },
        ps = {
            ps_trail = {
                updateStage = "AddClothingParticles",
                updateState = "trailParticleState.HorizontalMove",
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
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -28, -7 }
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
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
                acts = {}
            },
            RenderShoes = {
                val = "playerCenter",
                acts = {
                    {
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
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_trail"
                    },
                    {
                        t = "Translate",
                        v = { 0, -9, 0 }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { 16, 0, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_podFront",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { -16, 0, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_podBack",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Group",
                                acts = { {
                                        t = "Translate",
                                        v = { 50, -5, 0 }
                                    }, {
                                        t = "Translate",
                                        v = "FinalOffset"
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_turbine",
                                        blend = "PREMULTIPLIED_ALPHA"
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_turbine",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        shadow = false,
                                        tint = { 100, 110, 18, 128 }
                                    } }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "ArithmethicOperation",
                                        lhs = "RopeEndBack",
                                        rhs = "36,-5.5,0",
                                        op = "Set"
                                    }, {
                                        t = "ArithmethicOperation",
                                        lhs = "RopeEndBack",
                                        rhs = "FinalOffset",
                                        op = "Add"
                                    }, {
                                        t = "LineRender",
                                        StartPointVariableName = "RopeStartBack",
                                        EndPointVariableName = "RopeEndBack",
                                        LineWidth = 4,
                                        color = { 30, 110, 80, 255 }
                                    } }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Group",
                                acts = { {
                                        t = "Translate",
                                        v = { 50, 5, 0 }
                                    }, {
                                        t = "Translate",
                                        v = "FinalOffset"
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_turbine",
                                        blend = "PREMULTIPLIED_ALPHA"
                                    } }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "ArithmethicOperation",
                                        lhs = "RopeEndFront",
                                        rhs = "36,4.5,0",
                                        op = "Set"
                                    }, {
                                        t = "ArithmethicOperation",
                                        lhs = "RopeEndFront",
                                        rhs = "FinalOffset",
                                        op = "Add"
                                    }, {
                                        t = "LineRender",
                                        StartPointVariableName = "RopeStartFront",
                                        EndPointVariableName = "RopeEndFront",
                                        LineWidth = 4,
                                        color = { 30, 110, 80, 255 }
                                    } }
                            } }
                    },
                    {
                        t = "Group",
                        onState = "ArmState.GroundMove",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    armAngle = -45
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
                                    armAngle = -45
                                }
                            } }
                    }
                }
            }
        }
    },
    ["papayasurfboard.xml"] = {
        sp = {
            handItemSprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 14
            },
            foot1_Sprite = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 20
            },
            foot2_Sprite = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 21
            }
        },
        opt = {
            IsSurfboard = true,
            RenderFrontArmInfected = true
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isSurfing"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "handItemSprite",
                        align = "UPPER_CENTER"
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isSurfing"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "foot1_Sprite",
                        align = "DOWN_CENTER",
                        off = { 1, 5 }
                    }, {
                        t = "SpriteRender",
                        name = "foot2_Sprite",
                        align = "DOWN_CENTER",
                        off = { 1, 5 }
                    } }
            }
        }
    },
    ["paradefloat.xml"] = {
        sp = {
            foot_front_Sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 2
            },
            foot_back_Sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 2
            },
            trail_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 4
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "foot1_Idle",
                sprite = "foot_front_Sprite",
                time = 100,
                loop = true,
                onState = "playerState.Idle|playerState.Jump|playerState.SpiritGuide",
                frames = { { 9, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Fall",
                sprite = "foot_front_Sprite",
                time = 100,
                loop = true,
                onState = "playerState.Fall",
                frames = { { 11, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Move",
                sprite = "foot_front_Sprite",
                time = 100,
                loop = true,
                onState = "playerState.Move",
                frames = { { 9, 2 }, { 10, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Idle",
                sprite = "foot_back_Sprite",
                time = 100,
                loop = true,
                onState = "playerState.Idle|playerState.Jump|playerState.SpiritGuide",
                frames = { { 9, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Fall",
                sprite = "foot_back_Sprite",
                time = 100,
                loop = true,
                onState = "playerState.Fall",
                frames = { { 11, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Move",
                sprite = "foot_back_Sprite",
                time = 100,
                loop = true,
                onState = "playerState.Move",
                frames = { { 10, 3 }, { 9, 3 } }
            }
        },
        sm = {
            {
                name = "playerState",
                states = { "Idle", "Move", "Fall", "Jump", "SpiritGuide" },
                tr = {
                    {
                        from = "SpiritGuide|Jump|Fall|Move",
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
                        from = "SpiritGuide|Jump|Fall|Idle",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "WALK"
                                } }
                        }
                    },
                    {
                        from = "Move|Jump|Fall|Idle",
                        to = "SpiritGuide",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "SpiritGuide|Fall|Move|Idle",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    },
                    {
                        from = "SpiritGuide|Jump|Idle|Move",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.01,
                                    n = "speed.y",
                                    op = "Greater",
                                    abs = false
                                }, {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = -5.4,
            UserNameOffset = 11,
            IsRidingBird = true,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsToRenderPants = false
        },
        ps = {
            trail_particle = {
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
                            v = { -17, -2 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -15, -10 },
                            max = { 15, -5 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "trail_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.2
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        }, {
                            k = "Curve",
                            n = "initialAngle",
                            kf = { { 0, 0 }, { 0.2, -15 }, { 0.4, 15 }, { 0.6, -15 }, { 0.8, 15 }, { 1, 0, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, 0 }, { 0.2, -20, 0 }, { 0.4, 50, 0 }, { 0.6, -50, 0 }, { 0.8, 50, 0 }, { 1, 0, 0 } }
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
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "foot_back_Sprite",
                        off = { 0, -24 }
                    }, {
                        t = "SpriteRender",
                        name = "foot_front_Sprite",
                        off = { 0, -24 }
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
            OnPunchUpdate = {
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
                        onState = "playerState.Move|playerState.Fall|playerState.Jump|playerState.SpiritGuide",
                        name = "trail_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "trail_particle"
                    } }
            }
        }
    },
    ["partydrumsticks.xml"] = {
        sp = {
            s_frontStick = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 21
            },
            s_backStick = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 21
            },
            s_punchFlash = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 10
            },
            s_punchRing1 = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 10
            },
            s_cymbalLeft = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 30
            },
            s_cymbalRight = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 30
            },
            s_drumLeft = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 30
            },
            s_drumRight = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 30
            },
            s_punchSlash = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 29
            },
            s_hitFlash = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 30
            },
            s_hitSparks = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 29
            }
        },
        an = {
            {
                t = "CurveAnimationVec4",
                name = "staff_rotation_anim_right",
                sprite = "StickSprite",
                time = 500,
                loop = true,
                onState = "Motion.Idle|Motion.Move",
                facing = "RIGHT",
                curves = { {
                        name = "stick_rotation",
                        kf = { { 0, 0, 0, 0, 1 }, { 1, -360, 0, 0, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec4",
                name = "staff_rotation_anim_left",
                sprite = "StickSprite",
                time = 500,
                loop = true,
                onState = "Motion.Idle|Motion.Move",
                facing = "LEFT",
                curves = { {
                        name = "stick_rotation",
                        kf = { { 0, 0, 0, 0, 1 }, { 1, 360, 0, 0, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec4",
                name = "staff_fixed_rotation",
                sprite = "StickSprite",
                time = 1,
                onState = "Motion.Punch|Motion.JumpFall",
                curves = { {
                        name = "stick_rotation",
                        kf = { { 0, 0, 0, 0, 1 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchRing1",
                sprite = "s_punchRing1",
                time = 700,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 4, 10 }, { 5, 10 }, { 6, 10 }, { 7, 10 }, { 8, 10 }, { 9, 10 }, { 10, 10 } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_cymbalLeft",
                sprite = "s_cymbalLeft",
                time = 1000,
                loop = true,
                onState = "Motion.Punch",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.5 }, { 0.375, 0.5 }, { 0.375, 1 }, { 0.425, 1 }, { 0.425, 0.5 }, { 1, 0.5 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_cymbalRight",
                sprite = "s_cymbalRight",
                time = 1000,
                loop = true,
                onState = "Motion.Punch",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.5 }, { 0.675, 0.5 }, { 0.675, 1 }, { 0.725, 1 }, { 0.725, 0.5 }, { 1, 0.5 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_drumLeft",
                sprite = "s_drumLeft",
                time = 1000,
                loop = true,
                onState = "Motion.Punch",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.5 }, { 0.875, 0.5 }, { 0.875, 1 }, { 0.925, 1 }, { 0.925, 0.5 }, { 1, 0.5 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_drumRight",
                sprite = "s_drumRight",
                time = 1000,
                loop = true,
                onState = "Motion.Punch",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.5 }, { 0.075, 0.5 }, { 0.075, 1 }, { 0.125, 1 }, { 0.125, 0.5 }, { 1, 0.5 } }
                    } }
            }
        },
        sm = { {
                name = "Motion",
                states = { "Idle", "Move", "JumpFall", "Punch" },
                tr = { {
                        from = "Move|Punch|JumpFall",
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
                        from = "Idle|Punch|JumpFall",
                        to = "Move",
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
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Idle|Move|JumpFall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Idle|Move|Punch",
                        to = "JumpFall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            RenderBackArmBuild = false,
            DefaultRenderMannequinHandItem = false,
            RenderBackArmInTheFront = false,
            IgnoreDefaultDamagedTileEffect = true,
            PlayDefaultPunchAudio = false
        },
        var = {
            stick_rotation = { 0, 0, 0, 1 },
            stick_offset = { -4.5, 3, 0 },
            stick_post_rotation_offset = { 4, -1, 0 }
        },
        ps = {
            ps_punchFlash = {
                updateStage = "OnPunchBegin",
                renderStage = "RenderInFront",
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
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchFlash"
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                }
            },
            ps_rightDrumImpactFlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -6 }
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
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.15, 0.15 }, { 1, 0.5, 0.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        } }
                }
            },
            ps_leftCymbalImpactFlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -24 }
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
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.4
                        } }
                },
                pt = {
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.15, 0.15 }, { 1, 0.5, 0.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        } }
                }
            },
            ps_rightCymbalImpactFlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -24 }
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
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.7
                        } }
                },
                pt = {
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.15, 0.15 }, { 1, 0.5, 0.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        } }
                }
            },
            ps_leftDrumImpactFlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -6 }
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
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.9
                        } }
                },
                pt = {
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.15, 0.15 }, { 1, 0.5, 0.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        } }
                }
            },
            ps_punchSlash = {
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
                            v = 10
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchSlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 0.1, 0, 0 }, { 0.1, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.15 }, { 0.5, 0.15 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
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
                        } }
                }
            },
            ps_hitFlash = {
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
                            v = "s_hitFlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1.3, 1.3 } }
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
            },
            ps_hitSparks = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_hitSparks"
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.25, 0.25 }, { 0.5, 0.5, 0.5 }, { 1, 0.5, 0.5 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -15 },
                            max = { 16, 15 }
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { { 1, 0.72, 0.96 }, { 1, 0.73, 0.36 }, { 0.57, 0.7, 1 }, { 0.89, 0.89, 0.36 }, { 0.53, 0.91, 0.6 }, { 0.43, 0.85, 0.95 }, { 1, 0.58, 0.55 }, { 0.31, 0.86, 0.55 } }
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Punch",
                        name = "ps_punchSlash"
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
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Punch",
                        name = "ps_leftDrumImpactFlash"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Punch",
                        name = "ps_rightDrumImpactFlash"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Punch",
                        name = "ps_leftCymbalImpactFlash"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Punch",
                        name = "ps_rightCymbalImpactFlash"
                    } }
            },
            Update = {
                acts = {
                    {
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
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Idle|Motion.Move",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 700
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 270 }, { 0.5, 330 }, { 1, 270 } }
                            } }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 1000
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 60 }, { 0.2, 60 }, { 0.3, 120 }, { 0.4, 90 }, { 0.5, 60 }, { 0.8, 60 }, { 0.9, 0 }, { 1, 60 } }
                            } }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 1000
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 300 }, { 0.1, 360 }, { 0.2, 300 }, { 0.5, 300 }, { 0.6, 240 }, { 0.7, 270 }, { 0.8, 300 }, { 1, 300 } }
                            } }
                    }
                }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Emotion",
                        sets = {
                            emotion = "HAPPY"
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
                        t = "Translate",
                        v = "stick_offset"
                    }, {
                        t = "Group",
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
                                t = "Rotate",
                                v = "stick_rotation"
                            }, {
                                t = "Translate",
                                v = "stick_post_rotation_offset"
                            }, {
                                t = "SpriteRender",
                                name = "s_backStick",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsZombified",
                                            v = false
                                        } }
                                }
                            }, {
                                t = "Rotate",
                                v = { 0, 0, 0, 1 }
                            }, {
                                t = "Translate",
                                v = "stick_post_rotation_offset"
                            }, {
                                t = "SpriteRender",
                                name = "s_backStick",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.JumpFall",
                        name = "s_frontStick",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 4, 7 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Punch",
                        name = "s_frontStick",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -4, 7 },
                        flip = { 1, 0 },
                        rotPt = { 0, 1 }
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
                        t = "SpriteRender",
                        onState = "Motion.Punch",
                        name = "s_punchRing1",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 }
                    } }
            },
            RenderInFront = {
                acts = {
                    {
                        t = "MusicSource",
                        onState = "Motion.Punch",
                        MusicFile = "audio/drumloop.wav",
                        FadeOutTimeMs = 100
                    },
                    {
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
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Punch",
                        name = "s_cymbalLeft",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        useFixRot = true,
                        off = { -25, -22 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Punch",
                        name = "s_cymbalRight",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        useFixRot = true,
                        off = { 25, -22 },
                        flip = { 1, 0 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Punch",
                        name = "s_drumLeft",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        useFixRot = true,
                        off = { -25, -4 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Punch",
                        name = "s_drumRight",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        useFixRot = true,
                        off = { 25, -4 },
                        flip = { 1, 0 }
                    }
                }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitSparks"
                    } }
            }
        }
    },
    ["partywagon.xml"] = {
        sp = {
            foot1_Sprite = {
                s = "player_feet16.png",
                w = 32,
                h = 32
            },
            foot2_Sprite = {
                s = "player_feet16.png",
                w = 32,
                h = 32
            },
            rocket_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 12
            },
            trail_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 13
            },
            hit_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 12
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "foot1_Idle",
                sprite = "foot1_Sprite",
                onAction = "IDLE|JUMP",
                frames = { { 0, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Idle",
                sprite = "foot2_Sprite",
                onAction = "IDLE|JUMP",
                frames = { { 0, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Move",
                sprite = "foot1_Sprite",
                time = 200,
                loop = true,
                onAction = "WALK|FALL",
                frames = { { 0, 16 }, { 1, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Move",
                sprite = "foot2_Sprite",
                time = 200,
                loop = true,
                onAction = "WALK|FALL",
                frames = { { 0, 17 }, { 1, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_IdlePunch",
                sprite = "foot1_Sprite",
                onAction = "PUNCH",
                frames = { { 2, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_IdlePunch",
                sprite = "foot2_Sprite",
                onAction = "PUNCH",
                frames = { { 2, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "trail_Sprites",
                sprite = "trail_Sprite",
                auto = false,
                frames = { { 16, 13 }, { 17, 13 }, { 18, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 16, 12 }, { 17, 12 }, { 18, 12 } }
            }
        },
        opt = {
            ClothingOffsetFromShoes = -6,
            IsRv = true,
            IsCar = true,
            IsVehicle = true,
            IsToRenderPants = false,
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            rocket_particle = {
                secondary = "trail_particle",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -18, -22 }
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
                            v = "rocket_Sprite"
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
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.1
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
            trail_particle = {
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
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trail_Sprite"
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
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
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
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
                            v = 30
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
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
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
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "foot1_Sprite",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 0, 6 }
                    }, {
                        t = "SpriteRender",
                        name = "foot2_Sprite",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 0, 6 }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "rocket_particle"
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
                        name = "hit_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "rocket_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "trail_particle"
                    } }
            }
        }
    },
    ["pearltreasuredoctopus.xml"] = {
        sp = {
            EquipSprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 13
            },
            LegsSprite = {
                s = "player_sit.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 0
            },
            TrailSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 20
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "FallAnim",
                sprite = "EquipSprite",
                time = 600,
                loop = true,
                onState = "Mobility.Fall",
                frames = { { 4, 14 }, { 5, 14 }, { 6, 14 }, { 7, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "IdleAnim",
                sprite = "EquipSprite",
                time = 600,
                loop = true,
                auto = true,
                onState = "Mobility.Idle",
                frames = { { 0, 13 }, { 1, 13 }, { 2, 13 }, { 3, 13 } }
            }, {
                t = "SpriteAnimation",
                name = "JumpAnim",
                sprite = "EquipSprite",
                time = 600,
                loop = true,
                onState = "Mobility.Jump",
                frames = { { 0, 14 }, { 1, 14 }, { 2, 14 }, { 3, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "TrailAnim",
                sprite = "TrailSprite",
                frames = { { 12, 20 }, { 13, 20 } }
            }, {
                t = "SpriteAnimation",
                name = "WalkAnim",
                sprite = "EquipSprite",
                time = 800,
                loop = true,
                onState = "Mobility.GroundMove",
                frames = { { 4, 13 }, { 5, 13 }, { 6, 13 }, { 7, 13 }, { 8, 13 }, { 9, 13 }, { 10, 13 }, { 11, 13 } }
            } },
        sm = { {
                name = "Mobility",
                states = { "Idle", "GroundMove", "Jump", "Fall" },
                tr = { {
                        from = "Idle|Jump|Fall",
                        to = "GroundMove",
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
                        from = "Idle|GroundMove|Fall",
                        to = "Jump",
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
                        from = "Idle|GroundMove|Jump",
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
                    }, {
                        from = "GroundMove|Jump|Fall",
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
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false,
            ClothingOffsetFromShoes = -19,
            UserNameOffset = 14,
            ShoesShouldIgnoreRaptorLegsOffset = true
        },
        ps = {
            TrailParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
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
                            v = "TrailSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -20, 0 },
                            max = { 20, 0 }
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -80,
                            aMax = -110,
                            rMin = 50,
                            rMax = 75,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 300 }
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
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "WALK",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 330
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "WALK",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 300
                        }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "EquipSprite",
                        off = { 2, -10 }
                    }, {
                        t = "SpriteRender",
                        name = "LegsSprite",
                        tint = "SKINORPANTS",
                        off = { 1, -7 }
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
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    slot = "CHESTITEM"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Mobility.GroundMove",
                        name = "TrailParticle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "TrailParticle"
                    } }
            }
        }
    },
    ["phainon_sword.xml"] = {
        sp = {
            s_phainon_sword = {
                s = "phainon_sword.png",
                w = 256,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_sparkle = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 28
            },
            s_energy = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 9
            },
            s_slash = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 1
            },
            s_impact = {
                s = "particles4.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 15
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_impact",
                sprite = "s_impact",
                auto = false,
                frames = { { 3, 15 }, { 4, 15 }, { 5, 15 } }
            } },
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
            PlayDefaultPunchAudio = true,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true
        },
        ps = {
            ps_sword_aura = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 5, -15 },
                            max = { 25, -20 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.08,
                            max = 0.15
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_sparkle"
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
                            kf = { { 0, 0.9 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.4,
                            max = 0.8
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.2
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -35 },
                            max = { 0, -25 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_energy_trail = {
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
                            min = 0.06,
                            max = 0.1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 10, -15 },
                            max = { 20, -20 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_energy"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.2
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.8 }, { 0.6, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.6, 0.6 },
                            max = { 0.9, 0.9 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.3, 0.3 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.7, 0.85, 1 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, 5 },
                            max = { 0, 12 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        } }
                }
            },
            ps_slash_odd = {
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
                            v = "s_slash"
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
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 2.2, 2.2 } }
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
            ps_slash_even = {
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
                            v = "s_slash"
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
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 2.2, 2.2 } }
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
            ps_hit_impact = {
                updateStage = "OnDamagedTile",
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
                            min = 8,
                            max = 12
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_impact"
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
                            v = 0.7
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
                            v = { 1.2, 1.2 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = { 0.3, 0.3 },
                            max = { 0.8, 0.8 }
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
                            rMax = 90,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { 0, 0 },
                            max = { 16, 16 }
                        } }
                }
            },
            ps_destroy_burst = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                            n = "sprite",
                            v = "s_sparkle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1.5, 1.5 }, { 1, 0.2, 0.2 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 20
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
                            rMin = 60,
                            rMax = 140,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_phainon_sword",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 19, 8 },
                        scale = { 0.35, 0.35 }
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
                            armAngle = 1200,
                            isAdditive = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 1000,
                            isAdditive = true
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hit_impact"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_destroy_burst"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_sword_aura"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP|WALK|FALL|JUMPDOUBLE",
                        name = "ps_energy_trail"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_slash_odd"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_slash_even"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_hit_impact"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_destroy_burst"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_sword_aura"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_energy_trail"
                    } }
            }
        },
        ts = {
            s = "particles9.png",
            FrameCount = 4,
            EndFrame = { 19, 22 }
        }
    },
    ["phainon_wings.xml"] = {
        sp = {
            s_wings_left = {
                s = "phainon_wings.png",
                w = 128,
                h = 128,
                fx = 0,
                fy = 0
            },
            s_wings_right = {
                s = "phainon_wings.png",
                w = 128,
                h = 128,
                fx = 1,
                fy = 1
            },
            s_sparkle = {
                s = "enigma_particles_small2.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 6
            },
            s_glow = {
                s = "enigma_particles3.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 2
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_equip_left",
                sprite = "s_wings_left",
                time = 300,
                loop = true,
                onState = "Action.Idle",
                frames = { { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump_left",
                sprite = "s_wings_left",
                time = 400,
                onState = "Action.Jump",
                frames = { { 1, 0 }, { 2, 0 }, { 3, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall_left",
                sprite = "s_wings_left",
                time = 300,
                loop = true,
                onState = "Action.Fall",
                frames = { { 2, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_equip_right",
                sprite = "s_wings_right",
                time = 300,
                loop = true,
                onState = "Action.Idle",
                frames = { { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump_right",
                sprite = "s_wings_right",
                time = 400,
                onState = "Action.Jump",
                frames = { { 2, 1 }, { 1, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall_right",
                sprite = "s_wings_right",
                time = 300,
                loop = true,
                onState = "Action.Fall",
                frames = { { 2, 1 }, { 0, 1 }, { 1, 1 } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_float_motion",
                sprite = "s_wings_left",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 3000,
                        scale = 3
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_glow_pulse",
                sprite = "s_glow",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 13, 2 } }
            }
        },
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
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            } },
        ps = {
            ps_wing_sparkles = {
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -20, -15 },
                            max = { 20, -25 }
                        }, {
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
                            v = 1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_sparkle"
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
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.8, 0.9, 1 }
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
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.2, 1.2 }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 1.5,
                            max = 2.5
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, -20 },
                            max = { 5, -30 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        } }
                }
            },
            ps_trail_left = {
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
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -18, -10 },
                            max = { -12, -20 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_sparkle"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.8, 0.8 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.3, 0.3 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.7, 0.85, 1 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, 5 },
                            max = { 0, 10 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -360,
                            max = 360
                        } }
                }
            },
            ps_trail_right = {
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
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 12, -10 },
                            max = { 18, -20 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_sparkle"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.8, 0.8 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.3, 0.3 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.7, 0.85, 1 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, 5 },
                            max = { 0, 10 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -360,
                            max = 360
                        } }
                }
            },
            ps_glow_aura = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -20 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1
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
                            v = "s_glow"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.6, 0.8, 1 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.2, 1.2 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.3 }, { 0.5, 0.5 }, { 1, 0.3 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 3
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
                            k = "Set",
                            n = "initialRotationRate",
                            v = 30
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_glow",
                        blend = "ADDITIVE",
                        off = { 0, -20 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wings_left",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -4, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wings_right",
                        align = "CENTER",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 1, -28 },
                        flip = { 1, 0 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_wing_sparkles"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_glow_aura"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP|FALL|WALK|JUMPDOUBLE",
                        name = "ps_trail_left"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP|FALL|WALK|JUMPDOUBLE",
                        name = "ps_trail_right"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_wing_sparkles"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_glow_aura"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_trail_left"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_trail_right"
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
    ["phantomqueensgirle.xml"] = {
        sp = {
            s_cape = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 9
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_cape",
                sprite = "s_cape",
                time = 700,
                loop = true,
                auto = true,
                frames = { { 0, 9 }, { 1, 9 }, { 2, 9 }, { 3, 9 }, { 4, 9 }, { 5, 9 }, { 6, 9 } }
            }, {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                time = 200,
                frames = { { 1, 0 }, { 3, 0 } }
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
            IncludeAllActions = true,
            ShouldHover = true
        },
        ps = {
            ps_trail = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Moving",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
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
                            v = 2
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -20, 0 },
                            max = { 20, 20 }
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
                            v = 1.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 230,
                            aMax = 310,
                            rMin = 5,
                            rMax = 25,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "gravityVector",
                            min = { 0, 15 },
                            max = { 0, 30 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -60,
                            max = 60
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_cape",
                        align = "CENTER",
                        off = { 0, -16 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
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
            }
        }
    },
    ["phoenixmantle.xml"] = {
        sp = {
            chestBackgroundSprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 5
            },
            chestForegroundSprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 16
            },
            emberSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 22
            },
            flameSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 22
            },
            speedLinesSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 22
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "MantleAnimation",
                sprite = "chestBackgroundSprite",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 } }
            }, {
                t = "SpriteAnimation",
                name = "emberAnimation",
                sprite = "emberSprite",
                time = 200,
                frames = { { 8, 22 }, { 9, 22 } }
            }, {
                t = "SpriteAnimation",
                name = "speedLinesAnimation",
                sprite = "speedLinesSprite",
                time = 200,
                frames = { { 10, 22 }, { 11, 22 } }
            } },
        sm = { {
                name = "IsPunching",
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
            }, {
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
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true,
            HasDeathParticles = true,
            IncludeAllActions = true,
            HideAvatarOnDeath = true
        },
        ps = {
            DeathParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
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
                            n = "particlesPerEmission",
                            v = 6
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "flameSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -30, -31 },
                            max = { 30, 31 }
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 2, 2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -25, -75 },
                            max = { 25, 20 }
                        } }
                }
            },
            EmberLeftParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -26 }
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
                            v = "emberSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -10 },
                            max = { 8, 12 }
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
            },
            EmberRightParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -26 }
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
                            v = "emberSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -10 },
                            max = { 8, 12 }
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
            },
            PunchParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        }, {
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
                            v = "speedLinesSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, 0 },
                            max = { 8, 0 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -50 },
                            max = { 0, -80 }
                        } }
                }
            },
            SpawnParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 160, -320 }
                        }, {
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
                            v = "flameSprite"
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
                            kf = { { 0, 2, 2 }, { 1, 3, 3 } }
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
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "IsPunching.True",
                        name = "PunchParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IsDying.False",
                        name = "EmberLeftParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "IsDying.False",
                        name = "EmberRightParticle"
                    } }
            },
            OnRespawned = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "SpawnParticle"
                    } }
            },
            OnKilled = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "DeathParticle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "SpawnParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "DeathParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "PunchParticle"
                    } }
            }
        }
    },
    ["phoenixparaglider.xml"] = {
        sp = {
            s_paraglider = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 0
            },
            s_strap = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 29
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_paraglider1",
                sprite = "s_paraglider",
                time = 200,
                loop = false,
                onState = "Motion.Takeoff",
                frames = { { 9, 0 }, { 10, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_paraglider2",
                sprite = "s_paraglider",
                time = 100,
                loop = false,
                onState = "Motion.Ground",
                frames = { { 8, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_paraglider3",
                sprite = "s_paraglider",
                time = 400,
                loop = true,
                onState = "Motion.Air",
                frames = { { 11, 0 }, { 12, 0 }, { 13, 0 }, { 14, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_paraglider4",
                sprite = "s_paraglider",
                time = 200,
                loop = false,
                onState = "Motion.Landing",
                frames = { { 10, 0 }, { 9, 0 } }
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
            }, {
                name = "Motion",
                states = { "Ground", "Takeoff", "Air", "Landing" },
                tr = { {
                        from = "Air",
                        to = "Landing",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Takeoff|Air|Landing",
                        to = "Ground",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Ground|Landing",
                        to = "Takeoff",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP"
                                }, {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    }, {
                        from = "Takeoff",
                        to = "Air",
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
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true
        },
        rr = {
            Update = {
                acts = { {
                        t = "Group",
                        onState = "Punch.False",
                        acts = { {
                                t = "AvatarTransform",
                                onState = "Motion.Takeoff",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    animTime = 200
                                },
                                curves = { {
                                        name = "Curve",
                                        kf = { { 0, 0 }, { 1, -145 } }
                                    } }
                            }, {
                                t = "AvatarTransform",
                                onState = "Motion.Air",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    armAngle = -145
                                }
                            } }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Takeoff",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 200
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 1, 145 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Air",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 145
                        }
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        useFixRot = true,
                        fixRot = 0,
                        off = { 0, -16 }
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
                        name = "s_paraglider",
                        useFixRot = true,
                        fixRot = 0,
                        off = { 1, -32 }
                    } }
            }
        }
    },
    ["pineappleguitar.xml"] = {
        sp = {
            s_item = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 28
            },
            s_note = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 1
            }
        },
        an = { {
                t = "CurveAnimationFloat",
                name = "a_footExtend",
                time = 600,
                loop = true,
                onState = "Dance.Yes",
                curves = { {
                        name = "footOffset",
                        kf = { { 0, -2 }, { 0.5, 1 }, { 1, -2 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_note",
                sprite = "s_note",
                time = 200,
                frames = { { 10, 1 }, { 11, 1 } }
            } },
        sm = { {
                name = "Dance",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "DANCE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_FLOSS",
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
                                    v = "DANCE"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_FLOSS"
                                } }
                        }
                    } }
            } },
        opt = {
            IncludeAllActions = true,
            IsFacingChangeDisabled = false,
            RenderFrontArmInTheFront = true,
            RenderFrontArmInfected = true,
            DefaultRenderMannequinHandItem = false
        },
        var = {
            ["item.Rotation"] = -25,
            footOffset = 0,
            rotation = -25,
            facingVariable = { 1, 1, 1 },
            ["item.Translation"] = { 8, -1, 0 }
        },
        ps = {
            ps_note = {
                updateStage = "AddClothingParticles",
                updateState = "Dance.Yes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -26 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_note"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 5, 0 }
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
                            kf = { { 0, 1, 1 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2.5
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, -15 },
                            max = { 20, -25 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -60,
                            max = 60
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "rotation",
                        rhs = "item.Rotation",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "rotation",
                        rhs = "facingVariable.x",
                        op = "Multiply"
                    }, {
                        t = "Group",
                        onState = "Dance.Yes",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "FootPosition",
                                sets = {
                                    foot1y = "footOffset",
                                    foot2y = "footOffset"
                                }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    armAngle = -90
                                }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    pulseArmScale = 12,
                                    pulseArmRate = 500,
                                    armAngle = -40
                                }
                            }, {
                                t = "AvatarTransform",
                                cls = "Emotion",
                                sets = {
                                    emotion = "CHILLED|CHILLED2",
                                    interval = 1000
                                }
                            }, {
                                t = "MusicSource",
                                MusicFile = "audio/mp3/hula.mp3"
                            } }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "Group",
                        onState = "Dance.Yes",
                        acts = { {
                                t = "Rotate",
                                v = "rotation",
                                force = true
                            }, {
                                t = "Translate",
                                v = "item.Translation"
                            }, {
                                t = "SpriteRender",
                                name = "s_item",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    }, {
                        t = "Group",
                        onState = "Dance.No",
                        acts = { {
                                t = "Translate",
                                v = { 9, -1, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_item",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    } }
            }
        }
    },
    ["pipajingsinstrument.xml"] = {
        sp = {
            s_chest = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 23
            },
            s_lute = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 30
            },
            s_luteTrail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 30
            },
            s_luteTrailMusic = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 30
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_luteTrail",
                sprite = "s_luteTrail",
                time = 300,
                loop = true,
                frames = { { 20, 30 }, { 21, 30 }, { 22, 30 } }
            }, {
                t = "SpriteAnimation",
                name = "a_luteTrailMusic",
                sprite = "s_luteTrailMusic",
                frames = { { 18, 30 }, { 19, 30 } }
            }, {
                t = "CurveAnimationFloat",
                name = "lute_angle_rotation",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "lute_angle",
                        kf = { { 0, -45 }, { 0.5, 45 }, { 1, -45 } }
                    } }
            } },
        sm = { {
                name = "Action",
                states = { "None", "Punch", "Dance" },
                tr = { {
                        from = "None|Dance",
                        to = "Punch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsDancing",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Punch|None",
                        to = "Dance",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsDancing",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Punch|Dance",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsDancing",
                                    v = false
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true
        },
        var = {
            lute_angle = 0
        },
        ps = {
            ps_lute = {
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
                            v = "s_lute"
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
                            v = 0.06
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "lute_angle"
                        } }
                }
            },
            ps_luteTrail = {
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
                            v = "s_luteTrail"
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
            },
            ps_luteTrailMusic = {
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_luteTrailMusic"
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
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialRotationRate",
                            kf = { { 0, 15 }, { 1, 5 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -45,
                            max = 45
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = -45,
                            max = 45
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
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -5 },
                            max = { 0, -20 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "MusicSource",
                        onState = "Action.Punch",
                        MusicFile = "audio/aibellharp.wav",
                        FadeOutTimeMs = 100
                    }, {
                        t = "MusicSource",
                        onState = "Action.Dance",
                        MusicFile = "audio/mp3/panflutemelody.mp3",
                        FadeOutTimeMs = 100
                    } }
            },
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
                        name = "ps_lute"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_luteTrail"
                    }, {
                        t = "ParticleSystemRender",
                        onState = "Action.Dance",
                        name = "ps_luteTrailMusic"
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
                        name = "ps_luteTrail"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Action.Dance",
                        name = "ps_luteTrailMusic"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_lute"
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Action.Punch",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_chest",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["pogostick.xml"] = {
        sp = {
            s_pogoFoot = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 22
            },
            s_pogoStick = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 22
            }
        },
        an = { {
                t = "CurveAnimationFloat",
                name = "a_Offset",
                time = 700,
                loop = true,
                onState = "MotionY.No",
                curves = { {
                        name = "ClothingOffsetFromShoes",
                        kf = { { 0, 0 }, { 0.07, 0 }, { 0.25, -15 }, { 0.5, -18 }, { 0.75, -15 }, { 0.93, 0 }, { 1, 0 } }
                    } }
            }, {
                t = "CurveAnimationVec3",
                name = "a_PoleOffset",
                time = 700,
                loop = true,
                onState = "MotionY.No",
                curves = { {
                        name = "poleOffset",
                        kf = { { 0, 0, -4.5, 0 }, { 0.05, 0, -4, 0 }, { 0.25, 0, 1, 0 }, { 0.5, 0, 1.5, 0 }, { 0.75, 0, 1, 0 }, { 0.95, 0, -4, 0 }, { 1, 0, -4.5, 0 } }
                    } }
            }, {
                t = "CurveAnimationFloat",
                name = "a_OffsetAir",
                time = 700,
                loop = true,
                onState = "MotionY.Yes",
                curves = { {
                        name = "ClothingOffsetFromShoes",
                        kf = { { 0, 0 } }
                    } }
            } },
        sm = { {
                name = "MotionY",
                states = { "No", "Yes", "Mannequin" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        from = "No|Yes",
                        to = "Mannequin",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    } }
            } },
        opt = {
            ClothingOffsetFromShoes = -5,
            UserNameOffset = 14,
            IgnorePunchTypeCheck = true,
            RenderBackArmInTheFront = false
        },
        var = {
            ClothingOffsetFromShoes = 0,
            poleScale = { 1, 0.3, 1 },
            poleOffset = { 0, 0, 0 }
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
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                onState = "MotionY.No",
                                v = "poleOffset"
                            }, {
                                t = "Scale",
                                v = "poleScale"
                            }, {
                                t = "SpriteRender",
                                name = "s_pogoStick",
                                align = "UPPER_CENTER"
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_pogoFoot",
                        align = "UPPER_CENTER",
                        off = { 1, -8 }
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
                            armAngle = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -20
                        }
                    } }
            }
        }
    },
    ["pollux_dragon.xml"] = {
        sp = {
            s_Pet_head = {
                s = "pollux_dragon.png",
                w = 64,
                h = 48,
                fx = 1,
                fy = 0
            },
            s_Pet_back = {
                s = "pollux_dragon.png",
                w = 64,
                h = 48,
                fx = 0,
                fy = 0
            },
            s_Pet_wing = {
                s = "pollux_dragon.png",
                w = 64,
                h = 48,
                fx = 2,
                fy = 1
            },
            dragon_fire = {
                s = "pollux_dragon.png",
                w = 64,
                h = 48,
                fx = 0,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_dragon_head",
                sprite = "s_Pet_head",
                time = 700,
                loop = true,
                auto = true,
                frames = { { 1, 0 }, { 3, 0 }, { 5, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_dragon_back",
                sprite = "s_Pet_back",
                time = 700,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 2, 0 }, { 4, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_dragon_wing",
                sprite = "s_Pet_wing",
                time = 700,
                loop = true,
                auto = true,
                frames = { { 2, 1 }, { 3, 1 }, { 4, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_dragon_punch_head",
                sprite = "s_Pet_head",
                time = 700,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 1, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_dragon_punch_back",
                sprite = "s_Pet_back",
                time = 700,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 1 } }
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
            NeedRenderPet = true,
            IgnoreDefaultDamagedTileEffect = false,
            IgnoreDefaultDestroyedTileEffect = false,
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            PetOffsetDuplication = { 0, 0 }
        },
        var = {
            projectile_angle = 0,
            projectile_offset = { 0, 0 }
        },
        ps = {
            ps_punchProjectile = {
                updateStage = "RenderPet",
                updateState = "Motion.Punch",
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
                            v = { 14, -14 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "dragon_fire"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 1 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1.1, 1.1 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -3, -13 },
                            max = { 3, 13 }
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
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_punchSmoke = {
                em = {
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.01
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
                            v = 2
                        }, {
                            k = "Set",
                            n = "delay",
                            v = -0.25
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "dragon_fire"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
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
                            k = "Set",
                            n = "initialAngle",
                            v = 180
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.6, 0.6 }, { 1, 0.05, 0.05 } }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 60,
                            rMax = 80,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            }
        },
        rr = {
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Pet_head",
                        align = "DOWN_CENTER",
                        off = { 0, 11 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Pet_back",
                        align = "DOWN_CENTER",
                        off = { -48, 11 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Pet_wing",
                        align = "DOWN_CENTER",
                        off = { -24, 8 }
                    } }
            },
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onAction = "PUNCH",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 1700,
                            isAdditive = true,
                            pointTowardsPunchTarget = true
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
    ["popdemonsridingtiger.xml"] = {
        sp = {
            s_equipBack = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 24
            },
            s_equipFront = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 25
            },
            s_jump = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 8
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idleBack",
                sprite = "s_equipBack",
                time = 400,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 5, 24 }, { 6, 24 }, { 7, 24 }, { 8, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_moveBack",
                sprite = "s_equipBack",
                time = 400,
                loop = true,
                onState = "Motion.Move",
                frames = { { 9, 24 }, { 10, 24 }, { 11, 24 }, { 12, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jumpBack",
                sprite = "s_equipBack",
                time = 100,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 13, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fallBack",
                sprite = "s_equipBack",
                time = 100,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 14, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_idleFront",
                sprite = "s_equipFront",
                time = 400,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 5, 25 }, { 6, 25 }, { 7, 25 }, { 8, 25 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_moveFront",
                sprite = "s_equipFront",
                time = 400,
                loop = true,
                onState = "Motion.Move",
                frames = { { 9, 25 }, { 10, 25 }, { 11, 25 }, { 12, 25 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jumpFront",
                sprite = "s_equipFront",
                time = 100,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 13, 25 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fallFront",
                sprite = "s_equipFront",
                time = 100,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 14, 25 } }
            }
        },
        sm = { {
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
            } },
        opt = {
            IsToRenderPants = true,
            IgnorePunchTypeCheck = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            ClothingOffsetFromShoes = -7,
            UserNameOffset = 11,
            IsHorse = true
        },
        ps = {
            ps_jumpParticlesRight = {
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
                            n = "offset",
                            v = { 16, 16 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jump"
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
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        } }
                }
            },
            ps_jumpParticlesLeft = {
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
                            n = "offset",
                            v = { -6, 16 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jump"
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
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_equipBack",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 2, 8 }
                    }, {
                        t = "SpriteRender",
                        name = "s_equipFront",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 2, 8 }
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
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpParticlesLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpParticlesRight"
                    } }
            }
        }
    },
    ["popidolsshinkal.xml"] = {
        sp = {
            Sprite172 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 2
            },
            Sprite286 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 10
            },
            Sprite365 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 10
            },
            Sprite478 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 2
            },
            Sprite489 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 2
            },
            Sprite495 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 2
            },
            Sprite501 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 2
            },
            Sprite507 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 2
            },
            Sprite513 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 2
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "Animation173",
                sprite = "Sprite172",
                time = 3200,
                loop = false,
                auto = false,
                frames = { { 7, 2 }, { 6, 2 }, { 5, 2 }, { 4, 2 }, { 3, 2 }, { 2, 2 }, { 1, 2 }, { 0, 2 } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "Animation691",
                sprite = "Sprite478",
                auto = true,
                params = { {
                        name = "pos",
                        offset = 0,
                        period = 1000,
                        scale = -1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "Animation701",
                sprite = "Sprite489",
                auto = true,
                params = { {
                        name = "pos",
                        offset = 0,
                        period = 1000,
                        scale = -1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "Animation711",
                sprite = "Sprite495",
                auto = true,
                params = { {
                        name = "pos",
                        offset = 0,
                        period = 1000,
                        scale = -1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "Animation721",
                sprite = "Sprite501",
                auto = true,
                params = { {
                        name = "pos",
                        offset = 0,
                        period = 1000,
                        scale = -1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "Animation731",
                sprite = "Sprite507",
                auto = true,
                params = { {
                        name = "pos",
                        offset = 0,
                        period = 1000,
                        scale = -1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "Animation741",
                sprite = "Sprite513",
                auto = true,
                params = { {
                        name = "pos",
                        offset = 0,
                        period = 1000,
                        scale = -1
                    } }
            }
        },
        opt = {
            AdditionalClothingOffset = 0,
            AllowChangePunchType = false,
            ClothingOffsetFromShoes = 0,
            DefaultRenderMannequinHandItem = false,
            DisableDefaultAncestralParticleEffects = false,
            DisableWalkAnimation = false,
            EnableBobbingOffset = false,
            HasDeathParticles = false,
            HideAngelOnDeath = false,
            HideAvatarOnDeath = false,
            HideParticlesOnSleepingInBed = false,
            HideParticlesOnTheaterSeat = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = true,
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
        var = {
            projectile_angle = 0,
            projectile_offset = { 0, 0 }
        },
        ps = {
            PS151 = {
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
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.75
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
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitStart",
                            v = -0.2
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 3.9
                        }, {
                            k = "Set",
                            n = "orbitPeriod",
                            v = 3.8
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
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
                            v = 4
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite172"
                        } }
                }
            },
            PS252 = {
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
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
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
                            n = "targetPosOffset",
                            min = { -12, -12 },
                            max = { 12, 12 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite286"
                        } }
                }
            },
            PS333 = {
                em = {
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
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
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
                            n = "initialScale",
                            v = { 1, 1 }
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
                            n = "offset",
                            src = "projectile_offset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "projectile_angle"
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "Sprite365"
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "PS151"
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "PS252"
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
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 300
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 180 }, { 1, 540 } }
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
                        name = "PS333"
                    } }
            },
            RenderInFront = {
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                force = false,
                                v = { 21, -32, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "Sprite478",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                force = false,
                                v = { 20, -20, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "Sprite489",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                force = false,
                                v = { 12, -10, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "Sprite495",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                force = false,
                                v = { -3, -5, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "Sprite501",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                force = false,
                                v = { -18, -5, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "Sprite507",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                force = false,
                                v = { -18, -16, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "Sprite513",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    }
                }
            }
        }
    },
    ["poprebelsgokdo.xml"] = {
        sp = {
            s_hit = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 15
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 19
            },
            s_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 19
            },
            s_staff = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 5,
                fy = 12
            },
            s_staffGlow = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 6,
                fy = 12
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_slash",
                sprite = "s_slash",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 3, 19 }, { 4, 19 } }
            }, {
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
                t = "SpriteCurveAnimation",
                name = "a_staffGlow",
                sprite = "s_staffGlow",
                time = 3000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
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
                frames = { { 14, 15 }, { 11, 15 }, { 12, 15 }, { 13, 15 } }
            } },
        sm = { {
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
            }, {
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
                            v = 0.4
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            p_pumch2 = {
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
            },
            p_pumch2Left = {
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
                            k = "Set",
                            n = "flipY",
                            v = true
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
            p_punchLeft = {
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
                            n = "flipY",
                            v = true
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
            },
            ps_punchSlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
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
                            n = "sprite",
                            v = "s_slash"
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
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_punchSlash"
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
                                off = { 3, 4 },
                                flip = { 1, 1 }
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Right",
                                name = "s_staff",
                                align = "CENTER",
                                off = { 3, 4 }
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Left",
                                name = "s_staffGlow",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 3, 4 },
                                flip = { 1, 1 }
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Right",
                                name = "s_staffGlow",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 3, 4 }
                            }, {
                                t = "Group",
                                onState = "Facing.Right",
                                acts = { {
                                        t = "ParticleSystemUpdate",
                                        name = "p_punch"
                                    }, {
                                        t = "ParticleSystemRender",
                                        name = "p_punch"
                                    } }
                            }, {
                                t = "Group",
                                onState = "Facing.Left",
                                acts = { {
                                        t = "ParticleSystemUpdate",
                                        name = "p_punchLeft"
                                    }, {
                                        t = "ParticleSystemRender",
                                        name = "p_punchLeft"
                                    } }
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_staff",
                                align = "CENTER",
                                rotOff = true,
                                off = { 0, 3 },
                                rotPt = { 0, 1 }
                            }, {
                                t = "SpriteRender",
                                name = "s_staffGlow",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                rotOff = true,
                                off = { 0, 3 },
                                rotPt = { 0, 1 }
                            } }
                    }
                }
            }
        }
    },
    ["portableparty.xml"] = {
        sp = {
            s_straps = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 5
            },
            s_speaker = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 5
            },
            s_jumpRing = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 5
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_speaker",
                sprite = "s_speaker",
                time = 1000,
                loop = true,
                auto = false,
                onState = "PlayerAction.Idle",
                frames = { { 23, 5 } }
            }, {
                t = "SpriteAnimation",
                name = "a_speakerPunch",
                sprite = "s_speaker",
                time = 1200,
                loop = true,
                auto = false,
                onState = "PlayerAction.Punch|PlayerAction.Dance",
                frames = { { 23, 5 }, { 24, 5 }, { 25, 5 }, { 26, 5 }, { 24, 5 }, { 25, 5 } }
            }, {
                t = "SpriteAnimation",
                name = "a_speakerJump",
                sprite = "s_speaker",
                time = 1200,
                loop = false,
                auto = false,
                onState = "PlayerAction.Jump|PlayerAction.DJump",
                frames = { { 23, 5 }, { 24, 5 }, { 25, 5 }, { 26, 5 }, { 24, 5 }, { 25, 5 } }
            } },
        sm = { {
                name = "PlayerAction",
                states = { "Idle", "Punch", "Dance", "Jump", "DJump" },
                tr = { {
                        from = "Punch|Dance|Jump|DJump",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsDancing",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Idle|Dance|Jump|DJump",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Idle|Punch|Jump|DJump",
                        to = "Dance",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsDancing",
                                    v = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Idle|Punch|Dance",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "JUMPSTART"
                                } }
                        }
                    }, {
                        from = "Jump",
                        to = "DJump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            PlayDefaultPunchAudio = false
        },
        ps = {
            ps_jumpHeartsLeft = {
                renderStage = "RenderChestItem",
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
                            v = { -18, 30 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpRing"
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
                            v = { 0, -25 }
                        }, {
                            k = "Increment",
                            n = "worldPos"
                        } }
                }
            },
            ps_jumpHeartsRight = {
                renderStage = "RenderChestItem",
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
                            v = { 18, 30 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpRing"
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
                            v = { 0, -25 }
                        }, {
                            k = "Increment",
                            n = "worldPos"
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "MusicSource",
                        onState = "PlayerAction.Punch|PlayerAction.Dance",
                        ItemID = "ITEM_ID_PORTABLE_PARTY",
                        FadeOutTimeMs = 500
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_straps",
                        align = "DOWN_CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpHeartsLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpHeartsRight"
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_speaker",
                        align = "DOWN_CENTER",
                        blend = "NORMAL",
                        shadow = true,
                        off = { -16, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_speaker",
                        align = "DOWN_CENTER",
                        blend = "NORMAL",
                        shadow = true,
                        off = { 16, 0 }
                    } }
            }
        }
    },
    ["priapedang.xml"] = {
        sp = {
            blade = {
                s = "priapedang.png",
                w = 200,
                h = 180
            },
            p_effect = {
                s = "efekpedang.png",
                w = 96,
                h = 96,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "blade_idle",
                sprite = "blade",
                time = 7000,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "blade_walk",
                sprite = "blade",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "blade_jump",
                sprite = "blade",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 1, 2 }, { 2, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "blade_fall",
                sprite = "blade",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 3, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "blade_punch",
                sprite = "blade",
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
                        name = "blade",
                        align = "DOWN_CENTER",
                        off = { 0, 0 },
                        scale = { 0.6, 0.6 }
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
    ["primalbow.xml"] = {
        sp = {
            s_bow = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 13
            },
            s_glove = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 20
            },
            s_quiver = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32
            },
            s_strap = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 20
            },
            s_arrow = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_tileArrow = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_ember = {
                s = "particles11.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_arrow",
                sprite = "s_arrow",
                frames = { { 7, 26 }, { 8, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "a_ember",
                sprite = "s_ember",
                frames = { { 5, 26 }, { 6, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "a_quiverIdle",
                sprite = "s_quiver",
                time = 100,
                loop = true,
                onState = "Punch.False",
                frames = { { 25, 20 } }
            }, {
                t = "SpriteAnimation",
                name = "a_quiverPunch",
                sprite = "s_quiver",
                time = 1000,
                loop = true,
                onState = "Punch.True",
                frames = { { 25, 21 }, { 26, 21 }, { 27, 21 }, { 28, 21 }, { 29, 21 } }
            }, {
                t = "SpriteAnimation",
                name = "a_tileArrow",
                sprite = "s_tileArrow",
                time = 1100,
                frames = { { 17, 27 }, { 7, 27 }, { 8, 27 }, { 9, 27 }, { 10, 27 }, { 11, 27 }, { 12, 27 }, { 13, 27 }, { 14, 27 }, { 15, 27 }, { 16, 27 } }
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
                            v = "s_arrow"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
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
                            v = "s_tileArrow"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.1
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
            ps_hitEmbers = {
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
                            v = "s_ember"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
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
                            aMin = 45,
                            aMax = 315,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            },
            ps_destroyEmbers = {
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
                            v = "s_ember"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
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
                            aMin = 45,
                            aMax = 315,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            RenderBackArm = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_quiver",
                        useFixRot = true,
                        fixRot = 0,
                        off = { 0.5, -16 }
                    } }
            },
            RenderFrontArm = {
                val = "playerCenter",
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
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
                        off = { -4, -1 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_glove",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -3, 11 },
                        rotPt = { 0, 1 }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_glove",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true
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
                        name = "ps_hitEmbers"
                    } }
            },
            OnDestroyedTile = {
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
                        name = "ps_destroyEmbers"
                    } }
            }
        }
    },
    ["primalspirit.xml"] = {
        sp = {
            s_animal = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 6
            },
            s_animal_punch = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 7
            },
            s_back_cloud = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 5
            },
            s_front_cloud = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 5
            },
            s_front_cloud_punch = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            },
            s_god_rays = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 2,
                fy = 10
            },
            s_necklace = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 16
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "a_back_cloud_spin",
                sprite = "s_back_cloud",
                time = 15000,
                loop = true,
                auto = true,
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 }, { 1, 360 } }
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_animal_Stretch",
                sprite = "s_animal",
                loop = true,
                auto = true,
                params = { {
                        name = "scale.x",
                        offset = 1,
                        period = 3000,
                        scale = 0.1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_animal_Stretchy",
                sprite = "s_animal",
                loop = true,
                auto = true,
                params = { {
                        name = "scale.y",
                        offset = 1,
                        period = 4500,
                        scale = 0.1
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_animal",
                sprite = "s_animal",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 4, 6 }, { 5, 6 }, { 6, 6 }, { 7, 6 }, { 8, 6 }, { 9, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_back_cloud",
                sprite = "s_back_cloud",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 0, 9 }, { 1, 9 }, { 2, 9 }, { 3, 9 }, { 4, 9 }, { 5, 9 }, { 6, 9 }, { 7, 9 }, { 8, 9 }, { 9, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front_cloud",
                sprite = "s_front_cloud",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 }, { 9, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front_cloud_punch",
                sprite = "s_front_cloud_punch",
                time = 1000,
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 }, { 7, 4 }, { 8, 4 }, { 9, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_god_rays",
                sprite = "s_god_rays",
                time = 200,
                loop = true,
                auto = true,
                frames = { { 2, 10 }, { 3, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_animal_punch",
                sprite = "s_animal_punch",
                time = 500,
                loop = true,
                onState = "Action1.Punch",
                frames = { { 3, 7 }, { 4, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 } }
            }
        },
        sm = { {
                name = "Action1",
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
            UserNameOffset = 30
        },
        ps = {
            ps_front_cloud = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 3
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
                            v = "s_front_cloud"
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
                            kf = { { 0, 0 }, { 0.1, 0.6 }, { 0.9, 0.6 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.8, 0.8 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 10
                        }, {
                            k = "Curve",
                            n = "initialRotationRate",
                            kf = { { 0, 6 }, { 1, 12 } }
                        } }
                }
            },
            ps_front_cloud_punch = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 3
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
                            v = "s_front_cloud_punch"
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
                            kf = { { 0, 0 }, { 0.1, 0.6 }, { 0.9, 0.6 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 0.9, 0.8, 0.8 }, { 1, 0.8, 0.8 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 10
                        }, {
                            k = "Curve",
                            n = "initialRotationRate",
                            kf = { { 0, 6 }, { 1, 12 } }
                        } }
                }
            },
            ps_god_rays = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_god_rays"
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
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.3 }, { 0.5, 0.3 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -75,
                            max = 75
                        } }
                }
            }
        },
        rr = {
            RenderBehind = {
                val = "playerCenter",
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_back_cloud",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -52 },
                        scale = { 0.6, 0.6 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Action1.None",
                        name = "s_animal",
                        blend = "ADDITIVE",
                        shadow = false,
                        off = { -1, -48 },
                        scale = { 0.3, 0.3 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Action1.Punch",
                        name = "s_animal_punch",
                        blend = "ADDITIVE",
                        shadow = false,
                        off = { -1, -48 },
                        scale = { 0.3, 0.3 }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PLAYER_SHADOW"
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
                        t = "ParticleSystemRender",
                        onState = "Action1.None",
                        name = "ps_front_cloud"
                    },
                    {
                        t = "ParticleSystemRender",
                        onState = "Action1.Punch",
                        name = "ps_front_cloud_punch"
                    },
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
                        t = "ParticleSystemRender",
                        name = "ps_god_rays"
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_front_cloud",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -52 },
                        scale = { 0.6, 0.6 }
                    }
                }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_necklace",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            }
        }
    },
    ["priyaschakram.xml"] = {
        sp = {
            s_discBack = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 8
            },
            s_discFront = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 8
            },
            s_projectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 16
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 16
            }
        },
        an = {
            {
                t = "InterpolationVec3Animation",
                name = "a_punchStart3f",
                time = 500,
                onState = "PunchAnim.Start",
                var = "calculatedPos3f",
                tVar = "target.pos.3f"
            },
            {
                t = "InterpolationVec3Animation",
                name = "a_punchContinue3f",
                time = 30,
                loop = true,
                onState = "PunchAnim.Continue",
                var = "calculatedPos3f",
                tVar = "target.pos.3f"
            },
            {
                t = "InterpolationVec3Animation",
                name = "a_punchEnd3f",
                time = 250,
                onState = "PunchAnim.End",
                var = "calculatedPos3f",
                tVar = "context.pos.3f"
            },
            {
                t = "InterpolationVec3Animation",
                name = "a_asdfStart",
                time = 500,
                onState = "PunchAnim.Start",
                var = "chakram.Offset",
                tVal = { 0, 0, 0 }
            },
            {
                t = "InterpolationVec3Animation",
                name = "a_dfyjrtEnd",
                time = 250,
                onState = "PunchAnim.End",
                var = "chakram.Offset",
                tVal = { 0, -8, 0 }
            },
            {
                t = "CurveAnimationVec4",
                name = "a_chakramRotationRight4f",
                time = 250,
                loop = true,
                onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                facing = "RIGHT",
                curves = { {
                        name = "chakramAngle4f",
                        kf = { { 0, 0, 0, 0, 1 }, { 1, 360, 0, 0, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec4",
                name = "a_chakramRotationLeft4f",
                time = 250,
                loop = true,
                onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                facing = "LEFT",
                curves = { {
                        name = "chakramAngle4f",
                        kf = { { 0, 0, 0, 0, 1 }, { 1, -360, 0, 0, 1 } }
                    } }
            }
        },
        sm = { {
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
            } },
        opt = {
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInTheFront = true,
            RenderBackArmAfterItem = true
        },
        var = {
            ["context.pos.3f"] = { 0, 0, 0 },
            ["target.pos.3f"] = { 0, 0, 0 },
            calculatedPos3f = { 0, 0, 0 },
            finalPos3f = { 0, 0, 0 },
            chakramAngle4f = { 0, 0, 0, 1 },
            chakramAngle = 0,
            chakramAngle1 = 0,
            ["Player.GetFacing"] = 0,
            ["chakram.Offset"] = { 0, 0, 0 },
            ["chakram.velocity.original"] = { 50, 50 },
            ["chakram.velocity.final"] = { 50, 50 }
        },
        ps = {
            punch_particle = {
                renderStage = "RenderHandItem",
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
                            n = "inSpecificOrder",
                            v = true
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
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "chakramAngle"
                        } }
                }
            },
            punch_particle1 = {
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 100
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.01
                        } }
                },
                pt = {
                    VelocityRelativeToParticleAngle = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "angRelativeToEmitter",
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
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "chakramAngle"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            src = "chakram.velocity.final"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            },
            punch_particle2 = {
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 100
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.01
                        } }
                },
                pt = {
                    VelocityRelativeToParticleAngle = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Set",
                            n = "angRelativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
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
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "chakramAngle1"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            src = "chakram.velocity.final"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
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
                acts = {
                    {
                        t = "ArithmethicOperation",
                        onState = "PunchAnim.Off",
                        lhs = "calculatedPos3f",
                        rhs = "context.pos.3f",
                        op = "Set"
                    },
                    {
                        t = "Group",
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        acts = {
                            {
                                t = "ArithmethicOperation",
                                lhs = "finalPos3f",
                                rhs = "calculatedPos3f",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "chakramAngle",
                                rhs = "chakramAngle4f.x",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "finalPos3f",
                                rhs = "context.pos.3f",
                                op = "Substract"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "finalPos3f.x",
                                rhs = "Player.GetFacing",
                                op = "Multiply"
                            },
                            {
                                t = "Translate",
                                v = "finalPos3f"
                            },
                            {
                                t = "Translate",
                                v = "chakram.Offset"
                            },
                            {
                                t = "Rotate",
                                v = "chakramAngle4f"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "chakramAngle1",
                                rhs = "chakramAngle",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "chakramAngle1",
                                rhs = "180",
                                op = "Add"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "chakramAngle",
                                rhs = "Player.GetFacing",
                                op = "Multiply"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "chakramAngle1",
                                rhs = "Player.GetFacing",
                                op = "Multiply"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "chakram.velocity.final",
                                rhs = "chakram.velocity.original",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "chakram.velocity.final",
                                rhs = "Player.GetFacing",
                                op = "Multiply"
                            },
                            {
                                t = "ParticleSystemUpdate",
                                name = "punch_particle"
                            },
                            {
                                t = "Translate",
                                v = { 8, 0, 0 }
                            },
                            {
                                t = "ParticleSystemUpdate",
                                name = "punch_particle1"
                            },
                            {
                                t = "Translate",
                                v = { -16, 0, 0 }
                            },
                            {
                                t = "ParticleSystemUpdate",
                                name = "punch_particle2"
                            }
                        }
                    }
                }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "PunchAnim.Off",
                        name = "s_discFront",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true,
                        rotOff = true,
                        off = { 0.3, 16.3 },
                        rotPt = { 0, 1 }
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
                        onState = "PunchAnim.Off",
                        name = "s_discBack",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true,
                        rotOff = true,
                        off = { -2.8, 11.3 },
                        rotPt = { 1, 1 }
                    } }
            }
        }
    },
    ["pumpkincarriage.xml"] = {
        sp = {
            foot1_Sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64
            },
            glowingFace_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 28
            },
            SmokeSprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "smokeAnim",
                sprite = "SmokeSprite",
                time = 100,
                frames = { { 7, 28 }, { 8, 28 } }
            }, {
                t = "SpriteAnimation",
                name = "foot1_Idle",
                sprite = "foot1_Sprite",
                time = 100,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 14, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "foot1_Walk",
                sprite = "foot1_Sprite",
                time = 200,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 14, 10 }, { 15, 10 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "hat",
                sprite = "glowingFace_Sprite",
                time = 2000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.4 }, { 0.2, 0.6 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0.4 } }
                    } }
            } },
        sm = { {
                name = "Motion",
                states = { "None", "Idle", "Moving" },
                tr = { {
                        from = "Idle|Moving",
                        to = "None",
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
                    }, {
                        from = "None|Moving",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsSitting",
                                    v = false
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = false
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    op = "NotEqual",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "None|Idle",
                        to = "Moving",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsSitting",
                                    v = false
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = false
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    op = "NotEqual",
                                    slot = "SHIRT"
                                }, {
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
            JumpEndStateRange = 100,
            ClothingOffsetFromShoes = -15,
            IsRidingBird = true,
            IsVehicle = true,
            UserNameOffset = 15,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false
        },
        ps = {
            SmokeTrailLeftTrail = {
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
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 10 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0 },
                            max = { 2, 0 }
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
                            kf = { { 0, 1 }, { 0.2, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -60,
                            max = -90
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            SmokeTrailRightTrail = {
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
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 13.5, 12 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0 },
                            max = { 6, 0 }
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
                            kf = { { 0, 1 }, { 0.2, 1 }, { 0.4, 0.8 }, { 0.6, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 40,
                            max = 60
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -60,
                            max = -90
                        } }
                }
            },
            SmokeTrailLeftUpTrail = {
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
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 3, 3 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0 },
                            max = { 2, 0 }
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
                            kf = { { 0, 1 }, { 0.2, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -60,
                            max = -90
                        } }
                }
            },
            SmokeTrailRightUpTrail = {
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
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 18, 0 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0 },
                            max = { 6, 0 }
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
                            kf = { { 0, 1 }, { 0.2, 1 }, { 0.4, 0.8 }, { 0.6, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -60,
                            max = -90
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            SmokeTrailLeft = {
                em = {
                    p = { {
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
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 10 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0 },
                            max = { 2, 0 }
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
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -40,
                            max = -60
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 40,
                            aMax = 80,
                            rMin = -1.25,
                            rMax = -1.5,
                            useFacing = false
                        } }
                }
            },
            SmokeTrailRight = {
                em = {
                    p = { {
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
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 13.5, 12 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 0, 0 }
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
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.4, 0.8 }, { 0.6, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 40,
                            max = 60
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -40,
                            aMax = -80,
                            rMin = 1.25,
                            rMax = 1.5,
                            useFacing = false
                        } }
                }
            },
            SmokeTrailLeftUp = {
                em = {
                    p = { {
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
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 3, 3 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0 },
                            max = { 2, 0 }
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
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -40,
                            max = -60
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 40,
                            aMax = 80,
                            rMin = -1.25,
                            rMax = -1.5,
                            useFacing = false
                        } }
                }
            },
            SmokeTrailRightUp = {
                em = {
                    p = { {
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
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 13.5, 3 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "SmokeSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 0, 0 }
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
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.4, 0.8 }, { 0.6, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 0.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 40,
                            max = 60
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -40,
                            aMax = -80,
                            rMin = 1.25,
                            rMax = 1.5,
                            useFacing = false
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
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Idle",
                        name = "SmokeTrailLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Idle",
                        name = "SmokeTrailRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Idle",
                        name = "SmokeTrailLeftUp"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Idle",
                        name = "SmokeTrailRightUp"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Moving",
                        name = "SmokeTrailLeftTrail"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Moving",
                        name = "SmokeTrailRightTrail"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Moving",
                        name = "SmokeTrailLeftUpTrail"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Moving",
                        name = "SmokeTrailRightUpTrail"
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
                    }, {
                        t = "SpriteRender",
                        name = "foot1_Sprite",
                        shadow = true,
                        off = { 0, -14 }
                    }, {
                        t = "SpriteRender",
                        name = "glowingFace_Sprite",
                        shadow = false,
                        off = { 7, 3.2 }
                    } }
            }
        }
    },
    ["puppetmaster.xml"] = {
        sp = {
            Sprite10 = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 8
            }
        },
        an = { {
                t = "CurveAnimationVec4",
                name = "anim_hand_rotate",
                time = 300,
                loop = true,
                auto = true,
                curves = { {
                        name = "move.hand.rotate",
                        kf = { { 0, 8, 0, 0, 1 }, { 0.5, 12, 0, 0, 1 }, { 1, 8, 0, 0, 1 } }
                    } }
            } },
        sm = { {
                name = "Movement",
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
            } },
        var = {
            ["line.start"] = { 0, 0, 0 },
            ["line.1"] = { 0, 0, 0 },
            ["line.2"] = { 0, 0, 0 },
            ["line.3"] = { 0, 0, 0 },
            ["line.4"] = { 0, 0, 0 },
            ["context.pos.3f"] = { 0, 0, 0 },
            rightFootYPos = { 0, 0, 0 },
            leftFootYPos = { 0, 0, 0 },
            facingVariable = { 0, 0, 0 },
            localScale = { 1, 1, 1 },
            ["arm.front.position"] = { 0, 0, 0 },
            ["arm.back.position"] = { 0, 0, 0 },
            ["move.hand.rotate"] = { 10, 0, 0, 1 },
            sittingOffset = { 0, 0, 0 },
            playerPositionVariable = { 0, 0, 0 }
        },
        rr = {
            RenderBackpack = {
                acts = {
                    {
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
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RENDER_TARGET"
                                } }
                        }
                    },
                    {
                        t = "Group",
                        onState = "Movement.Idle",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "line.1",
                                rhs = "-19,-62,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.2",
                                rhs = "-19,-56,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.3",
                                rhs = "18,-62,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.4",
                                rhs = "19,-56,0",
                                op = "Set"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Movement.Move",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "line.1",
                                rhs = "-20,-66,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.2",
                                rhs = "-20,-59,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.3",
                                rhs = "16,-59,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.4",
                                rhs = "16,-53,0",
                                op = "Set"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Movement.Jump",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "line.1",
                                rhs = "-16,-59,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.2",
                                rhs = "-14,-52,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.3",
                                rhs = "20,-68,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.4",
                                rhs = "22,-62,0",
                                op = "Set"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Movement.Fall",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "line.1",
                                rhs = "-19,-62,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.2",
                                rhs = "-19,-56,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.3",
                                rhs = "18,-62,0",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "line.4",
                                rhs = "19,-56,0",
                                op = "Set"
                            } }
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.1",
                        rhs = "facingVariable",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.2",
                        rhs = "facingVariable",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.3",
                        rhs = "facingVariable",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.4",
                        rhs = "facingVariable",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.1",
                        rhs = "localScale",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.2",
                        rhs = "localScale",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.3",
                        rhs = "localScale",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.4",
                        rhs = "localScale",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.1",
                        rhs = "context.pos.3f",
                        op = "Add"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.2",
                        rhs = "context.pos.3f",
                        op = "Add"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.3",
                        rhs = "context.pos.3f",
                        op = "Add"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "line.4",
                        rhs = "context.pos.3f",
                        op = "Add"
                    },
                    {
                        t = "Translate",
                        force = false,
                        v = { 0, -72, 0 }
                    },
                    {
                        t = "Group",
                        onState = "Movement.Idle",
                        acts = { {
                                t = "SpriteRender",
                                name = "Sprite10",
                                align = "UPPER_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Movement.Move",
                        acts = { {
                                t = "Rotate",
                                v = "move.hand.rotate"
                            }, {
                                t = "SpriteRender",
                                name = "Sprite10",
                                align = "UPPER_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Movement.Jump",
                        acts = { {
                                t = "Rotate",
                                force = false,
                                v = { -15, 0, 0, 1 }
                            }, {
                                t = "SpriteRender",
                                name = "Sprite10",
                                align = "UPPER_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Movement.Fall",
                        acts = { {
                                t = "SpriteRender",
                                name = "Sprite10",
                                align = "UPPER_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "LineRender",
                        StartPointVariableName = "line.3",
                        StartIsWorldPos = true,
                        EndPointVariableName = "arm.back.position",
                        EndIsWorldPos = true,
                        color = { 30, 30, 30, 255 }
                    }
                }
            },
            RenderInFront = {
                acts = {
                    {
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
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RENDER_TARGET"
                                } }
                        }
                    },
                    {
                        t = "LineRender",
                        StartPointVariableName = "line.2",
                        StartIsWorldPos = true,
                        EndPointVariableName = "arm.front.position",
                        EndIsWorldPos = true,
                        color = { 30, 30, 30, 255 }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "rightFootYPos"
                            }, {
                                t = "Translate",
                                v = { 9, -2, 0 }
                            }, {
                                t = "LineRender",
                                StartPointVariableName = "line.4",
                                StartIsWorldPos = true,
                                EndPointVariableName = "line.start",
                                EndIsWorldPos = false,
                                color = { 30, 30, 30, 255 }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "leftFootYPos"
                            }, {
                                t = "Translate",
                                v = { -3, -2, 0 }
                            }, {
                                t = "LineRender",
                                StartPointVariableName = "line.1",
                                StartIsWorldPos = true,
                                EndPointVariableName = "line.start",
                                EndIsWorldPos = false,
                                color = { 30, 30, 30, 255 }
                            } }
                    }
                }
            }
        }
    },
    ["qaysandlayla.xml"] = {
        sp = {
            front_sword = {
                s = "player_longhanditem3.png",
                w = 64,
                h = 32,
                fx = 6,
                fy = 15
            },
            back_sword = {
                s = "player_longhanditem3.png",
                w = 64,
                h = 32,
                fx = 7,
                fy = 15
            },
            sword_slash_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 3
            },
            spark_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 4
            },
            hit_black_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 4
            },
            hit_red_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "spark_Sprite",
                auto = false,
                frames = { { 25, 4 }, { 26, 4 }, { 27, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "sword_slash_frames",
                sprite = "sword_slash_Sprite",
                auto = false,
                frames = { { 12, 3 }, { 13, 3 } }
            } },
        opt = {
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND",
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = false,
            DefaultRenderMannequinHandItem = false,
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            hit_black_particle_stamp = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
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
                            v = "hit_black_Sprite"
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
                            kf = { { 0, 0.4, 0.4 }, { 1, 1.3, 1.3 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            },
            hit_red_particle_stamp = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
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
                            v = "hit_red_Sprite"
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
                            kf = { { 0, 0.4, 0.4 }, { 1, 1.3, 1.3 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            },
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
                            v = "spark_Sprite"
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
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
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
                        onAction = "IDLE",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -60
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "IDLE",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 60
                        }
                    } }
            },
            AddClothingParticles = {
                acts = {}
            },
            RenderBackHandItem = {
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
                        onAction = "JUMP|JUMPSTART|FALL|IDLE|WALK|SWIM",
                        name = "back_sword",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -3, 4 },
                        rotPt = { 0, 1 }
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
                        onAction = "JUMP|JUMPSTART|FALL|IDLE|WALK|PUNCH|SWIM",
                        name = "back_sword",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -3, 4 },
                        rotPt = { 0, 1 }
                    } }
            },
            RenderHandItem = {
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
                        onAction = "IDLE|WALK|DANCE|SWIM",
                        name = "front_sword",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -0.1, 8.3 },
                        flip = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        onAction = "JUMP|JUMPSTART|FALL|PUNCH",
                        name = "front_sword",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -0.1, 8.3 }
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
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "PUNCH",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 1000
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 0.3, 0 }, { 0.6, 350 }, { 0.99, 720 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        onAction = "PUNCH",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 1000
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 60 }, { 0.3, 350 }, { 0.6, 350 }, { 0.99, 720 } }
                            } }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_black_particle_stamp"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_red_particle_stamp"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "hit_black_particle_stamp"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_red_particle_stamp"
                    }, {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    } }
            }
        }
    },
    ["raiden_shogun.xml"] = {
        sp = {
            raiden_shogun = {
                s = "RAIDEN_SHOGUN.png",
                w = 96,
                h = 96
            },
            p_effect = {
                s = "RAIDEN_SHOGUN.png",
                w = 96,
                h = 96,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "raiden_shogun_idle",
                sprite = "raiden_shogun",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "raiden_shogun_walk",
                sprite = "raiden_shogun",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "raiden_shogun_jump",
                sprite = "raiden_shogun",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "raiden_shogun_fall",
                sprite = "raiden_shogun",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 3, 2 }, { 4, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "raiden_shogun_punch",
                sprite = "raiden_shogun",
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
                        name = "raiden_shogun",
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
    ["raijinstaiko.xml"] = {
        sp = {
            item_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            },
            arrow_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 15
            },
            HitFx_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            HitSpark_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            Break_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 11
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Idle_Anim",
                sprite = "item_Sprite",
                onAction = "IDLE|WALK|JUMP|FALL",
                frames = { { 0, 11 } }
            }, {
                t = "SpriteAnimation",
                name = "Punch_Anim",
                sprite = "item_Sprite",
                time = 800,
                loop = true,
                onAction = "PUNCH",
                frames = { { 1, 11 }, { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 }, { 8, 11 } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "Float_Anim",
                sprite = "item_Sprite",
                onAction = "IDLE|WALK|JUMP|FALL",
                params = { {
                        name = "pos.y",
                        period = 2000,
                        scale = 2
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "ResetFloat_Anim",
                sprite = "item_Sprite",
                onAction = "PUNCH",
                params = { {
                        name = "pos.y",
                        period = 2000,
                        scale = 0
                    } }
            }, {
                t = "SpriteAnimation",
                name = "HitFx_Anim",
                sprite = "HitFx_Sprite",
                time = 400,
                auto = false,
                frames = { { 9, 16 }, { 10, 16 }, { 11, 16 }, { 12, 16 } }
            }, {
                t = "SpriteAnimation",
                name = "HitSpark_Anim",
                sprite = "HitSpark_Sprite",
                auto = false,
                frames = { { 13, 16 }, { 14, 16 } }
            } },
        opt = {
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true
        },
        ps = {
            arrow_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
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
                            k = "Select",
                            n = "offset",
                            vals = { { 24, 0 }, { 0, -24 }, { -24, 0 }, { 12, -18 }, { -12, 16 }, { 12, 16 }, { -12, -18 } }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "arrow_Sprite"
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
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime"
                        } }
                }
            },
            hit_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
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
                            k = "Set",
                            n = "sprite",
                            v = "HitFx_Sprite"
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
            hitSpark_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 6
                        } }
                },
                pt = {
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
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 40,
                            rMax = 60,
                            useFacing = false
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { -2, -2 },
                            max = { 2, 2 }
                        } }
                }
            },
            break_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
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
                            k = "Set",
                            n = "sprite",
                            v = "Break_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -180,
                            max = 180
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.6, 0.6 }, { 1, 1.2, 1.2 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -32 }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "arrow_particle"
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
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hitSpark_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "break_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "arrow_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hitSpark_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "break_particle"
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 12, 15 }
        }
    },
    ["rainbowride.xml"] = {
        sp = {
            s_car1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 26
            },
            s_car2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 27
            },
            s_trail = {
                s = "particles6.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 11
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "s_Idle1",
                sprite = "s_car1",
                onState = "Movement.Idle",
                frames = { { 0, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Idle2",
                sprite = "s_car2",
                onState = "Movement.Idle",
                frames = { { 0, 27 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Move1",
                sprite = "s_car1",
                time = 200,
                loop = true,
                onState = "Movement.Move|Movement.Jump|Movement.Fall",
                frames = { { 0, 26 }, { 1, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Move2",
                sprite = "s_car2",
                time = 200,
                loop = true,
                onState = "Movement.Move|Movement.Jump|Movement.Fall",
                frames = { { 0, 27 }, { 1, 27 } }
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
                name = "Movement",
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
            ClothingOffsetFromShoes = -3,
            IgnoreDefaultDamagedTileEffect = false,
            IsToRenderPants = false,
            RenderShoesWithMermaidTail = true,
            IsCar = true,
            CarCastSmokeParticle = false,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsRidingBird = true
        },
        ps = {
            ps_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -30, -2 }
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
                            v = 2
                        } }
                },
                pt = {
                    velocityRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -4 },
                            max = { 0, 4 }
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -30, 0 },
                            max = { -40, 0 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -45,
                            max = 45
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 90
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "Translate",
                        force = false,
                        v = { 0, 6, 0 }
                    }, {
                        t = "Group",
                        onState = "Facing.Left",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_car2",
                                align = "DOWN_RIGHT",
                                blend = "NORMAL",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                name = "s_car1",
                                align = "DOWN_LEFT",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    }, {
                        t = "Group",
                        onState = "Facing.Right",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_car2",
                                align = "DOWN_LEFT",
                                blend = "NORMAL",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                name = "s_car1",
                                align = "DOWN_RIGHT",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    } }
            },
            Update = {
                acts = { {
                        t = "Group",
                        onState = "Movement.Idle",
                        acts = {}
                    }, {
                        t = "Group",
                        onState = "Movement.Move",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    armAngle = 290
                                }
                            } }
                    }, {
                        t = "Group",
                        onState = "Movement.Jump",
                        acts = {}
                    }, {
                        t = "Group",
                        onState = "Movement.Fall",
                        acts = {}
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Movement.Move|Movement.Jump|Movement.Fall",
                        name = "ps_trail"
                    } }
            }
        }
    },
    ["realityvisor.xml"] = {
        sp = {
            s_visor = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 21
            },
            s_shard1 = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_shard2 = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_shard3 = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_shard4 = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_shard5 = {
                s = "particles11.png",
                w = 32,
                h = 32
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_shard1",
                sprite = "s_shard1",
                time = 900,
                loop = true,
                auto = true,
                frames = { { 0, 27 }, { 1, 27 }, { 2, 27 }, { 3, 27 }, { 4, 27 }, { 5, 27 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shard2",
                sprite = "s_shard2",
                time = 900,
                loop = true,
                auto = true,
                frames = { { 0, 28 }, { 1, 28 }, { 2, 28 }, { 3, 28 }, { 4, 28 }, { 5, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shard3",
                sprite = "s_shard3",
                time = 900,
                loop = true,
                auto = true,
                frames = { { 0, 29 }, { 1, 29 }, { 2, 29 }, { 3, 29 }, { 4, 29 }, { 5, 29 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shard4",
                sprite = "s_shard4",
                time = 900,
                loop = true,
                auto = true,
                frames = { { 0, 30 }, { 1, 30 }, { 2, 30 }, { 3, 30 }, { 4, 30 }, { 5, 30 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shard5",
                sprite = "s_shard5",
                time = 900,
                loop = true,
                auto = true,
                frames = { { 0, 31 }, { 1, 31 }, { 2, 31 }, { 3, 31 }, { 4, 31 }, { 5, 31 } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "floatAnim1",
                sprite = "s_shard1",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 2500,
                        scale = 1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "floatAnim2",
                sprite = "s_shard2",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 2000,
                        scale = -2
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "floatAnim3",
                sprite = "s_shard3",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 3000,
                        scale = -1.5
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "floatAnim4",
                sprite = "s_shard4",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 3000,
                        scale = 1.5
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "floatAnim5",
                sprite = "s_shard5",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 2500,
                        scale = -1
                    } }
            }
        },
        opt = {
            UserNameOffset = 16
        },
        rr = {
            RenderFaceItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_visor",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -16 }
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PLAYER_SHADOW"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    },
                    {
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
                                name = "s_shard1",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { 18, -30 }
                            }, {
                                t = "SpriteRender",
                                name = "s_shard2",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { -4, -38 }
                            }, {
                                t = "SpriteRender",
                                name = "s_shard3",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { -18, -27.5 }
                            }, {
                                t = "SpriteRender",
                                name = "s_shard4",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { -17, -8 }
                            }, {
                                t = "SpriteRender",
                                name = "s_shard5",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { 18, -10 }
                            } }
                    },
                    {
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
                                name = "s_shard1",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { -18, -30 },
                                flip = { 1, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_shard2",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { 4, -38 },
                                flip = { 1, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_shard3",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { 18, -27.5 },
                                flip = { 1, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_shard4",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { 17, -8 },
                                flip = { 1, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_shard5",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { -18, -10 },
                                flip = { 1, 0 }
                            } }
                    }
                }
            }
        }
    },
    ["ribbonwings.xml"] = {
        sp = {
            s_bow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 3
            },
            s_ribbonLeft = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 15
            },
            s_ribbonRight = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 15
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_ribbonLeftIdle",
                sprite = "s_ribbonLeft",
                time = 1000,
                loop = true,
                onState = "Action.Idle",
                frames = { { 10, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ribbonRightIdle",
                sprite = "s_ribbonRight",
                time = 1000,
                loop = true,
                onState = "Action.Idle",
                frames = { { 11, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ribbonLeftMove",
                sprite = "s_ribbonLeft",
                time = 600,
                loop = true,
                onState = "Action.Walk|Action.JumpStraight|Action.JumpDiagonal|Action.FallStraight|Action.FallDiagonal",
                frames = { { 17, 15 }, { 12, 15 }, { 13, 15 }, { 12, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ribbonRightFall",
                sprite = "s_ribbonRight",
                time = 600,
                loop = true,
                onState = "Action.FallStraight|Action.FallDiagonal",
                frames = { { 13, 15 }, { 12, 15 }, { 17, 15 }, { 12, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ribbonRightMove",
                sprite = "s_ribbonRight",
                time = 600,
                loop = true,
                onState = "Action.Walk|Action.JumpStraight|Action.JumpDiagonal",
                frames = { { 14, 15 }, { 15, 15 }, { 16, 15 }, { 15, 15 } }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_idleLeftRot",
                time = 600,
                onState = "Action.Idle",
                var = "belt_rotationLeft",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_walkLeftRot",
                time = 400,
                onState = "Action.Walk",
                var = "belt_rotationLeft",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallLeftRotFallStraight",
                time = 1000,
                onState = "Action.FallStraight",
                var = "belt_rotationLeft",
                tVal = { 15, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallLeftRotFallDiagonal",
                time = 400,
                onState = "Action.FallDiagonal",
                var = "belt_rotationLeft",
                tVal = { 15, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpLeftRotJumpStraight",
                time = 1000,
                onState = "Action.JumpStraight",
                var = "belt_rotationLeft",
                tVal = { -40, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpLeftRotJumpDiagonal",
                time = 400,
                onState = "Action.JumpDiagonal",
                var = "belt_rotationLeft",
                tVal = { 10, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_idleRightRot",
                time = 600,
                onState = "Action.Idle",
                var = "belt_rotationRight",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_walkRightRot",
                time = 400,
                onState = "Action.Walk",
                var = "belt_rotationRight",
                tVal = { 40, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallRightRotFallStraight",
                time = 1000,
                onState = "Action.FallStraight",
                var = "belt_rotationRight",
                tVal = { -15, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallRightRotFallDiagonal",
                time = 400,
                onState = "Action.FallDiagonal",
                var = "belt_rotationRight",
                tVal = { -15, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpRightRotJumpStraight",
                time = 1000,
                onState = "Action.JumpStraight",
                var = "belt_rotationRight",
                tVal = { 40, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpRightRotJumpDiagonal",
                time = 400,
                onState = "Action.JumpDiagonal",
                var = "belt_rotationRight",
                tVal = { 40, 0, 0, 1 }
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
        var = {
            belt_rotationLeft = { 0, 0, 0, 1 },
            belt_rotationRight = { 0, 0, 0, 1 }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_bow",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -17 }
                    }, {
                        t = "SpriteRender",
                        name = "s_bow",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 0, -17 },
                        flip = { 1, 0 }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Rotate",
                                v = "belt_rotationLeft"
                            }, {
                                t = "SpriteRender",
                                name = "s_ribbonLeft",
                                alignL = "UPPER_LEFT",
                                alignR = "UPPER_RIGHT",
                                off = { -2, -15 }
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Rotate",
                                v = "belt_rotationRight"
                            }, {
                                t = "Group",
                                onState = "Action.Idle",
                                acts = { {
                                        t = "SpriteRender",
                                        name = "s_ribbonRight",
                                        alignL = "UPPER_RIGHT",
                                        alignR = "UPPER_LEFT",
                                        off = { 2, -15 }
                                    } }
                            }, {
                                t = "Group",
                                onState = "Action.Walk|Action.JumpStraight|Action.JumpDiagonal|Action.FallStraight|Action.FallDiagonal",
                                acts = { {
                                        t = "SpriteRender",
                                        name = "s_ribbonRight",
                                        alignL = "UPPER_RIGHT",
                                        alignR = "UPPER_LEFT",
                                        off = { 2, -15 },
                                        flip = { 1, 0 }
                                    } }
                            } }
                    } }
            }
        }
    },
    ["ridingaxebeak.xml"] = {
        sp = {
            s_equip = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 12
            },
            s_trail = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_equip",
                time = 400,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 7, 12 }, { 8, 12 }, { 9, 12 }, { 10, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_move",
                sprite = "s_equip",
                time = 400,
                loop = true,
                onState = "Motion.Move",
                frames = { { 11, 12 }, { 12, 12 }, { 13, 12 }, { 14, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_equip",
                time = 100,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 15, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_equip",
                time = 100,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 15, 13 } }
            }, {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                frames = { { 15, 0 }, { 16, 0 }, { 17, 0 } }
            } },
        sm = { {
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
            } },
        opt = {
            IsToRenderPants = true,
            IgnorePunchTypeCheck = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            ClothingOffsetFromShoes = -15,
            UserNameOffset = 11,
            IsHorse = true
        },
        ps = {
            ps_trail = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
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
                            v = "s_trail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -20, 0 },
                            max = { 20, 0 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -80,
                            aMax = -110,
                            rMin = 50,
                            rMax = 75,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 300 }
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_equip",
                        off = { 12, -16 }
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
    ["ridingbilby.xml"] = {
        sp = {
            s_foot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 22
            },
            s_foot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 23
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle_foot_1",
                sprite = "s_foot1",
                time = 1400,
                loop = true,
                onState = "Action.Idle",
                frames = { { 12, 22 }, { 12, 22 }, { 12, 22 }, { 12, 22 }, { 12, 22 }, { 12, 22 }, { 12, 22 }, { 12, 22 }, { 12, 22 }, { 12, 22 }, { 12, 22 }, { 13, 22 }, { 12, 22 }, { 13, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_idle_foot_2",
                sprite = "s_foot2",
                time = 1400,
                loop = true,
                onState = "Action.Idle",
                frames = { { 12, 23 }, { 12, 23 }, { 12, 23 }, { 12, 23 }, { 12, 23 }, { 12, 23 }, { 12, 23 }, { 12, 23 }, { 12, 23 }, { 12, 23 }, { 12, 23 }, { 13, 23 }, { 12, 23 }, { 13, 23 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_move_foot_1",
                sprite = "s_foot1",
                time = 300,
                loop = true,
                onState = "Action.Walk",
                frames = { { 14, 22 }, { 15, 22 }, { 16, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_move_foot_2",
                sprite = "s_foot2",
                time = 300,
                loop = true,
                onState = "Action.Walk",
                frames = { { 14, 23 }, { 15, 23 }, { 16, 23 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump_foot_1",
                sprite = "s_foot1",
                time = 100,
                loop = true,
                onState = "Action.Jump",
                frames = { { 14, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump_foot_2",
                sprite = "s_foot2",
                time = 100,
                loop = true,
                onState = "Action.Jump",
                frames = { { 14, 23 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall_foot_1",
                sprite = "s_foot1",
                time = 100,
                loop = true,
                onState = "Action.Fall",
                frames = { { 15, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall_foot_2",
                sprite = "s_foot2",
                time = 100,
                loop = true,
                onState = "Action.Fall",
                frames = { { 15, 23 } }
            }
        },
        sm = { {
                name = "Action",
                states = { "Idle", "Walk", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Walk",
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
                        from = "Fall|Idle|Jump",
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
                        from = "Idle|Fall|Walk",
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
                        from = "Jump|Idle|Walk",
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
            ClothingOffsetFromShoes = -1,
            IsToRenderPants = true,
            IncludeAllActions = true,
            UserNameOffset = -5,
            ShoesShouldIgnoreRaptorLegsOffset = false,
            IsVehicle = true,
            IsHorse = true,
            IgnorePunchTypeCheck = true,
            ShoesHidesBodyLegs = true,
            RenderShoesWithMermaidTail = true
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_foot1",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 18, 2 }
                    }, {
                        t = "SpriteRender",
                        name = "s_foot2",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { -13, 2 }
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
                        onState = "Action.Walk|Action.Jump|Action.Fall",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -45
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.Walk|Action.Jump|Action.Fall",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.Idle",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 5
                        }
                    } }
            }
        }
    },
    ["ridinghotchocolate.xml"] = {
        sp = {
            s_shoes = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 24
            },
            s_drops = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 13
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
            }, {
                name = "Mobility",
                states = { "OnGround", "InAir", "Jumping", "Landing" },
                tr = { {
                        from = "InAir",
                        to = "Landing",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Landing",
                        to = "OnGround",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "OnGround",
                        to = "Jumping",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Jumping",
                        to = "InAir",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    } }
            } },
        opt = {
            ClothingOffsetFromShoes = -7,
            IsToRenderPants = false,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            ShouldHover = true,
            UserNameOffset = 10,
            IgnorePunchTypeCheck = true,
            ShoesShouldIgnoreRaptorLegsOffset = true
        },
        ps = {
            ps_drops = {
                em = {
                    p = { {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 2,
                            max = 4
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drops"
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
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 210,
                            aMax = 240,
                            rMin = 40,
                            rMax = 60,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, 0 },
                            max = { 4, 0 }
                        } }
                }
            },
            ps_drops1 = {
                em = {
                    p = { {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 2,
                            max = 4
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drops"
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
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 300,
                            aMax = 330,
                            rMin = 40,
                            rMax = 60,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, 0 },
                            max = { 4, 0 }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "Group",
                        onState = "Punch.No",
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
                                            t = "IsWearing",
                                            v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                            slot = "SHIRT"
                                        } }
                                }
                            }, {
                                t = "AvatarTransform",
                                onState = "Mobility.InAir|Mobility.Jumping",
                                cls = "Face",
                                sets = {
                                    face = "NORMAL"
                                }
                            }, {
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
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_shoes",
                        align = "DOWN_CENTER",
                        off = { 1.2, 7.5 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_drops"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_drops1"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Mobility.Jumping|Mobility.Landing",
                        name = "ps_drops"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Mobility.Jumping|Mobility.Landing",
                        name = "ps_drops1"
                    } }
            }
        }
    },
    ["ridingpearlgolem.xml"] = {
        sp = {
            s_golem = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 12
            },
            s_trail_sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 12
            },
            s_rocks = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 17
            },
            s_rocksTrail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 17
            },
            s_flash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 10
            },
            s_legs = {
                s = "player_sit.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_golem_idle",
                sprite = "s_golem",
                time = 200,
                loop = true,
                onState = "State.Idle",
                frames = { { 0, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_golem_jump",
                sprite = "s_golem",
                time = 200,
                loop = true,
                onState = "State.Jump",
                frames = { { 8, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_golem_fall",
                sprite = "s_golem",
                time = 200,
                loop = true,
                onState = "State.Fall",
                frames = { { 9, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_golem_move",
                sprite = "s_golem",
                time = 700,
                loop = true,
                onState = "State.Move",
                frames = { { 1, 12 }, { 2, 12 }, { 3, 12 }, { 4, 12 }, { 5, 12 }, { 6, 12 }, { 7, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_golem_punch",
                sprite = "s_golem",
                time = 200,
                loop = true,
                onState = "State.Punch",
                frames = { { 10, 12 }, { 11, 12 }, { 12, 12 }, { 13, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_rocks",
                sprite = "s_rocks",
                time = 400,
                auto = false,
                frames = { { 19, 21 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_rocksTrail",
                sprite = "s_rocksTrail",
                time = 500,
                auto = false,
                frames = { { 19, 21 }, { 15, 21 }, { 15, 21 }, { 15, 21 }, { 16, 21 }, { 17, 21 }, { 18, 21 } }
            }
        },
        sm = {
            {
                name = "State",
                states = { "Idle", "Punch", "Move", "Jump", "Fall" },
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
                        from = "Idle|Move|Jump|Fall",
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
                    }
                }
            }
        },
        opt = {
            ShoesShouldIgnoreRaptorLegsOffset = true,
            UserNameOffset = 8,
            IncludeAllActions = true,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false
        },
        var = {
            LifeTime = 0.4,
            Interval = 0.07,
            NumTiles = 0,
            TileWidth = 32,
            ["Punch.GetDistance"] = 0
        },
        ps = {
            ps_Punch = {
                secondary = "ps_Trail",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, -10 }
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
                    autoLifeTimeToTarget = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_rocks"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_Trail = {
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
                            n = "particlesToEmit",
                            v = 16
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            src = "Interval"
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_rocksTrail"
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
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.8, 0.8 }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 200 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        } }
                }
            },
            ps_Flash = {
                em = {
                    att = "targetPos",
                    p = { {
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
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.8, 1.8 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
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
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 0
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
                        t = "ArithmethicOperation",
                        lhs = "NumTiles",
                        rhs = "Punch.GetDistance",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "NumTiles",
                        rhs = "TileWidth",
                        op = "Divide"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "Interval",
                        rhs = "LifeTime",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "Interval",
                        rhs = "NumTiles",
                        op = "Divide"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "Interval",
                        rhs = "0.7",
                        op = "Multiply"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "State.Punch",
                        name = "ps_Punch"
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_legs",
                        tint = "SKINORPANTS",
                        off = { 1, -7 }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "ps_Trail"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_Flash"
                    } }
            },
            RenderBehind = {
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
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "Translate",
                        v = { 6, -8, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_golem"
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
    ["ridingrobot.xml"] = {
        sp = {
            s_strap = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 9
            },
            s_robot = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 8
            },
            s_robotPunch = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 9
            },
            s_line = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 21
            },
            s_jumpSmoke = {
                s = "mi_minbot.png",
                w = 64,
                h = 64,
                fx = 3,
                fy = 0
            },
            s_jumpFlame = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 21
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_robot_idle",
                sprite = "s_robot",
                time = 2600,
                loop = true,
                onState = "Movement.Idle",
                frames = { { 0, 8 }, { 1, 8 }, { 2, 8 }, { 3, 8 }, { 4, 8 }, { 5, 8 }, { 6, 8 }, { 7, 8 }, { 8, 8 }, { 9, 8 }, { 10, 8 }, { 11, 8 }, { 12, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robot_move",
                sprite = "s_robot",
                time = 400,
                loop = true,
                onState = "Movement.Move",
                frames = { { 0, 9 }, { 1, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robot_jump",
                sprite = "s_robot",
                time = 400,
                loop = true,
                onState = "Movement.Jump",
                frames = { { 2, 9 }, { 3, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robot_fall",
                sprite = "s_robot",
                time = 400,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 4, 9 }, { 5, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robot_slowFall",
                sprite = "s_robot",
                time = 400,
                loop = true,
                onState = "Movement.SlowFall",
                frames = { { 6, 9 }, { 7, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robotPunch",
                sprite = "s_robotPunch",
                time = 400,
                loop = true,
                onState = "Punch.Yes",
                frames = { { 8, 9 }, { 9, 9 } }
            }
        },
        sm = {
            {
                name = "Movement",
                states = { "Idle", "Move", "Jump", "Fall", "SlowFall" },
                tr = {
                    {
                        from = "Fall|Move|SlowFall",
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
                    },
                    {
                        from = "Jump|Fall|Idle|SlowFall",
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
                    },
                    {
                        from = "Idle|Move|Fall|SlowFall",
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
                    },
                    {
                        from = "Jump|Idle|Move|SlowFall",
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
                                    t = "IsHoldingJumpKey",
                                    v = false
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Fall",
                        to = "SlowFall",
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
                                    t = "IsHoldingJumpKey",
                                    v = true
                                } }
                        }
                    }
                }
            },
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
            IgnorePunchTypeCheck = true,
            IgnorePunchTypeDamagedTileCheck = true,
            IgnoreDamagedTileForPunchPos = true
        },
        var = {
            FacingOffset = { 0, 0 }
        },
        ps = {
            ps_jumpSmokeL = {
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
                            v = { -18, 16 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpSmoke"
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
                            kf = { { 0, 1 }, { 1, 0 } }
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
                            v = { 0.2, 0.1 }
                        }, {
                            k = "Increment",
                            n = "initialScale"
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.3, 0.2 }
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
            ps_jumpSmokeR = {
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
                            v = { 0, 16 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpSmoke"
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
                            kf = { { 0, 1 }, { 1, 0 } }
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
                            v = { 0.2, 0.1 }
                        }, {
                            k = "Increment",
                            n = "initialScale"
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.3, 0.2 }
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
            ps_jumpFlameR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -6 }
                        }, {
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
                            v = "s_jumpFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.9 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.8, 0.9 },
                            max = { 0.9, 1.1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "FacingOffset"
                        } }
                }
            },
            ps_jumpFlameL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -16, -6 }
                        }, {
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
                            v = "s_jumpFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.9 }, { 0.5, 0.75 }, { 1, 0 } }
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
                            n = "initialScale",
                            min = { 0.8, 0.9 },
                            max = { 0.9, 1.1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "FacingOffset"
                        } }
                }
            },
            ps_fallFlameR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -6 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.15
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
                            v = "s_jumpFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 0.5 }, { 1, 0 } }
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
                            n = "initialScale",
                            min = { 0.5, 0.7 },
                            max = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "FacingOffset"
                        } }
                }
            },
            ps_fallFlameL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -16, -6 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.15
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
                            v = "s_jumpFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 0.5 }, { 1, 0 } }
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
                            n = "initialScale",
                            min = { 0.5, 0.7 },
                            max = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "FacingOffset"
                        } }
                }
            }
        },
        rr = {
            RenderFrontpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "Translate",
                        v = { 1, -32, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.No",
                        name = "s_robot",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.Yes",
                        name = "s_robotPunch",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "Group",
                        onState = "Punch.Yes",
                        acts = { {
                                t = "Translate",
                                v = { -12, -5, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_line",
                                alignL = "LEFT_CENTER",
                                alignR = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                stretch = true,
                                flip = { 1, 0 }
                            } }
                    } }
            },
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
                        t = "ArithmethicOperation",
                        onState = "Facing.Left",
                        lhs = "FacingOffset",
                        rhs = "-1,0",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        onState = "Facing.Right",
                        lhs = "FacingOffset",
                        rhs = "0,0",
                        op = "Set"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpSmokeL"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpSmokeR"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpFlameL"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpFlameR"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Movement.SlowFall",
                        name = "ps_fallFlameL"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Movement.SlowFall",
                        name = "ps_fallFlameR"
                    } }
            }
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            RenderDefaultCracks = true,
            EndFrame = { 27, 21 },
            Offset = { 0, -22 }
        }
    }
};