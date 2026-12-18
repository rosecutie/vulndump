-- Decompiled with Potassium's decompiler.

return {
    ["theprincescarf.xml"] = {
        sp = {
            Sprite6 = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 7
            },
            Sprite12 = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 11
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Animation13",
                sprite = "Sprite12",
                time = 1000,
                loop = true,
                auto = false,
                onState = "Punch.No",
                frames = { { 0, 11 }, { 1, 11 }, { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 }, { 8, 11 }, { 9, 11 } }
            }, {
                t = "SpriteAnimation",
                name = "Animation22",
                sprite = "Sprite12",
                time = 250,
                loop = true,
                auto = false,
                onState = "Punch.Yes",
                frames = { { 10, 11 }, { 11, 11 }, { 12, 11 }, { 13, 11 }, { 14, 11 } }
            }, {
                t = "InterpolationVec4Animation",
                name = "idleProxy",
                time = 600,
                onState = "Movement.Idle",
                var = "belt_rotation",
                tVal = { 0, 0, 0, 1 }
            }, {
                t = "InterpolationVec4Animation",
                name = "fallProxy",
                time = 1200,
                onState = "Movement.Fall",
                var = "belt_rotation",
                tVal = { 55, 0, 0, 1 }
            }, {
                t = "InterpolationVec4Animation",
                name = "jumpProxy",
                time = 600,
                onState = "Movement.Jump",
                var = "belt_rotation",
                tVal = { -25, 0, 0, 1 }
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
                name = "Movement",
                states = { "Idle", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Jump",
                        to = "Idle",
                        cond = {
                            mode = "and",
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
            }
        },
        opt = {
            AdditionalClothingOffset = 0,
            AllowChangePunchType = false,
            CarCastSmokeParticle = true,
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
            ShouldHover = false,
            SleepHidesPlayer = false,
            UseActionsWithStates = false,
            UsePetForceFaceTime = true,
            UseRecoilAnim = false,
            UserNameOffset = 0
        },
        var = {
            belt_rotation = { 0, 0, 0, 1 }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Sprite6",
                        align = "DOWN_CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "Translate",
                        v = { -4, -10, 0 }
                    }, {
                        t = "Rotate",
                        v = "belt_rotation"
                    }, {
                        t = "Group",
                        onState = "Facing.Right",
                        acts = { {
                                t = "SpriteRender",
                                name = "Sprite12",
                                align = "RIGHT_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    }, {
                        t = "Group",
                        onState = "Facing.Left",
                        acts = { {
                                t = "SpriteRender",
                                name = "Sprite12",
                                align = "LEFT_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    } }
            }
        }
    },
    ["theroyalfistoftheundercity.xml"] = {
        sp = {
            Sprite26_front = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 3
            },
            Sprite26_front_electric = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 9
            },
            Sprite26_back = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 3
            },
            Sprite26_GLOW_front = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 3
            },
            s_muzzle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 9
            },
            s_punch = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 10
            },
            s_punch_back = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 10
            },
            s_punch_ghost = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 10
            },
            s_hitFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 9
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "Sprite26_GLOWAnim",
                sprite = "Sprite26_GLOW_front",
                time = 2000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_hitFlash",
                sprite = "s_hitFlash",
                time = 400,
                auto = true,
                frames = { { 24, 9 }, { 25, 9 }, { 26, 9 }, { 27, 9 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Sprite26_front_electric",
                sprite = "Sprite26_front_electric",
                time = 700,
                loop = false,
                auto = true,
                frames = { { 17, 9 }, { 18, 9 }, { 19, 9 }, { 20, 9 }, { 21, 9 }, { 22, 9 }, { 23, 9 } }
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
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true,
            IgnoreDefaultDamagedTileEffect = true,
            DefaultRenderMannequinHandItem = false
        },
        var = {
            ["punch.flipY"] = false
        },
        ps = {
            ElectricParticle = {
                updateStage = "RenderHandItem",
                updateState = "Action.None",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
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
                            v = "Sprite26_front_electric"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, 0 },
                            max = { 4, 5 }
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
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.71
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
                        } }
                }
            },
            ElectricParticle_Back = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.None",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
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
                            v = "Sprite26_front_electric"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, 0 },
                            max = { 4, 5 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.71
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
                        } }
                }
            },
            MuzzleFlash1 = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                renderStage = "RenderBackHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -4, 0 }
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
                            v = "s_muzzle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = -0.1,
                            offset = "targetPosOffset"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            Punch_ghost1 = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -4, 4 },
                            max = { 4, 20 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.12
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
                            n = "checkParticleNumToEmit",
                            v = "fasle"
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
                            v = "s_punch_ghost"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { 0, 4 },
                            max = { -8, 12 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.95,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
                        } }
                }
            },
            Punch1 = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_punch_back"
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
                            v = false
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.95,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.7
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0.5
                        } }
                }
            },
            MuzzleFlash2 = {
                updateStage = "RenderHandItem",
                updateState = "Action.Punch",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -2, 4 }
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
                            v = "s_muzzle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = -0.1,
                            offset = "targetPosOffset"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            Punch2 = {
                updateStage = "RenderHandItem",
                updateState = "Action.Punch",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch"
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
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.95,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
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
                            v = 0.8
                        } }
                }
            },
            Punch_ghost2 = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, -20 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.12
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
                            n = "checkParticleNumToEmit",
                            v = "fasle"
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
                            v = "s_punch_ghost"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -8, -4 },
                            max = { 0, -12 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.95,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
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
                            kf = { { 0, 1, 1 }, { 1, 1.6, 1.6 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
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
            RenderHandItem = {
                acts = { {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "Translate",
                                v = { 0, -7, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "Sprite26_front",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                name = "Sprite26_GLOW_front",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false
                            } }
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionSinPulse",
                        sets = {
                            period = 200,
                            scale = -2,
                            clamp = true
                        }
                    } }
            },
            RenderBackArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionSinPulse",
                        sets = {
                            period = -200,
                            scale = -2,
                            clamp = true
                        }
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
                        t = "Translate",
                        v = { -4, -11.8, 0 }
                    }, {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "SpriteRender",
                                name = "Sprite26_back",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "punch.flipY",
                        rhs = "false",
                        op = "Set"
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "punch.flipY",
                        rhs = "true",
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
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    } }
            }
        }
    },
    ["totaleclipsewings.xml"] = {
        sp = {
            s_wingsLeft = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 6
            },
            s_wingsRight = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 7
            },
            s_flare = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 7
            },
            s_bokeh = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 6
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_wingsLeft",
                sprite = "s_wingsLeft",
                frames = { { 4, 6 }, { 5, 6 }, { 6, 6 }, { 7, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_wingsRight",
                sprite = "s_wingsRight",
                frames = { { 4, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flare",
                sprite = "s_flare",
                frames = { { 9, 7 }, { 10, 7 }, { 11, 7 } }
            },
            {
                t = "SequenceAnimation",
                name = "flash_sequence",
                onState = "SelfieTake.Max",
                seq = { {
                        t = "InterpolationFloatAnimation",
                        name = "saturationValueTo",
                        time = 0,
                        var = "saturationValue",
                        tVar = "saturationValueMax"
                    }, {
                        t = "InterpolationFloatAnimation",
                        name = "contrastValueTo",
                        time = 0,
                        var = "contrastValue",
                        tVar = "contrastValueMax"
                    }, {
                        t = "InterpolationFloatAnimation",
                        name = "brightnessValueTo",
                        time = 0,
                        var = "brightnessValue",
                        tVar = "brightnessValueWhite"
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "InterpolationFloatAnimation",
                        name = "brightnessValueTo",
                        time = 0,
                        var = "brightnessValue",
                        tVar = "brightnessValueBlack"
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "InterpolationFloatAnimation",
                        name = "brightnessValueTo",
                        time = 0,
                        var = "brightnessValue",
                        tVar = "brightnessValueWhite"
                    } }
            },
            {
                t = "InterpolationFloatAnimation",
                name = "saturationValueFrom",
                time = 600,
                onState = "SelfieTake.Default",
                var = "saturationValue",
                tVar = "saturationValueDefault"
            },
            {
                t = "InterpolationFloatAnimation",
                name = "contrastValueFrom",
                time = 600,
                onState = "SelfieTake.Default",
                var = "contrastValue",
                tVar = "contrastValueDefault"
            },
            {
                t = "InterpolationFloatAnimation",
                name = "brightnessValueFrom",
                time = 600,
                onState = "SelfieTake.Default",
                var = "brightnessValue",
                tVar = "brightnessValueDefault"
            }
        },
        sm = { {
                name = "SelfieTake",
                states = { "Default", "Max" },
                tr = { {
                        from = "Max",
                        to = "Default",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "Default",
                        to = "Max",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    } }
            } },
        var = {
            saturationValue = 1,
            saturationValueMax = 0,
            brightnessValue = 1,
            brightnessValueWhite = 100,
            brightnessValueBlack = 0,
            contrastValue = 0,
            contrastValueMax = 0,
            saturationValueDefault = 1,
            contrastValueDefault = 0,
            brightnessValueDefault = 1,
            flashTimer = 0
        },
        ps = {
            ps_wingsLeft = {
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
                            v = 1
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_wingsLeft"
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
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.45, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 1.1, 1.1 } }
                        } }
                }
            },
            ps_wingsRight = {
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
                            v = 1
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_wingsRight"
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
                            n = "lifeTime",
                            v = 1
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
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 1.2, 1.2 } }
                        } }
                }
            },
            ps_flare = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_flare"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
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
                            v = 0.5
                        } }
                }
            },
            ps_bokeh = {
                renderStage = "RenderInFront",
                em = {
                    p = { {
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
                            n = "sprite",
                            v = "s_bokeh"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -10 },
                            max = { 10, 10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 2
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
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_flare"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_bokeh"
                    } }
            },
            OnDrawCustomOutline = {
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
                                } }
                        }
                    }, {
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
                            brightness = 1.5,
                            contrast = 1.5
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
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_wingsLeft"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_wingsRight"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_flare"
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = "saturationValue",
                            brightness = "brightnessValue",
                            contrast = "contrastValue"
                        }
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
                        name = "s_wingsLeft",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "ADDITIVE",
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wingsRight",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "ADDITIVE",
                        off = { 0, -16 },
                        flip = { 1, 0 }
                    } }
            }
        }
    },
    ["turbinewings.xml"] = {
        sp = {
            s_turbine = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 17
            },
            s_backPiece = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 17
            },
            s_strap = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 7
            },
            s_sideDust = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 20
            },
            s_jumpCloud = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 20
            },
            s_jumpSpeedlines = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 20
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_turbine",
                sprite = "s_turbine",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 9, 17 }, { 10, 17 }, { 11, 17 }, { 12, 17 }, { 11, 17 }, { 10, 17 } }
            }, {
                t = "InterpolationVec4Animation",
                name = "a_turbineRotLeftMove",
                time = 200,
                onState = "Movement.Horizontal",
                var = "turbineRotLeft",
                tVal = { 10, 0, 0, 1 }
            }, {
                t = "InterpolationVec4Animation",
                name = "a_turbineRotLeftIdle",
                time = 200,
                onState = "Movement.None",
                var = "turbineRotLeft",
                tVal = { 0, 0, 0, 1 }
            }, {
                t = "InterpolationVec4Animation",
                name = "a_turbineRotRightMove",
                time = 200,
                onState = "Movement.Horizontal",
                var = "turbineRotRight",
                tVal = { 10, 0, 0, 1 }
            }, {
                t = "InterpolationVec4Animation",
                name = "a_turbineRotRightIdle",
                time = 200,
                onState = "Movement.None",
                var = "turbineRotRight",
                tVal = { 0, 0, 0, 1 }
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
                name = "Movement",
                states = { "None", "Horizontal" },
                tr = { {
                        from = "Horizontal",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "None",
                        to = "Horizontal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            } },
        opt = {
            ShouldHover = true
        },
        var = {
            turbineRotLeft = { 0, 0, 0, 1 },
            turbinePosLeft = { -20, -24, 0 },
            turbinePosRight = { 20, -24, 0 },
            turbineRotRight = { 0, 0, 0, 1 }
        },
        ps = {
            ps_sideDust = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_sideDust"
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
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -30, -3 }, { 30, -3 } }
                        }, {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { -20, 0 }, { 20, 0 } }
                        }, {
                            k = "Select",
                            n = "flipX",
                            vals = { false, true }
                        } }
                }
            },
            ps_jumpClouds = {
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
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpCloud"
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
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.5, 1.5 } }
                        } }
                }
            },
            ps_jumpSpeedlines = {
                renderStage = "RenderBackpack",
                em = {
                    p = { {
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
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -30 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpSpeedlines"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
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
                            kf = { { 0, 1, 1 }, { 1, 1, 4 } }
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
                        onAction = "JUMP",
                        name = "ps_jumpSpeedlines"
                    } }
            },
            RenderBackpack = {
                acts = {
                    {
                        t = "SpriteRender",
                        name = "s_backPiece",
                        align = "CENTER",
                        off = { -16.5, -16 },
                        scale = { 1, 1 }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "turbinePosLeft"
                            }, {
                                t = "Rotate",
                                v = "turbineRotLeft"
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Right",
                                name = "s_turbine",
                                align = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Left",
                                name = "s_turbine",
                                align = "LEFT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true,
                                flip = { 1, 0 }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "turbinePosRight"
                            }, {
                                t = "Rotate",
                                v = "turbineRotRight"
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Right",
                                name = "s_turbine",
                                align = "LEFT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Left",
                                name = "s_turbine",
                                align = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true,
                                flip = { 1, 0 }
                            } }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_backPiece",
                        align = "CENTER",
                        off = { 16, -16 },
                        flip = { 1, 0 },
                        scale = { 1, 1 }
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
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpClouds"
                    }
                }
            },
            RenderFrontpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            }
        }
    },
    ["twilightaura.xml"] = {
        sp = {
            s_Aura = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 4
            },
            s_Rays = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 4
            },
            s_Sparkles = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 23
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_RandomSparkles",
                sprite = "s_Sparkles",
                frames = { { 12, 23 }, { 13, 23 } }
            } },
        sm = { {
                name = "PlayerAction",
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
            UserNameOffset = 18
        },
        ps = {
            ps_Rays = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -2, -28 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Rays"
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 0.5, 1.25, 1.25 }, { 1, 1.75, 1.75 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_Sparkles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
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
                            v = "s_Sparkles"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -20, -21 },
                            max = { 20, 21 }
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
                            kf = { { 0, 0 }, { 0.05, 1 }, { 0.1, 0 }, { 0.15, 1 }, { 0.2, 0 }, { 0.25, 1 }, { 0.3, 0 }, { 0.35, 1 }, { 0.4, 0 }, { 0.45, 1 }, { 0.5, 0 }, { 0.55, 1 }, { 0.6, 0 }, { 0.65, 1 }, { 0.7, 0 }, { 0.75, 1 }, { 0.8, 0 }, { 0.85, 1 }, { 0.9, 0 }, { 0.95, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.25,
                            max = 0.75
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 1,
                            max = 1.5
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -720, -360, 360, 720 }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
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
                                name = "ps_Sparkles"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_Rays"
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_Aura",
                        off = { 0, -32 },
                        scale = { 0.8, 0.8 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "PlayerAction.Move",
                        name = "ps_Sparkles"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_Rays"
                    } }
            }
        }
    },
    ["ultravioletcrown.xml"] = {
        sp = {
            s_Crown = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 10
            },
            s_CrystalSpike = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 15
            },
            s_Punch = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 15
            },
            s_Flash = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 15
            },
            s_Shard = {
                s = "particles8.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 1
            }
        },
        an = {
            {
                t = "SequenceAnimation",
                name = "a_Crown",
                loop = true,
                auto = true,
                seq = {
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 1000,
                        frames = { { 1, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 2, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 200,
                        frames = { { 1, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 3, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 4, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 100,
                        frames = { { 1, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 5, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 200,
                        frames = { { 1, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 6, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 7, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 5, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 200,
                        frames = { { 1, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 2, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 100,
                        frames = { { 1, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 3, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 100,
                        frames = { { 1, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 2, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 1, 10 } }
                    },
                    {
                        t = "SpriteAnimation",
                        sprite = "s_Crown",
                        time = 50,
                        frames = { { 6, 10 } }
                    }
                }
            },
            {
                t = "SpriteAnimation",
                name = "a_CrystalSpike",
                sprite = "s_CrystalSpike",
                time = 600,
                loop = true,
                onState = "HideBody.Yes",
                frames = { { 0, 15 }, { 1, 15 }, { 2, 15 }, { 3, 15 }, { 4, 15 }, { 5, 15 }, { 6, 15 }, { 7, 15 }, { 8, 15 }, { 9, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Shard",
                sprite = "s_Shard",
                time = 300,
                frames = { { 8, 1 }, { 10, 1 } }
            }
        },
        sm = { {
                name = "HideBody",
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
            UserNameOffset = 6,
            TransformOnPunch = true
        },
        ps = {
            ps_Flash = {
                updateStage = "OnPunchBegin",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -28 }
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
                            v = "s_Flash"
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.2, 0.2 }, { 1, 1.2, 1.2 } }
                        } }
                }
            },
            ps_Punch = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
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
                            v = "s_Punch"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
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
                            upSpeed = -600
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 2400 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 400,
                            max = 800
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        } }
                }
            },
            ps_Shard = {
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
                            v = "s_Shard"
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
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 400,
                            max = 800
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 150,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Crown",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true,
                        off = { 0, -16 }
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "Scale",
                                v = { 0.8, 0.8, 1 }
                            }, {
                                t = "SpriteRender",
                                onState = "HideBody.Yes",
                                name = "s_CrystalSpike",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_Shard"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_Shard"
                    } }
            }
        }
    },
    ["ultravioletwings.xml"] = {
        sp = {
            ColorWingSprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 16
            },
            ShardsSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 21
            },
            SmokeSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 21
            },
            TrailSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 21
            },
            WingSprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 16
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
                        frames = { { 7, 16 } }
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "SpriteAnimation",
                        sprite = "WingSprite",
                        time = 200,
                        frames = { { 8, 16 }, { 9, 16 } }
                    }, {
                        t = "SpriteAnimation",
                        sprite = "WingSprite",
                        frames = { { 7, 16 } }
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "SpriteAnimation",
                        sprite = "WingSprite",
                        frames = { { 10, 16 } }
                    }, {
                        t = "DelayAnimation"
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "ShardsAnimation",
                sprite = "ShardsSprite",
                time = 200,
                frames = { { 8, 21 }, { 9, 21 } }
            },
            {
                t = "SpriteAnimation",
                name = "SmokeAnimation",
                sprite = "SmokeSprite",
                time = 800,
                frames = { { 10, 21 }, { 11, 21 }, { 12, 21 }, { 13, 21 }, { 14, 21 }, { 15, 21 }, { 16, 21 }, { 17, 21 } }
            },
            {
                t = "SpriteAnimation",
                name = "multiColourAnim",
                sprite = "ColorWingSprite",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 4, 16 }, { 5, 16 } }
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
                            saturation = 10,
                            brightness = 1,
                            contrast = 1
                        }
                    }, {
                        t = "AvatarOutline"
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = 1,
                            brightness = 10,
                            contrast = 1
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
    ["unhelpfulhand.xml"] = {
        sp = {
            s_capeBack = {
                s = "particles12.png",
                w = 32,
                h = 32
            },
            s_hand_on_top = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 10
            },
            s_punch_hand = {
                s = "particles12.png",
                w = 32,
                h = 32
            },
            s_double_jump_hand = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 10
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_cape",
                sprite = "s_capeBack",
                time = 100,
                loop = true,
                auto = false,
                onState = "Motion.Idle",
                frames = { { 7, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "moving",
                sprite = "s_capeBack",
                time = 600,
                loop = true,
                auto = false,
                onState = "HandWalking.GoingToTarget",
                frames = { { 8, 10 }, { 9, 10 }, { 10, 10 }, { 11, 10 }, { 12, 10 }, { 13, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "fallTopHand",
                sprite = "s_hand_on_top",
                time = 400,
                loop = false,
                auto = false,
                onState = "Motion.BeforeFall",
                frames = { { 16, 10 }, { 15, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "fallTopHand_fall",
                sprite = "s_hand_on_top",
                time = 50,
                loop = true,
                auto = false,
                onState = "Motion.Fall",
                frames = { { 15, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "on_punch",
                sprite = "s_punch_hand",
                time = 400,
                loop = true,
                auto = false,
                onState = "Action.Punch|Action.PunchAfter",
                frames = { { 17, 10 }, { 18, 10 }, { 19, 10 }, { 20, 10 } }
            },
            {
                t = "InterpolationFloatAnimation",
                name = "fishMove_afterfall",
                time = 50,
                loop = false,
                onState = "Motion.AfterFall|Motion.Fall",
                var = "fishPositionVariable.x",
                tVar = "targetPosition.x"
            },
            {
                t = "InterpolationFloatAnimation",
                name = "i_fishSnapped",
                time = 15000,
                loop = false,
                onState = "HandWalking.GoingToTarget",
                var = "fishPositionVariable.x",
                tVar = "targetPosition.x",
                offVar = "targetOffset.x"
            },
            {
                t = "InterpolationFloatAnimation",
                name = "upperHandMove",
                time = 250,
                loop = false,
                onState = "Motion.BeforeFall",
                var = "upperhandOffsetTemp.y",
                tVal = -26
            },
            {
                t = "InterpolationFloatAnimation",
                name = "upperHandMoveBack",
                time = 350,
                loop = false,
                onState = "Motion.AfterFall",
                var = "upperhandOffsetTemp.y",
                tVal = -50
            },
            {
                t = "SpriteCurveAnimation",
                name = "hand_on_top_alpha_on",
                sprite = "s_hand_on_top",
                time = 200,
                loop = false,
                auto = false,
                onState = "Motion.BeforeFall",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.4, 1 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "hand_on_top_alpha_off_idle",
                sprite = "s_hand_on_top",
                time = 50,
                loop = true,
                onState = "Motion.Idle|Motion.Horizontal",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "hand_on_top_alpha_off_afterfall",
                sprite = "s_hand_on_top",
                time = 200,
                loop = false,
                onState = "Motion.AfterFall",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "hand_on_left_alpha_on",
                sprite = "s_capeBack",
                time = 200,
                loop = false,
                onState = "Motion.AfterFall",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "hand_on_left_alpha_off_duringfall",
                sprite = "s_capeBack",
                time = 50,
                loop = true,
                onState = "Motion.Fall|Motion.BeforeFall",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "hand_on_left_alpha_on_idleForce",
                sprite = "s_capeBack",
                time = 50,
                loop = true,
                onState = "Motion.Idle|Motion.Horizontal",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "hand_on_left_alpha_off_idle",
                sprite = "s_capeBack",
                time = 200,
                loop = false,
                onState = "Motion.BeforeJump",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 0 } }
                    } }
            }
        },
        sm = {
            {
                name = "Action",
                states = { "None", "Punch", "PunchAfter" },
                tr = { {
                        from = "PunchAfter",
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
                        from = "Punch",
                        to = "PunchAfter",
                        cond = {
                            mode = "or",
                            list = {}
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
                name = "HandWalking",
                states = { "GoingToTarget", "TargetReached" },
                tr = { {
                        from = "GoingToTarget",
                        to = "TargetReached",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 3,
                                    op = "LessOrEqual",
                                    n = "targetDistance.x"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = -3,
                                    op = "GreaterOrEqual",
                                    n = "targetDistance.x"
                                } }
                        }
                    }, {
                        from = "TargetReached",
                        to = "GoingToTarget",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 3,
                                    op = "Greater",
                                    n = "targetDistance.x"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = -3,
                                    op = "Less",
                                    n = "targetDistance.x"
                                } }
                        }
                    } }
            },
            {
                name = "Motion",
                states = { "Idle", "BeforeJump", "Jump", "Fall", "BeforeFall", "AfterFall", "Horizontal" },
                tr = {
                    {
                        from = "Jump|Horizontal",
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
                        from = "Idle|Horizontal",
                        to = "BeforeJump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    },
                    {
                        from = "BeforeJump",
                        to = "Jump",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    },
                    {
                        from = "Idle|Jump|Horizontal",
                        to = "BeforeFall",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "BeforeFall",
                        to = "Fall",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    },
                    {
                        from = "Fall",
                        to = "AfterFall",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "AfterFall",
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
                    },
                    {
                        from = "AfterFall",
                        to = "BeforeJump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPSTART"
                                } }
                        }
                    },
                    {
                        from = "AfterFall",
                        to = "Horizontal",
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
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Idle",
                        to = "Horizontal",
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
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            IgnorePunchTypeCheck = false,
            IgnoreDefaultDamagedTileEffect = false
        },
        var = {
            baloonOffsetIdle = { 0, 0, 0 },
            baloonOffset = { 0, 0, 0 },
            baloonOffsetRight = { -50, 0, 0 },
            baloonOffsetLeft = { 50, 0, 0 },
            playerPositionVariable = { 0, 0, 0 },
            fishPositionVariable = { 0, 0, 0 },
            fishPositionVariableTemp = { 0, 0, 0 },
            facingVariable = { 1, 1, 1 },
            sittingOffset = { 0, 0, 0 },
            localScale = { 1, 1, 1 },
            upperhandOffset = { 0, -50, 0 },
            upperhandOffsetTemp = { 0, -50, 0 },
            targetPosition = { 0, 0, 0 },
            targetDistance = { 0, 0, 0 },
            targetOffset = { 32, 0, 0 }
        },
        ps = {
            punch_start_particle_left = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -8, 0 }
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
                            v = "s_punch_hand"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -38 }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 192 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "flipX",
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
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        } }
                }
            },
            punch_start_particle_right = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 8, 0 }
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
                            n = "offset",
                            v = { 0, -38 }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 192 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch_hand"
                        }, {
                            k = "Set",
                            n = "flipX",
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
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        } }
                }
            },
            jumpHand = {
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
                            v = { 0, 12 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_double_jump_hand"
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
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        } }
                }
            }
        },
        rr = {
            OnEnteredToWorld = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariable.x",
                        rhs = "playerPositionVariable.x",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariableTemp.x",
                        rhs = "playerPositionVariable.x",
                        op = "Set"
                    } }
            },
            OnRespawned = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariable.x",
                        rhs = "playerPositionVariable.x",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariableTemp.x",
                        rhs = "playerPositionVariable.x",
                        op = "Set"
                    } }
            },
            OnItemEquipped = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariable.x",
                        rhs = "playerPositionVariable.x",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "fishPositionVariableTemp.x",
                        rhs = "playerPositionVariable.x",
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
                                lhs = "fishPositionVariableTemp.x",
                                rhs = "fishPositionVariable.x",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "fishPositionVariableTemp.x",
                                rhs = "playerPositionVariable.x",
                                op = "Substract"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "fishPositionVariableTemp.x",
                                rhs = "facingVariable.x",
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
                                lhs = "playerPositionVariable.x",
                                rhs = "baloonOffsetIdle.x",
                                op = "Substract"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "targetPosition",
                                rhs = "playerPositionVariable",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "targetPosition",
                                rhs = "baloonOffset",
                                op = "Add"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "targetDistance.x",
                                rhs = "targetPosition.x",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "targetDistance.x",
                                rhs = "fishPositionVariable.x",
                                op = "Substract"
                            },
                            {
                                t = "ArithmethicOperation",
                                onState = "HandWalking.GoingToTarget",
                                lhs = "targetOffset.x",
                                rhs = "-32",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                onState = "HandWalking.TargetReached",
                                lhs = "targetOffset.x",
                                rhs = "0",
                                op = "Set"
                            },
                            {
                                t = "ArithmethicOperation",
                                lhs = "targetOffset.x",
                                rhs = "facingVariable.x",
                                op = "Multiply"
                            }
                        }
                    },
                    {
                        t = "Translate",
                        v = "baloonOffsetIdle"
                    },
                    {
                        t = "Translate",
                        v = "fishPositionVariableTemp"
                    },
                    {
                        t = "SpriteRender",
                        name = "s_capeBack",
                        align = "DOWN_CENTER"
                    }
                }
            },
            RenderFrontpack = {
                acts = { {
                        t = "Translate",
                        v = "upperhandOffsetTemp"
                    }, {
                        t = "SpriteRender",
                        name = "s_hand_on_top",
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
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "punch_start_particle_left"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "punch_start_particle_right"
                    } }
            },
            OnPunchStop = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_start_particle_left"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_start_particle_right"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "jumpHand"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "jumpHand"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_start_particle_left"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_start_particle_right"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "punch_start_particle_left"
                    }, {
                        t = "ParticleSystemRender",
                        name = "punch_start_particle_right"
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
                        name = "s_capeBack",
                        align = "DOWN_CENTER",
                        off = { -32, 2 }
                    } }
            }
        }
    },
    ["uzxiscultistlocket.xml"] = {
        sp = {
            s_pendant = {
                s = "player_cosmetics4.png",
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
                fy = 5
            },
            s_flash = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 6
            },
            s_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 5
            },
            s_break = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 5
            },
            s_death = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 6
            },
            s_sparkles = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 5
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_transform",
                time = 500,
                loop = true,
                onState = "Main.Idle",
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_walk",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Main.Walk",
                frames = { { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_transform",
                time = 300,
                loop = true,
                onState = "Main.Jump",
                frames = { { 9, 5 }, { 10, 5 }, { 11, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_transform",
                time = 300,
                loop = true,
                onState = "Main.Fall",
                frames = { { 12, 5 }, { 13, 5 }, { 14, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_transform",
                time = 300,
                loop = true,
                onState = "Main.PunchOnGround|Main.PunchInAir",
                frames = { { 8, 6 }, { 9, 6 }, { 10, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flash",
                sprite = "s_flash",
                time = 400,
                frames = { { 14, 6 }, { 11, 6 }, { 12, 6 }, { 13, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_death",
                sprite = "s_death",
                time = 800,
                frames = { { 7, 6 }, { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 4, 6 }, { 5, 6 }, { 6, 6 } }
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
            },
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
            }
        },
        opt = {
            AllowChangePunchType = true,
            IncludeAllActions = true,
            HideAvatarOnDeath = false
        },
        ps = {
            p_flash = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Transition",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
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
                            v = "s_flash"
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
            p_flashRespawn = {
                updateStage = "OnRespawned",
                updateState = "IsTransformed.Yes",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -680 }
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        } }
                }
            },
            ps_punchCurved = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 16, -18 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            v = "s_slash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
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
            ps_break = {
                updateStage = "OnDestroyedTile",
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
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_killedAnim = {
                updateStage = "OnKilled",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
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
                            v = { 0, -32 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        } }
                }
            },
            ps_Sparkles = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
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
                            v = "s_sparkles"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -16 },
                            max = { 10, 16 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.05, 1 }, { 0.1, 0 }, { 0.15, 1 }, { 0.2, 0 }, { 0.25, 1 }, { 0.3, 0 }, { 0.35, 1 }, { 0.4, 0 }, { 0.45, 1 }, { 0.5, 0 }, { 0.55, 1 }, { 0.6, 0 }, { 0.65, 1 }, { 0.7, 0 }, { 0.75, 1 }, { 0.8, 0 }, { 0.85, 1 }, { 0.9, 0 }, { 0.95, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.25,
                            max = 0.75
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 1,
                            max = 1.5
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -720, -360, 360, 720 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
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
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "IsDying.True",
                        name = "s_death",
                        align = "CENTER",
                        off = { 0, -8 }
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pendant",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "ps_killedAnim"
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
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            EndFrame = { 19, 5 }
        }
    },
    ["volcaniccannon.xml"] = {
        sp = {
            s_cannon = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 8
            },
            s_ember = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 21
            },
            s_muzzleFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 0
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_cannon",
                sprite = "s_cannon",
                time = 400,
                loop = true,
                onState = "Idle.No",
                frames = { { 0, 8 }, { 1, 8 }, { 2, 8 }, { 3, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_cannonIdle",
                sprite = "s_cannon",
                time = 400,
                loop = true,
                onState = "Idle.Yes",
                frames = { { 4, 8 }, { 5, 8 }, { 6, 8 }, { 7, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_punch",
                time = 200,
                frames = { { 30, 0 }, { 31, 0 } }
            } },
        sm = { {
                name = "Idle",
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
                                    t = "IsAction",
                                    v = "PUNCH"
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
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmBuild = false,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false
        },
        ps = {
            ps_ember = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 16, 8 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.1,
                            max = 0.3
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
                            v = "s_ember"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 210,
                            aMax = 330,
                            rMin = 5,
                            rMax = 15,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -90,
                            max = 90
                        } }
                }
            },
            ps_muzzleFlash = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 2, 24 }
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
                            v = "s_muzzleFlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.2, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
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
            ps_punch = {
                updateStage = "RenderBackHandItem",
                updateState = "Punch.Yes",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 19 }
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Idle.Yes",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -90
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Punch.No",
                        name = "ps_ember"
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
            RenderBackArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Punch.Yes",
                        type = "PositionSinPulse",
                        sets = {
                            period = 200,
                            scale = -2,
                            clamp = true
                        }
                    } }
            },
            RenderBackHandItem = {
                acts = {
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
                        name = "ps_ember"
                    },
                    {
                        t = "Group",
                        onState = "Idle.Yes",
                        acts = { {
                                t = "Rotate",
                                v = { 180, 0, 0, 1 }
                            }, {
                                t = "Translate",
                                v = { -2, -8, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_cannon",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                flip = { 1, 0 },
                                rotPt = { 0, 1 }
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Punch.Yes",
                        acts = { {
                                t = "Rotate",
                                v = { 90, 0, 0, 1 }
                            }, {
                                t = "Translate",
                                v = { -6, 0, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_cannon",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                rotPt = { 0, 1 }
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_muzzleFlash"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_muzzleFlash"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Punch.No",
                        acts = { {
                                t = "Group",
                                onState = "Idle.No",
                                acts = { {
                                        t = "Translate",
                                        v = { -4, 2, 0 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_cannon",
                                        align = "CENTER",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        rotOff = true,
                                        rotPt = { 0, 1 }
                                    } }
                            } }
                    }
                }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            RenderObjectName = "VolcanicCannonTileStamp",
            RenderDefaultCracks = true,
            EndFrame = { 29, 18 }
        }
    },
    ["volcaniccrown.xml"] = {
        sp = {
            s_hat = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 14
            },
            s_hat_glow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 14
            },
            smoke = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 20
            },
            ember = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 21
            },
            fire = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 18
            },
            meteor = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 18
            },
            HitSpark_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            trail_Sprite = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "HitSpark_Anim",
                sprite = "HitSpark_Sprite",
                time = 200,
                loop = false,
                auto = false,
                frames = { { 30, 18 }, { 30, 19 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "hat",
                sprite = "s_hat_glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "smoke_anim",
                sprite = "smoke",
                time = 800,
                auto = true,
                frames = { { 20, 20 }, { 21, 20 }, { 22, 20 }, { 23, 20 } }
            }, {
                t = "SpriteAnimation",
                name = "trail_anim",
                sprite = "trail_Sprite",
                time = 1200,
                auto = true,
                frames = { { 3, 0 }, { 4, 0 } }
            } },
        opt = {
            IncludeAllActions = true,
            UserNameOffset = 8,
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAT",
            PlayDefaultPunchAudio = false
        },
        ps = {
            ember_particle_left = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -7, -40 }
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
                            v = 0.6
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
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "ember"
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
                            v = false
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
                            max = 1.25
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 50,
                            aMax = 95,
                            rMin = -20,
                            rMax = -60,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        } }
                }
            },
            ember_particle_right = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 7, -40 }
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
                            v = 0.6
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
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "ember"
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
                            v = false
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
                            max = 1.25
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -50,
                            aMax = -95,
                            rMin = 20,
                            rMax = 60,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        } }
                }
            },
            fire_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -38 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.08
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "fire"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -40, -36 }, { 40, -36 }, { 0, -46 } }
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
                            n = "initialAlpha",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.3,
                            max = 0.5
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.5, 1 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            },
            meteor_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -48 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            v = "meteor"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -40, -32 }, { 40, -32 }, { 0, -42 } }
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
            hitSpark_particle = {
                secondary = "trail_particle",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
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
                            v = { 2, 2 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.1,
                            max = 0.4
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 30,
                            aMax = 330,
                            rMin = 80,
                            rMax = 200,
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
            },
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
                            v = 80
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        } }
                },
                pt = {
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
                            v = 1.2
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 150
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 0.4, 1, 1 }, { 0.8, 0.3, 0.3 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.8, 0 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        } }
                }
            },
            smoke_particle = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 1.5, -49 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.5,
                            max = 2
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
                            v = "smoke"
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
                            k = "Set",
                            n = "finalScale",
                            v = { 2, 2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -40 }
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
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "fire_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "meteor_particle"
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
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "smoke_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ember_particle_left"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ember_particle_right"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_particleTrail"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hitSpark_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ember_particle_left"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ember_particle_right"
                    }, {
                        t = "ParticleSystemOff",
                        name = "smoke_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "fire_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "meteor_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hitSpark_particle"
                    } }
            },
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_hat",
                        align = "DOWN_CENTER",
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_hat_glow",
                        align = "DOWN_CENTER",
                        off = { 0, -16 }
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 29, 18 }
        }
    },
    ["volcanicgauntlets.xml"] = {
        sp = {
            s_punch = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 26
            },
            s_gloveBack = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 8
            },
            s_gloveBack_glow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 8
            },
            s_gloveFront = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 8
            },
            s_gloveFront_glow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 8
            },
            s_aura = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 19
            },
            s_Trail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 26
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_gloveFront_glow",
                sprite = "s_gloveFront_glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_gloveBack_glow",
                sprite = "s_gloveBack_glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_punch",
                time = 200,
                frames = { { 12, 26 }, { 13, 26 }, { 14, 26 }, { 15, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "a_aura",
                sprite = "s_aura",
                frames = { { 23, 18 }, { 24, 18 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Trail",
                sprite = "s_Trail",
                time = 400,
                frames = { { 12, 26 }, { 13, 26 }, { 14, 26 }, { 15, 26 } }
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
                name = "Horizontal",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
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
                                    n = "speed.x",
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
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmBuild = true,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false,
            TargetPosUseTileHealth = true,
            IgnoreDefaultDamagedTileEffect = true
        },
        var = {
            thrustVel = { 0, 0 },
            platformVel = { 0, 0 },
            ["Player.GetFacing"] = 0
        },
        ps = {
            ps_punchBack = {
                updateStage = "RenderBackHandItem",
                updateState = "Punch.Yes",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -2, 6 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.01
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
                            v = "s_punch"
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
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.5, 0 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 1, 0.9, 0 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0.5 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 0.6
                        } }
                }
            },
            ps_punchFront = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 10 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.01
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
                            v = "s_punch"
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
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.5, 0 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 1, 0.9, 0 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0.5 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 0.6
                        } }
                }
            },
            ps_thrustBack = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 12, 24 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.07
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
                            v = "s_punch"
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
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            src = "thrustVel"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.5, 0 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 1, 0.9, 0 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0.5 } }
                        } }
                }
            },
            ps_thrustFront = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 1, 13 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.07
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
                            v = "s_punch"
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
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            src = "thrustVel"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.5, 0 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 1, 0.9, 0 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0.5 } }
                        } }
                }
            },
            ps_frontSmoke = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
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
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -8, 0 }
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
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, -7 },
                            max = { 5, -10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.75 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.75, 0.75 } }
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
                renderStage = "RenderBackHandItem",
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
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 10, 0 }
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
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, -7 },
                            max = { 5, -10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.75 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.75, 0.75 } }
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
            ps_Platform = {
                updateStage = "RenderHandItem",
                updateState = "Moving.Yes",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 40, 19 }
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
                            v = "s_Trail"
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
                            n = "initialVelocity",
                            src = "platformVel"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0.5 } }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 1, 0.65, 0 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.9, 0 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 1, 1 },
                            max = { 0.8, 0.8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        } }
                }
            },
            ps_Trail = {
                updateStage = "RenderHandItem",
                updateState = "Horizontal.Yes",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 5, 19 }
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
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.3
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Trail"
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
                            kf = { { 0, 0 }, { 0.1, 0.5 }, { 0.3, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 0.9 }, { 1, 1, 0.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.65, 0 }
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "thrustVel",
                        rhs = "30,20",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "thrustVel.x",
                        rhs = "Player.GetFacing",
                        op = "Multiply"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "platformVel",
                        rhs = "-95,0",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "platformVel.x",
                        rhs = "Player.GetFacing",
                        op = "Multiply"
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
                        t = "Group",
                        onState = "Moving.Yes",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "Face",
                                sets = {
                                    face = "MAD"
                                }
                            }, {
                                t = "Group",
                                onState = "Punch.No",
                                acts = { {
                                        t = "AvatarTransform",
                                        cls = "ArmAngle",
                                        sets = {
                                            armName = "arm1Angle",
                                            armAngle = -50
                                        }
                                    } }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    armAngle = -50
                                }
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
                        t = "Group",
                        onState = "Moving.Yes",
                        acts = { {
                                t = "Group",
                                onState = "Punch.No",
                                acts = { {
                                        t = "ParticleSystemUpdate",
                                        name = "ps_thrustBack"
                                    } }
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_thrustFront"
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
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    }, {
                        t = "Group",
                        onState = "Moving.No",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    pointTowardsPunchTarget = true
                                }
                            } }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_gloveFront",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        name = "s_gloveFront_glow",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "Group",
                        onState = "Moving.No",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onState = "Punch.Yes",
                                name = "ps_punchFront"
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
                        t = "SpriteRender",
                        name = "s_gloveBack",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -2, 5 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_gloveBack_glow",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -3, 5 },
                        rotPt = { 0, 1 }
                    } }
            }
        },
        ts = {
            RenderObjectName = "VolcanicGauntletsTileStamp",
            RenderDefaultCracks = true
        }
    },
    ["watermelonaxe.xml"] = {
        sp = {
            s_axe = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 3,
                fy = 12
            },
            s_punch_watermelon = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 12
            },
            s_punch_watermelon_trail = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 27
            },
            s_punch_splash = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 27
            },
            s_punch_chunks = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 27
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_axe_equip",
                sprite = "s_axe",
                auto = false,
                onState = "Action.None",
                frames = { { 3, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_axe_punch",
                sprite = "s_axe",
                auto = false,
                onState = "Action.Punch",
                frames = { { 4, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_punch_watermelon_trail",
                sprite = "s_punch_watermelon_trail",
                auto = false,
                frames = { { 17, 27 }, { 18, 27 } }
            }, {
                t = "SpriteAnimation",
                name = "a_punch_chunks",
                sprite = "s_punch_chunks",
                auto = false,
                frames = { { 16, 27 }, { 17, 27 }, { 18, 27 } }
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
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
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
                    } }
            } },
        opt = {
            RenderFrontArmInfected = true,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInTheFront = true,
            IgnoreDefaultDamagedTileEffect = true
        },
        var = {
            ["Player.GetFacing"] = 0,
            ["trail.velocity.original"] = { -40, 0, 0 },
            ["trail.velocity.final"] = { 50, 50 },
            ["Punch.GetPosition"] = { 0, 0, 0 },
            ["Context.GetPosition"] = { 0, 0, 0 }
        },
        ps = {
            ps_punch = {
                secondary = "ps_punch_trail",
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch_watermelon"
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
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -600, 600 }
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
            ps_punch_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 80
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch_watermelon_trail"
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
                            n = "initialVelocity",
                            src = "trail.velocity.final"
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
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -600, 600 }
                        } }
                }
            },
            ps_chunks = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 20
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch_chunks"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 0.75
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 60,
                            rMax = 100,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        } }
                }
            },
            ps_splash = {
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
                            v = "s_punch_splash"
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
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.2, 1.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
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
                        v = { 4, -7, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_axe",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotPt = { 0, 1 }
                    } }
            },
            Update = {
                acts = { {
                        t = "Group",
                        onState = "Action.Punch",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "trail.velocity.final",
                                rhs = "Punch.GetPosition",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "trail.velocity.final",
                                rhs = "Context.GetPosition",
                                op = "Substract"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "trail.velocity.final",
                                rhs = "trail.velocity.original",
                                op = "Normalize"
                            } }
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
                        name = "ps_punch"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "Group",
                        onState = "Action.Punch",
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
                                    armAngle = 1500,
                                    isAdditive = true
                                }
                            } }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_splash"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_chunks"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_splash"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_chunks"
                    } }
            }
        }
    },
    ["watermelonchunkzooka.xml"] = {
        sp = {
            s_Chunkzooka = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 14
            },
            s_MuzzleFlash = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 22
            },
            s_Punch = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 22
            },
            s_Splat = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 22
            },
            s_Crack = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 23
            },
            s_Chunk = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 22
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
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmBuild = true,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false
        },
        ps = {
            Chunks = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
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
                            v = "s_Chunk"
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
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 100,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 0,
                            max = 360
                        } }
                }
            },
            MuzzleFlash = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                renderStage = "RenderBackHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 7, 21 }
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
                            v = "s_MuzzleFlash"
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
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                secondary = "Splat",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 6, 3 }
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
                            v = "s_Punch"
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
                            n = "initialAngle",
                            v = 90
                        } }
                }
            },
            Splat = {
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
                            v = 0.4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Splat"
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
            }
        },
        rr = {
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Emotion",
                        sets = {
                            emotion = "WRY"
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
            RenderBackArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionSinPulse",
                        sets = {
                            period = 200,
                            scale = -2,
                            clamp = true
                        }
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
                        name = "s_Chunkzooka",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 8, -6 },
                        rotPt = { 0, 1 }
                    } }
            }
        },
        ts = {
            s = "particles10.png",
            FrameCount = 4,
            EndFrame = { 10, 23 }
        }
    },
    ["watermelonfidgetspinnerwings.xml"] = {
        sp = {
            s_spinner = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 28
            },
            s_JumpParticles = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 25
            }
        },
        an = { {
                t = "CurveAnimationFloat",
                name = "a_rotationSpeedJump",
                time = 10000,
                loop = true,
                onState = "Action.Jump",
                curves = { {
                        name = "rotation_speed",
                        kf = { { 0, 800 }, { 1, 800 } }
                    } }
            }, {
                t = "CurveAnimationFloat",
                name = "a_rotationSpeedInAir",
                time = 1000,
                loop = false,
                onState = "Action.InAir",
                curves = { {
                        name = "rotation_speed",
                        kf = { { 0, 800 }, { 1, 400 } }
                    } }
            } },
        sm = { {
                name = "Action",
                states = { "None", "Jump", "InAir" },
                tr = { {
                        from = "InAir",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Jump",
                        to = "InAir",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None|InAir",
                        to = "Jump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    }, {
                        from = "None",
                        to = "InAir",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            } },
        var = {
            DeltaTime = 0,
            rotation_speed = 10,
            spinner_rotation = { 0, 0, 0, 1 },
            spinner_offset = { 0, -16, 0 }
        },
        ps = {
            ps_JumpParticles = {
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
                            v = "s_JumpParticles"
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
                            n = "interpolateAlpha",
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
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PLAYER_SHADOW"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MANNEQUIN"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_COLORED_SHADOW"
                                } }
                        }
                    }, {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "spinner_rotation.x",
                                rhs = "0",
                                op = "Set"
                            } }
                    }, {
                        t = "Group",
                        onState = "Action.InAir|Action.Jump",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "DeltaTime",
                                rhs = "rotation_speed",
                                op = "Multiply"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "spinner_rotation.x",
                                rhs = "DeltaTime",
                                op = "Add"
                            } }
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "Translate",
                        v = "spinner_offset"
                    }, {
                        t = "Rotate",
                        v = "spinner_rotation"
                    }, {
                        t = "Translate",
                        v = { 0, 1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_spinner",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_JumpParticles"
                    } }
            }
        }
    },
    ["webbedwarriorgloves.xml"] = {
        sp = {
            s_glove1 = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 30
            },
            s_glove2 = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 30
            },
            s_web = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 4
            },
            s_webRing = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_glove_idle",
                sprite = "s_glove2",
                loop = true,
                auto = true,
                onState = "Grip.No",
                frames = { { 27, 30 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glove_punch",
                sprite = "s_glove2",
                loop = true,
                auto = true,
                onState = "Grip.Yes",
                frames = { { 28, 30 } }
            } },
        sm = { {
                name = "Web",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "LessOrEqual",
                                    n = "web.timer"
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "web.timer"
                                } }
                        }
                    } }
            }, {
                name = "Grip",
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
            IncludeAllActions = true,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            DefaultRenderMannequinHandItem = false,
            RenderBackArmInTheFront = false
        },
        var = {
            ["web.timer"] = 0,
            ["web.duration"] = 2,
            ["web.lifetime"] = 0,
            DeltaTime = 0
        },
        ps = {
            ps_web = {
                em = {
                    att = "targetPos",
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
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            src = "web.lifetime"
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_webRing"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.95, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_webHit = {
                em = {
                    att = "targetPos",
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
                            n = "checkParticleNumToEmit",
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
                            n = "lifeTime",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_webRing"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.95, 1 }, { 1, 0 } }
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
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "Group",
                        onState = "Web.Yes",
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
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    pointTowardsPunchTarget = true
                                }
                            } }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "web.timer",
                        rhs = "DeltaTime",
                        op = "Substract"
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_glove1",
                        align = "UPPER_CENTER",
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
                                    t = "IsSitting",
                                    v = false,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "Group",
                        onState = "Web.Yes",
                        acts = { {
                                t = "Translate",
                                v = { 0, 10, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_web",
                                alignL = "LEFT_CENTER",
                                alignR = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                stretch = true
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_webHit"
                            } }
                    } }
            },
            RenderBackHandItem = {
                val = "shoulder",
                acts = { {
                        t = "StopIf",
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
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_glove2",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true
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
                        t = "Group",
                        onState = "Web.Yes",
                        acts = { {
                                t = "Translate",
                                v = { 0, 10, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_web",
                                alignL = "LEFT_CENTER",
                                alignR = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                stretch = true
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_webHit"
                            } }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "web.duration",
                        rhs = "0.4",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "web.lifetime",
                        rhs = "0.4",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "web.timer",
                        rhs = "web.duration",
                        op = "Set"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_web"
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
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "web.duration",
                        rhs = "2.5",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "web.lifetime",
                        rhs = "2.5",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "web.timer",
                        rhs = "web.duration",
                        op = "Set"
                    } }
            }
        }
    },
    ["whirlpool.xml"] = {
        sp = {
            item_sprite = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 26
            },
            s_waterDrop = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 20
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "equip_anim",
                sprite = "item_sprite",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 11, 26 }, { 12, 26 }, { 13, 26 }, { 14, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "a_waterDrop",
                sprite = "s_waterDrop",
                time = 1000,
                loop = true,
                auto = false,
                frames = { { 10, 20 }, { 7, 20 }, { 8, 20 }, { 9, 20 } }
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
            IsToRenderPants = false,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            ClothingOffsetFromShoes = -7,
            ShouldHover = true,
            UserNameOffset = 8,
            IgnorePunchTypeCheck = true,
            IsSurfboard = true
        },
        ps = {
            ember_particle_left = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -7, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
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
                            n = "useCharacterPos",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_waterDrop"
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
                            v = false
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
                            n = "offset",
                            min = { 0, -7 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 50,
                            aMax = 0,
                            rMin = -30,
                            rMax = -80,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        } }
                }
            },
            ember_particle_right = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 7, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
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
                            n = "useCharacterPos",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_waterDrop"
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
                            v = false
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
                            n = "offset",
                            min = { 0, -7 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -50,
                            aMax = 0,
                            rMin = 30,
                            rMax = 80,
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
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_sprite",
                        off = { 0, -10 }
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
                                    t = "IsSitting",
                                    v = true
                                } }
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
                        onState = "Punch.No",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 310
                        }
                    } }
            }
        }
    },
    ["whiteelephantmount.xml"] = {
        sp = {
            s_body = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 10
            },
            s_head = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 9
            },
            s_headPunch = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 9
            },
            s_punch = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 14
            },
            s_trunk = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 10
            },
            s_tusk = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 9
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle1",
                sprite = "s_body",
                time = 800,
                loop = true,
                onState = "Movement.Idle",
                frames = { { 0, 10 }, { 1, 10 }, { 2, 10 }, { 3, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_idle2",
                sprite = "s_head",
                time = 800,
                loop = true,
                onState = "Movement.Idle",
                frames = { { 0, 9 }, { 1, 9 }, { 2, 9 }, { 3, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_move1",
                sprite = "s_body",
                time = 400,
                loop = true,
                onState = "Movement.Move",
                frames = { { 4, 10 }, { 5, 10 }, { 6, 10 }, { 7, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_move2",
                sprite = "s_head",
                time = 400,
                loop = true,
                onState = "Movement.Move",
                frames = { { 4, 9 }, { 5, 9 }, { 6, 9 }, { 7, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump1",
                sprite = "s_head",
                time = 400,
                loop = true,
                onState = "Movement.Jump",
                frames = { { 8, 9 }, { 9, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump2",
                sprite = "s_body",
                time = 400,
                loop = true,
                onState = "Movement.Jump",
                frames = { { 8, 10 }, { 9, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall1",
                sprite = "s_head",
                time = 400,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 10, 9 }, { 11, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall2",
                sprite = "s_body",
                time = 400,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 10, 10 }, { 11, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_trunk",
                time = 400,
                loop = true,
                onState = "Action.Punch",
                frames = { { 26, 10 }, { 27, 10 } }
            }
        },
        sm = {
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
            ClothingOffsetFromShoes = -11,
            IgnoreDefaultDamagedTileEffect = false,
            IsToRenderPants = false,
            RenderShoesWithMermaidTail = true,
            IsCar = true,
            CarCastSmokeParticle = false,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsRidingBird = true,
            UserNameOffset = 18,
            AllowChangePunchType = true,
            IncludeAllActions = true
        },
        var = {
            ["target.angle"] = 0,
            ["turret.Rotation"] = 0
        },
        ps = {
            p_punch = {
                em = {
                    att = "contextRotation",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            n = "lifeTime",
                            v = 0.2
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -15, -8 },
                            max = { 15, 8 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            p_splash = {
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
                            v = "s_punch"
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
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Action.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -30
                        }
                    } }
            },
            RenderShoes = {
                acts = {
                    {
                        t = "SpriteRender",
                        name = "s_body",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 32, 14 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Action.None",
                        name = "s_head",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { -32, 14 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Action.Punch",
                        name = "s_headPunch",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { -32, 14 }
                    },
                    {
                        t = "Group",
                        onState = "Action.Punch",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "turret.Rotation",
                                rhs = "target.angle",
                                op = "Set"
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "Translate",
                                        v = { 13, 0.5, 0 }
                                    }, {
                                        t = "Rotate",
                                        v = "turret.Rotation",
                                        force = true
                                    }, {
                                        t = "Group",
                                        onState = "Facing.Right",
                                        acts = { {
                                                t = "SpriteRender",
                                                name = "s_trunk",
                                                align = "LEFT_CENTER"
                                            } }
                                    }, {
                                        t = "Group",
                                        onState = "Facing.Left",
                                        acts = { {
                                                t = "Rotate",
                                                v = { 0, 0, 0, 1 }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_trunk",
                                                align = "RIGHT_CENTER"
                                            } }
                                    } }
                            }, {
                                t = "SpriteRender",
                                name = "s_tusk",
                                alignL = "DOWN_RIGHT",
                                alignR = "DOWN_LEFT",
                                off = { -32, 14 }
                            } }
                    }
                }
            },
            OnPunchStart = {
                acts = { {
                        t = "Translate",
                        v = { 13, 0.5, 0 }
                    }, {
                        t = "Rotate",
                        v = "turret.Rotation",
                        force = true
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsSitting",
                                    v = true
                                } }
                        }
                    }, {
                        t = "Translate",
                        onState = "Facing.Right",
                        v = { 0, 3, 0 }
                    }, {
                        t = "Translate",
                        onState = "Facing.Left",
                        v = { 0, -1, 0 }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "p_punch"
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
                acts = {}
            },
            OnDestroyedTile = {
                acts = {}
            }
        }
    },
    ["wingsofahool.xml"] = {
        sp = {
            s_Pet = {
                s = "p_ahool.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_Wing = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PetIdle",
                sprite = "s_Pet",
                time = 300,
                loop = true,
                onState = "Action.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PetPunch",
                sprite = "s_Pet",
                time = 200,
                loop = true,
                onState = "Action.Punch",
                frames = { { 3, 0 }, { 4, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_WingFly",
                sprite = "s_Wing",
                time = 300,
                loop = true,
                onState = "VMotion.Up",
                frames = { { 13, 2 }, { 12, 3 }, { 13, 3 }, { 12, 3 }, { 13, 2 }, { 12, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_WingGlide",
                sprite = "s_Wing",
                time = 100,
                onState = "VMotion.Down",
                frames = { { 12, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_WingGround",
                sprite = "s_Wing",
                time = 100,
                onState = "VMotion.None",
                frames = { { 13, 2 } }
            } },
        sm = {
            {
                name = "VMotion",
                states = { "None", "Up", "Down" },
                tr = { {
                        from = "Up|Down",
                        to = "None",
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
                        from = "None|Down",
                        to = "Up",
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
                        from = "None|Up",
                        to = "Down",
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
                name = "Hide.Wings",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "HIDE_WINGS"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "HIDE_WINGS",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            },
            {
                name = "Show.Pet",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "SHOW_PET"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "SHOW_PET",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            }
        },
        opt = {
            IsNightVision = true,
            IgnorePunchTypeCheck = true,
            NeedRenderPet = true,
            PetOffsetDuplication = { 32, 0 }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Hide.Wings.False",
                        name = "s_Wing",
                        off = { -32, -18 },
                        flip = { 0, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Hide.Wings.False",
                        name = "s_Wing",
                        off = { 32, -18 },
                        flip = { 1, 0 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Show.Pet.True",
                        name = "s_Pet",
                        align = "DOWN_CENTER"
                    } }
            }
        }
    },
    ["wingsofgaia.xml"] = {
        sp = {
            s_wing = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 10
            },
            s_spark = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 1
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "wingEquip",
                sprite = "s_wing",
                time = 1200,
                loop = true,
                onState = "Action.Idle",
                frames = { { 0, 10 }, { 1, 10 }, { 2, 10 }, { 3, 10 }, { 4, 10 }, { 5, 10 }, { 6, 10 }, { 7, 10 }, { 8, 10 }, { 9, 10 }, { 10, 10 }, { 11, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "wingJump",
                sprite = "s_wing",
                time = 300,
                loop = false,
                onState = "Action.JumpStraight",
                frames = { { 15, 10 }, { 14, 10 }, { 12, 10 }, { 13, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "wingFall",
                sprite = "s_wing",
                time = 100,
                loop = false,
                onState = "Action.FallStraight",
                frames = { { 13, 10 }, { 12, 10 }, { 14, 10 }, { 15, 10 } }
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
                                    t = "IsAction",
                                    v = "JUMP"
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
            }, {
                name = "TrialAnim",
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
        ps = {
            ps_luteTrail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -25, -16 }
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
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = 6000,
                            hAmplitude = 8,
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
                            v = "s_spark"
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialRotationRate",
                            kf = { { 0, 15 }, { 1, 5 } }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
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
            ps_luteTrail2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 25, -16 }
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
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = -6000,
                            hAmplitude = 8,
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
                            v = "s_spark"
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialRotationRate",
                            kf = { { 0, 15 }, { 1, 5 } }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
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
            ps_luteTrailMove = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -25, -16 }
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
                            n = "emissionInterval",
                            v = 0.08
                        }, {
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = 6000,
                            hAmplitude = 8,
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
                            v = "s_spark"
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
            ps_luteTrail2Move = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 25, -16 }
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
                            n = "emissionInterval",
                            v = 0.08
                        }, {
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = -6000,
                            hAmplitude = 8,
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
                            v = "s_spark"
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
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "TrialAnim.Idle",
                        name = "ps_luteTrail"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "TrialAnim.Idle",
                        name = "ps_luteTrail2"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "TrialAnim.Move",
                        name = "ps_luteTrailMove"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "TrialAnim.Move",
                        name = "ps_luteTrail2Move"
                    } }
            },
            RenderFrontpack = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "ps_luteTrail"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_luteTrail2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_luteTrailMove"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_luteTrail2Move"
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_wing",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wing",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 0, -16 },
                        flip = { 1, 0 }
                    } }
            }
        }
    },
    ["wingsofinfinity.xml"] = {
        sp = {
            s_FeatheredWingTop = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
            },
            s_FeatheredWingTipTop = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 1
            },
            s_FeatheredWingBottom = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_FeatheredWingTipBottom = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 0
            },
            s_FeatheredTrail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 11
            },
            s_MechanicalWingTop = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 5
            },
            s_MechanicalWingTipTop = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 5
            },
            s_MechanicalWingBottom = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            },
            s_MechanicalWingTipBottom = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 4
            },
            s_MechanicalTrail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 11
            },
            s_MechanicalSpark = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 12
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingTop_Idle",
                sprite = "s_FeatheredWingTop",
                time = 400,
                loop = true,
                onState = "Movement.Idle",
                frames = { { 0, 1 }, { 2, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingTipTop_Idle",
                sprite = "s_FeatheredWingTipTop",
                time = 400,
                loop = true,
                onState = "Movement.Idle",
                frames = { { 1, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingBottom_Idle",
                sprite = "s_FeatheredWingBottom",
                time = 400,
                loop = true,
                onState = "Movement.Idle",
                frames = { { 0, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingTipBottom_Idle",
                sprite = "s_FeatheredWingTipBottom",
                time = 400,
                loop = true,
                onState = "Movement.Idle",
                frames = { { 1, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingTop_Jump",
                sprite = "s_FeatheredWingTop",
                time = 400,
                loop = false,
                onState = "Movement.Jump",
                frames = { { 0, 3 }, { 2, 3 }, { 4, 3 }, { 8, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingTipTop_Jump",
                sprite = "s_FeatheredWingTipTop",
                time = 400,
                loop = false,
                onState = "Movement.Jump",
                frames = { { 1, 3 }, { 3, 3 }, { 5, 3 }, { 9, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingBottom_Jump",
                sprite = "s_FeatheredWingBottom",
                time = 400,
                loop = false,
                onState = "Movement.Jump",
                frames = { { 0, 2 }, { 2, 2 }, { 4, 2 }, { 6, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingTipBottom_Jump",
                sprite = "s_FeatheredWingTipBottom",
                time = 400,
                loop = false,
                onState = "Movement.Jump",
                frames = { { 1, 2 }, { 3, 2 }, { 5, 2 }, { 7, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingTop_Fall",
                sprite = "s_FeatheredWingTop",
                time = 400,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 8, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingTipTop_Fall",
                sprite = "s_FeatheredWingTipTop",
                time = 400,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 9, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingBottom_Fall",
                sprite = "s_FeatheredWingBottom",
                time = 400,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 6, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_FeatheredWingTipBottom_Fall",
                sprite = "s_FeatheredWingTipBottom",
                time = 400,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 7, 2 } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_MechanicalWingTipTop_JumpFall",
                sprite = "s_MechanicalWingTipTop",
                time = 1000,
                loop = true,
                onState = "Movement.Jump|Movement.Fall",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_MechanicalWingTipBottom_JumpFall",
                sprite = "s_MechanicalWingTipBottom",
                time = 1000,
                loop = true,
                onState = "Movement.Jump|Movement.Fall",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_MechanicalSpark",
                sprite = "s_MechanicalSpark",
                frames = { { 21, 12 }, { 22, 12 }, { 23, 12 } }
            }
        },
        sm = { {
                name = "Movement",
                states = { "Idle", "Jump", "Fall" },
                tr = { {
                        from = "Fall",
                        to = "Idle",
                        cond = {
                            mode = "and",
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
            }, {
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
        var = {
            ItemUIDescription = "To set the colors for the styles you need to enter RGB(Red, Green, Blue) values. To separate the individual values, you need to use a comma.",
            Visible_TL = true,
            Trail_TL = true,
            Feathered_TL = true,
            Mechanical_TL = false,
            Visible_BL = true,
            Trail_BL = true,
            Feathered_BL = true,
            Mechanical_BL = false,
            Visible_TR = true,
            Trail_TR = true,
            Feathered_TR = true,
            Mechanical_TR = false,
            Visible_BR = true,
            Trail_BR = true,
            Feathered_BR = true,
            Mechanical_BR = false,
            Primary_TL = { 0, 120, 220 },
            Secondary_TL = { 255, 73, 255 },
            Primary_BL = { 0, 120, 220 },
            Secondary_BL = { 255, 73, 255 },
            Primary_TR = { 0, 120, 220 },
            Secondary_TR = { 255, 73, 255 },
            Primary_BR = { 0, 120, 220 },
            Secondary_BR = { 255, 73, 255 },
            wingTranslationLeft = { -32, -29, 0 },
            updatedWingTranslationLeft = { 0, 0, 0 },
            wingTranslationRight = { 32, -29, 0 },
            updatedWingTranslationRight = { 0, 0, 0 },
            facingVariable = { 1, 1, 1 }
        },
        ps = {
            ps_FeatheredTrail_TL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 5, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.13,
                            max = 0.3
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
                            v = "s_FeatheredTrail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -4 },
                            max = { 8, 4 }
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
                            min = 0.3,
                            max = 0.4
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
                            kf = { { 0, -30 }, { 0.2, -20, -30 }, { 0.4, 50, -30 }, { 0.6, -50, -30 }, { 0.8, 50, -30 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { "\"Primary_TL\"", "\"Secondary_TL\"" }
                        } }
                }
            },
            ps_FeatheredTrail_TR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 5, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.13,
                            max = 0.3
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
                            v = "s_FeatheredTrail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -4 },
                            max = { 8, 4 }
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
                            min = 0.3,
                            max = 0.4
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
                            kf = { { 0, -30 }, { 0.2, -20, -30 }, { 0.4, 50, -30 }, { 0.6, -50, -30 }, { 0.8, 50, -30 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { "\"Primary_TR\"", "\"Secondary_TR\"" }
                        } }
                }
            },
            ps_FeatheredTrail_BL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.18,
                            max = 0.35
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
                            v = "s_FeatheredTrail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -4 },
                            max = { 8, 4 }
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
                            min = 0.3,
                            max = 0.4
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
                            kf = { { 0, -30 }, { 0.2, -20, -30 }, { 0.4, 50, -30 }, { 0.6, -50, -30 }, { 0.8, 50, -30 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { "\"Primary_BL\"", "\"Secondary_BL\"" }
                        } }
                }
            },
            ps_FeatheredTrail_BR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.18,
                            max = 0.35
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
                            v = "s_FeatheredTrail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -4 },
                            max = { 8, 4 }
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
                            min = 0.3,
                            max = 0.4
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
                            kf = { { 0, -30 }, { 0.2, -20, -30 }, { 0.4, 50, -30 }, { 0.6, -50, -30 }, { 0.8, 50, -30 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { "\"Primary_BR\"", "\"Secondary_BR\"" }
                        } }
                }
            },
            ps_MechanicalTrail_TL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -22, -12 }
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
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            src = "Secondary_TL"
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MechanicalTrail"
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_MechanicalTrail_TR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 22, -12 }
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
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            src = "Secondary_TR"
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MechanicalTrail"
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_MechanicalTrail_BL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -6, 18 }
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
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            src = "Secondary_BL"
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MechanicalTrail"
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_MechanicalTrail_BR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 6, 18 }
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
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            src = "Secondary_BR"
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MechanicalTrail"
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_MechanicalSpark_TL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            src = "Primary_TL"
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MechanicalSpark"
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
            ps_MechanicalSpark_TR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            src = "Primary_TR"
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MechanicalSpark"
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
            ps_MechanicalSpark_BL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 18 }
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
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            src = "Primary_BL"
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MechanicalSpark"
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
            ps_MechanicalSpark_BR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 18 }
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
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            src = "Primary_BR"
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MechanicalSpark"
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
            }
        },
        rr = {
            RenderBackpack = {
                acts = {
                    {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "updatedWingTranslationLeft",
                        rhs = "wingTranslationLeft",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "updatedWingTranslationLeft.x",
                        rhs = "facingVariable.x",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "updatedWingTranslationRight",
                        rhs = "wingTranslationRight",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "updatedWingTranslationRight.x",
                        rhs = "facingVariable.x",
                        op = "Multiply"
                    },
                    {
                        t = "Group",
                        acts = {
                            {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "CompareCustomVariable",
                                            v = false,
                                            n = "Visible_BL"
                                        } }
                                }
                            },
                            {
                                t = "Translate",
                                v = "updatedWingTranslationLeft"
                            },
                            {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "CompareCustomVariable",
                                                    v = false,
                                                    n = "Feathered_BL"
                                                } }
                                        }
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
                                                onState = "Moving.Yes",
                                                name = "ps_FeatheredTrail_BL"
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Primary_BL"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_FeatheredWingBottom",
                                                flip = { 0, 0 }
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Secondary_BL"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_FeatheredWingTipBottom",
                                                flip = { 0, 0 }
                                            } }
                                    } }
                            },
                            {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "CompareCustomVariable",
                                                    v = false,
                                                    n = "Mechanical_BL"
                                                } }
                                        }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Primary_BL"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_MechanicalWingBottom",
                                                flip = { 0, 0 }
                                            } }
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
                                                onState = "Moving.Yes",
                                                name = "ps_MechanicalSpark_BL"
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Secondary_BL"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_MechanicalWingTipBottom",
                                                flip = { 0, 0 }
                                            } }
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
                                                onState = "Moving.Yes",
                                                name = "ps_MechanicalTrail_BL"
                                            } }
                                    } }
                            }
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
                                            t = "CompareCustomVariable",
                                            v = false,
                                            n = "Visible_BR"
                                        } }
                                }
                            },
                            {
                                t = "Translate",
                                v = "updatedWingTranslationRight"
                            },
                            {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "CompareCustomVariable",
                                                    v = false,
                                                    n = "Feathered_BR"
                                                } }
                                        }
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
                                                onState = "Moving.Yes",
                                                name = "ps_FeatheredTrail_BR"
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Primary_BR"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_FeatheredWingBottom",
                                                flip = { 1, 0 }
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Secondary_BR"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_FeatheredWingTipBottom",
                                                flip = { 1, 0 }
                                            } }
                                    } }
                            },
                            {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "CompareCustomVariable",
                                                    v = false,
                                                    n = "Mechanical_BR"
                                                } }
                                        }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Primary_BR"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_MechanicalWingBottom",
                                                flip = { 1, 0 }
                                            } }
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
                                                onState = "Moving.Yes",
                                                name = "ps_MechanicalSpark_BR"
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Secondary_BR"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_MechanicalWingTipBottom",
                                                flip = { 1, 0 }
                                            } }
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
                                                onState = "Moving.Yes",
                                                name = "ps_MechanicalTrail_BR"
                                            } }
                                    } }
                            }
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
                                            t = "CompareCustomVariable",
                                            v = false,
                                            n = "Visible_TL"
                                        } }
                                }
                            },
                            {
                                t = "Translate",
                                v = "updatedWingTranslationLeft"
                            },
                            {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "CompareCustomVariable",
                                                    v = false,
                                                    n = "Feathered_TL"
                                                } }
                                        }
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
                                                onState = "Moving.Yes",
                                                name = "ps_FeatheredTrail_TL"
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Primary_TL"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_FeatheredWingTop",
                                                flip = { 0, 0 }
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Secondary_TL"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_FeatheredWingTipTop",
                                                flip = { 0, 0 }
                                            } }
                                    } }
                            },
                            {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "CompareCustomVariable",
                                                    v = false,
                                                    n = "Mechanical_TL"
                                                } }
                                        }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Primary_TL"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_MechanicalWingTop",
                                                flip = { 0, 0 }
                                            } }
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
                                                onState = "Moving.Yes",
                                                name = "ps_MechanicalSpark_TL"
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Secondary_TL"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_MechanicalWingTipTop",
                                                flip = { 0, 0 }
                                            } }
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
                                                onState = "Moving.Yes",
                                                name = "ps_MechanicalTrail_TL"
                                            } }
                                    } }
                            }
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
                                            t = "CompareCustomVariable",
                                            v = false,
                                            n = "Visible_TR"
                                        } }
                                }
                            },
                            {
                                t = "Translate",
                                v = "updatedWingTranslationRight"
                            },
                            {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "CompareCustomVariable",
                                                    v = false,
                                                    n = "Feathered_TR"
                                                } }
                                        }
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
                                                onState = "Moving.Yes",
                                                name = "ps_FeatheredTrail_TR"
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Primary_TR"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_FeatheredWingTop",
                                                flip = { 1, 0 }
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Secondary_TR"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_FeatheredWingTipTop",
                                                flip = { 1, 0 }
                                            } }
                                    } }
                            },
                            {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "CompareCustomVariable",
                                                    v = false,
                                                    n = "Mechanical_TR"
                                                } }
                                        }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Primary_TR"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_MechanicalWingTop",
                                                flip = { 1, 0 }
                                            } }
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
                                                onState = "Moving.Yes",
                                                name = "ps_MechanicalSpark_TR"
                                            } }
                                    }, {
                                        t = "Group",
                                        acts = { {
                                                t = "ContextUpdate",
                                                type = "SetTint",
                                                sets = {
                                                    tint = "Secondary_TR"
                                                }
                                            }, {
                                                t = "SpriteRender",
                                                name = "s_MechanicalWingTipTop",
                                                flip = { 1, 0 }
                                            } }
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
                                                onState = "Moving.Yes",
                                                name = "ps_MechanicalTrail_TR"
                                            } }
                                    } }
                            }
                        }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "CompareCustomVariable",
                                            v = false,
                                            n = "Trail_TL"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_FeatheredTrail_TL"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_MechanicalTrail_TL"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_MechanicalSpark_TL"
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "CompareCustomVariable",
                                            v = false,
                                            n = "Trail_TR"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_FeatheredTrail_TR"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_MechanicalTrail_TR"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_MechanicalSpark_TR"
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "CompareCustomVariable",
                                            v = false,
                                            n = "Trail_BL"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_FeatheredTrail_BL"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_MechanicalTrail_BL"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_MechanicalSpark_BL"
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "CompareCustomVariable",
                                            v = false,
                                            n = "Trail_BR"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_FeatheredTrail_BR"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_MechanicalTrail_BR"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_MechanicalSpark_BR"
                            } }
                    }
                }
            }
        }
    },
    ["wingsofvirtue.xml"] = {
        sp = {
            s_wing = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 1
            },
            s_smoke = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_smoke",
                sprite = "s_smoke",
                time = 1400,
                loop = true,
                auto = true,
                frames = { { 10, 4 }, { 11, 4 }, { 12, 4 }, { 13, 4 }, { 14, 4 }, { 15, 4 }, { 10, 6 }, { 11, 6 }, { 12, 6 }, { 13, 6 }, { 14, 6 }, { 15, 6 }, { 10, 8 }, { 11, 8 } }
            } },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_smoke",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_smoke",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        flip = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wing",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wing",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 0, -16 },
                        flip = { 1, 0 }
                    } }
            }
        }
    },
    ["xenososnebulafinleash.xml"] = {
        sp = {
            s_Pet = {
                s = "p_nebulafin.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_Hand = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 9
            },
            s_sparkle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 22
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PetIdle",
                sprite = "s_Pet",
                time = 600,
                loop = true,
                onState = "Punch.No",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PetPunch",
                sprite = "s_Pet",
                time = 1000,
                loop = true,
                onState = "Punch.Yes",
                frames = { { 3, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_sparkle",
                sprite = "s_sparkle",
                time = 200,
                loop = true,
                auto = true,
                frames = { { 0, 22 }, { 1, 23 } }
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
            NeedRenderPet = true,
            IgnorePunchTypeCheck = true,
            PetOffsetDuplication = { -48, 0 }
        },
        ps = {
            ps_sparkle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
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
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_sparkle"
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
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.85
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Hand",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        rotPt = { 0, 1 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Pet",
                        align = "DOWN_CENTER"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_sparkle"
                    } }
            }
        }
    },
    ["yaemiko.xml"] = {
        sp = {
            yae_miko = {
                s = "yaemiko.png",
                w = 96,
                h = 96
            },
            p_effect = {
                s = "yaemiko.png",
                w = 96,
                h = 96,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "yae_miko_idle",
                sprite = "yae_miko",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "yae_miko_walk",
                sprite = "yae_miko",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "yae_miko_jump",
                sprite = "yae_miko",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "yae_miko_fall",
                sprite = "yae_miko",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 3, 2 }, { 4, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "yae_miko_punch",
                sprite = "yae_miko",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 } }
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
                            targetScale = { 1, 1 }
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
                        name = "yae_miko",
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
    ["yasuke.xml"] = {
        sp = {
            s_pendant = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 25
            },
            s_transform = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_flash = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 1
            },
            s_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 2
            },
            s_shard = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 2
            },
            s_hit = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 0
            },
            s_break = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 0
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
                frames = { { 15, 0 }, { 15, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_transform",
                time = 1100,
                loop = true,
                onState = "Main.PunchOnGround",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 }, { 8, 1 }, { 9, 1 }, { 10, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchFallJump",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Main.PunchInAir",
                frames = { { 12, 1 }, { 13, 1 }, { 14, 1 }, { 15, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shards",
                sprite = "s_shard",
                frames = { { 8, 2 }, { 9, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchParticles",
                sprite = "s_slash",
                frames = { { 6, 2 }, { 7, 2 } }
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
            ps_breakLogo = {
                updateStage = "OnDestroyedTile",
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
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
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
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            EndFrame = { 9, 3 }
        }
    },
    ["rimuru.xml"] = {
        sp = {
            rimuru_idle = {
                s = "rimuru_idle.png",
                w = 96,
                h = 96
            },
            rimuru = {
                s = "rimuru_body.png",
                w = 96,
                h = 96
            },
            p_effect = {
                s = "rimuru_body.png",
                w = 96,
                h = 96,
                fx = 0,
                fy = 3
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "rimuru_idle",
                sprite = "rimuru_idle",
                time = 7500,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 8, 0 }, { 9, 0 }, { 0, 1 }, { 1, 1 }, { 1, 1 }, { 1, 1 }, { 2, 1 }, { 2, 1 }, { 2, 1 }, { 2, 1 }, { 2, 1 }, { 2, 1 }, { 2, 1 }, { 2, 1 }, { 3, 1 }, { 3, 1 }, { 3, 1 }, { 3, 1 }, { 3, 1 }, { 3, 1 }, { 3, 1 }, { 3, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 }, { 8, 1 }, { 9, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "rimuru_walk",
                sprite = "rimuru",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "rimuru_jump",
                sprite = "rimuru",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "rimuru_fall",
                sprite = "rimuru",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 4, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "rimuru_punch",
                sprite = "rimuru",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "rimuru_slash_frames",
                sprite = "p_effect",
                time = 250,
                loop = true,
                auto = true,
                frames = { { 0, 3 }, { 1, 3 } }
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
            UserNameOffset = 47,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true,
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
                        onState = "Motion.Idle",
                        name = "rimuru_idle",
                        align = "DOWN_CENTER",
                        off = { 0, 0 },
                        scale = { 0.67, 0.67 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "rimuru",
                        align = "DOWN_CENTER",
                        off = { 0, 0 },
                        scale = { 0.67, 0.67 }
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
    ["caine.xml"] = {
        sp = {
            Caine = {
                s = "caine.png",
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
                time = 3000,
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
            ShouldHover = true,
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
                        off = { 0, 0 },
                        scale = { 0.53, 0.53 }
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
    ["ultimate_lord.xml"] = {
        sp = {
            ultimate_lord = {
                s = "ultimate_lord.png",
                w = 256,
                h = 128
            },
            p_effect = {
                s = "ultimate_lord.png",
                w = 256,
                h = 128,
                fx = 1,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "ultimate_lord_idle",
                sprite = "ultimate_lord",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "ultimate_lord_walk",
                sprite = "ultimate_lord",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "ultimate_lord_jump",
                sprite = "ultimate_lord",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "ultimate_lord_fall",
                sprite = "ultimate_lord",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 3, 2 }, { 0, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "ultimate_lord_punch",
                sprite = "ultimate_lord",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "ultimate_lord_slash_frames",
                sprite = "p_effect",
                time = 250,
                loop = true,
                auto = true,
                frames = { { 1, 0 }, { 2, 0 } }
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
            UserNameOffset = 40,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true,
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.5, 0.5 } }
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
                        off = { 0, 0 },
                        scale = { 0.5, 0.5 }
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
    ["heartbow_basic.xml"] = {
        sp = {},
        rr = {
            RenderHandItem = {
                val = "1.23,7.3",
                acts = {}
            }
        }
    },
    ["maestrohat_basic.xml"] = {
        sp = {},
        an = {},
        opt = {
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = false,
            IgnoreDefaultDestroyedTileEffect = false,
            PlayDefaultPunchAudio = true
        },
        ps = {},
        rr = {
            RenderHat = {
                acts = {}
            }
        }
    },
    ["maestrohat.xml"] = {
        crack = {
            s = "maestro_crack.png",
            w = 48,
            h = 48,
            stages = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
        },
        sp = {},
        an = {},
        opt = {
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PlayDefaultPunchAudio = true
        },
        ps = {},
        rr = {
            RenderHat = {
                acts = {}
            }
        }
    },
    ["heartbow.xml"] = {
        crack = {
            s = "heartbow_fx.png",
            w = 32,
            h = 32,
            stages = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
        },
        sp = {
            s_bow = {
                s = "heartbow.png",
                w = 72,
                h = 172,
                fx = 0,
                fy = 0
            },
            s_break = {
                s = "heartbow_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "bow_aurora",
                sprite = "s_bow",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "break_frames",
                sprite = "s_break",
                auto = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            } },
        opt = {
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            break_particle = {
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
                            v = "s_break"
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
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                val = "1.23,7.3",
                acts = {}
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "break_particle"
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
                        name = "break_particle"
                    } }
            }
        }
    },
    ["eclipse_scythe.xml"] = {
        crack = {
            s = "eclipse_scythe_fx.png",
            w = 64,
            h = 64,
            stages = { { 2, 2 }, { 2, 3 }, { 3, 3 }, { 3, 4 } }
        },
        sp = {
            s_scythe = {
                s = "eclipse_scythe.png",
                w = 128,
                h = 128
            },
            s_slash = {
                s = "eclipse_scythe_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_trail = {
                s = "eclipse_scythe_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
            },
            s_hit = {
                s = "eclipse_scythe_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            },
            s_break = {
                s = "eclipse_scythe_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 5
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "slash_frames",
                sprite = "s_slash",
                auto = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "trail_frames",
                sprite = "s_trail",
                auto = false,
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "hit_frames",
                sprite = "s_hit",
                auto = false,
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 }, { 7, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "break_frames",
                sprite = "s_break",
                auto = false,
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 } }
            } },
        opt = {
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND",
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            slash_particle = {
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
                            n = "inSpecificOrder",
                            v = true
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
                            v = { 1.1, 1.1 }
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
            trail_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -6, -18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.12,
                            max = 0.18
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
                            v = "s_trail"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.9 }, { 0.7, 0.7 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.6,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -12 },
                            max = { 0, -4 }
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
                            v = "s_hit"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.9, 0.9 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            break_particle = {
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
                            v = "s_break"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.55
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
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
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -150
                        }
                    } }
            },
            RenderHandItem = {
                val = "1.23,7.3",
                acts = { {
                        t = "SpriteRender",
                        onAction = "PUNCH",
                        name = "s_scythe"
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "Rotate",
                        v = -25
                    }, {
                        t = "SpriteRender",
                        name = "s_scythe",
                        off = { 8, 2 },
                        scale = { 0.8, 0.8 },
                        flip = { 1, 0 }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "break_particle"
                    }, {
                        t = "ParticleSystemRender",
                        name = "hit_particle"
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "slash_particle"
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
                            isAdditive = true,
                            armAngle = 1200,
                            pointTowardsPunchTarget = false
                        }
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "break_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP|WALK|FALL|JUMPDOUBLE",
                        name = "trail_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "trail_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "break_particle"
                    } }
            }
        }
    },
    ["singularityaura.xml"] = {
        sp = {
            s_back = {
                s = "singularity_aura_back.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_front = {
                s = "singularity_aura_front.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_back",
                sprite = "s_back",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front",
                sprite = "s_front",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_float_back",
                sprite = "s_back",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 2600,
                        scale = 3
                    }, {
                        name = "pos.x",
                        period = 5200,
                        scale = 1.5
                    }, {
                        name = "rotation",
                        period = 5200,
                        scale = 2
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_float_front",
                sprite = "s_front",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 2600,
                        scale = 3
                    }, {
                        name = "pos.x",
                        period = 5200,
                        scale = 1.5
                    }, {
                        name = "rotation",
                        period = 5200,
                        scale = 2
                    } }
            }
        },
        rr = {
            RenderChestItem = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_back",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -31 },
                        scale = { 0.73, 0.73 }
                    } }
            },
            RenderInFront = {
                val = "playerCenter",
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
                        t = "SpriteRender",
                        name = "s_front",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -31 },
                        scale = { 0.73, 0.73 }
                    } }
            }
        }
    },
    ["samwings.xml"] = {
        sp = {
            s_idle = {
                s = "sam_wings_idle_8f.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_glide = {
                s = "sam_wings_flap_8f.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_burst = {
                s = "sam_wings_flap_8f.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_triple = {
                s = "sam_wings_triple_flap_8f.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_fly = {
                s = "sam_wings_triple_flap_8f.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_flyfx = {
                s = "sam_wings_fly_fx_8f.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_jfx1 = {
                s = "sam_wings_jump_fx_8f.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_jfx2 = {
                s = "sam_wings_jump_fx_8f.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_tfx = {
                s = "sam_wings_triple_fx_8f.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_feather = {
                s = "sam_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_gold = {
                s = "sam_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 3,
                fy = 0
            },
            s_star = {
                s = "sam_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 5,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_idle",
                time = 730,
                loop = true,
                onState = "Wing.Ground",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_glide",
                sprite = "s_glide",
                time = 360,
                loop = true,
                onState = "Wing.Glide",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_burst",
                sprite = "s_burst",
                time = 240,
                loop = false,
                onState = "Wing.Burst",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_triple",
                sprite = "s_triple",
                time = 240,
                loop = false,
                onState = "Wing.Super",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fly",
                sprite = "s_fly",
                time = 300,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flyfx",
                sprite = "s_flyfx",
                time = 530,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx1",
                sprite = "s_jfx1",
                time = 400,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx2",
                sprite = "s_jfx2",
                time = 450,
                loop = false,
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_tfx",
                sprite = "s_tfx",
                time = 470,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_feather",
                sprite = "s_feather",
                time = 300,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_gold",
                sprite = "s_gold",
                time = 200,
                loop = false,
                frames = { { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_star",
                sprite = "s_star",
                time = 300,
                loop = false,
                frames = { { 5, 0 }, { 6, 0 }, { 7, 0 } }
            }
        },
        sm = {
            {
                name = "Wing",
                states = { "Ground", "Glide", "Burst", "Super", "Fly" },
                tr = {
                    {
                        from = "Glide|Burst|Super|Fly",
                        to = "Ground",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Burst|Fly",
                        to = "Super",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPTRIPLE"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Fly|Super",
                        to = "Burst",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_triple"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_triple"
                                } }
                        }
                    },
                    {
                        from = "Burst",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_burst"
                                } }
                        }
                    },
                    {
                        from = "Glide",
                        to = "Fly",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Fly",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Ground",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }
                }
            }
        },
        ps = {
            ps_jump1 = {
                em = {
                    p = { {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jfx1"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_jump2 = {
                em = {
                    p = { {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jfx2"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_triple = {
                em = {
                    p = { {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tfx"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.47
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_feathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 6
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.7,
                            max = 1.1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -50 },
                            max = { 70, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -200,
                            max = 200
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_goldFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 7
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_gold"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.2
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -95, -70 },
                            max = { 95, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -240,
                            max = 240
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_stars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -20 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.9
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -80, -80 },
                            max = { 80, 20 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_flySparks = {
                em = {
                    p = { {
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
                            v = 0.14
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 8 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -25, 30 },
                            max = { 25, 70 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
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
            }
        },
        rr = {
            RenderBackpack = {
                acts = {}
            },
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
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Fly",
                        name = "s_flyfx",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Ground",
                        name = "s_idle",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Glide",
                        name = "s_glide",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Burst",
                        name = "s_burst",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Super",
                        name = "s_triple",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Fly",
                        name = "s_fly",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    }
                }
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
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART",
                        name = "ps_jump1"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_jump2"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_feathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_triple"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_goldFeathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_stars"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Wing.Fly",
                        name = "ps_flySparks"
                    } }
            }
        }
    },
    ["samwingshd.xml"] = {
        sp = {
            s_idle = {
                s = "sam_hd_wings_idle_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0,
                smooth = true
            },
            s_glide = {
                s = "sam_hd_wings_flap_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 1,
                smooth = true
            },
            s_burst = {
                s = "sam_hd_wings_flap_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0,
                smooth = true
            },
            s_triple = {
                s = "sam_hd_wings_triple_flap_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0,
                smooth = true
            },
            s_fly = {
                s = "sam_hd_wings_triple_flap_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 1,
                smooth = true
            },
            s_flyfx = {
                s = "sam_hd_wings_fly_fx_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0,
                smooth = true
            },
            s_jfx1 = {
                s = "sam_hd_wings_jump_fx_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0,
                smooth = true
            },
            s_jfx2 = {
                s = "sam_hd_wings_jump_fx_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 1,
                smooth = true
            },
            s_tfx = {
                s = "sam_hd_wings_triple_fx_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0,
                smooth = true
            },
            s_feather = {
                s = "sam_hd_wings_particles.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0,
                smooth = true
            },
            s_gold = {
                s = "sam_hd_wings_particles.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 0,
                smooth = true
            },
            s_star = {
                s = "sam_hd_wings_particles.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 0,
                smooth = true
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_idle",
                time = 730,
                loop = true,
                onState = "Wing.Ground",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_glide",
                sprite = "s_glide",
                time = 360,
                loop = true,
                onState = "Wing.Glide",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_burst",
                sprite = "s_burst",
                time = 240,
                loop = false,
                onState = "Wing.Burst",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_triple",
                sprite = "s_triple",
                time = 240,
                loop = false,
                onState = "Wing.Super",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fly",
                sprite = "s_fly",
                time = 300,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flyfx",
                sprite = "s_flyfx",
                time = 530,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx1",
                sprite = "s_jfx1",
                time = 400,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx2",
                sprite = "s_jfx2",
                time = 450,
                loop = false,
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_tfx",
                sprite = "s_tfx",
                time = 470,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_feather",
                sprite = "s_feather",
                time = 300,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_gold",
                sprite = "s_gold",
                time = 200,
                loop = false,
                frames = { { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_star",
                sprite = "s_star",
                time = 300,
                loop = false,
                frames = { { 5, 0 }, { 6, 0 }, { 7, 0 } }
            }
        },
        sm = {
            {
                name = "Wing",
                states = { "Ground", "Glide", "Burst", "Super", "Fly" },
                tr = {
                    {
                        from = "Glide|Burst|Super|Fly",
                        to = "Ground",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Burst|Fly",
                        to = "Super",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPTRIPLE"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Fly|Super",
                        to = "Burst",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_triple"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_triple"
                                } }
                        }
                    },
                    {
                        from = "Burst",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_burst"
                                } }
                        }
                    },
                    {
                        from = "Glide",
                        to = "Fly",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Fly",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Ground",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }
                }
            }
        },
        ps = {
            ps_jump1 = {
                em = {
                    p = { {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jfx1"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -22 }
                        } }
                }
            },
            ps_jump2 = {
                em = {
                    p = { {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jfx2"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -22 }
                        } }
                }
            },
            ps_triple = {
                em = {
                    p = { {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tfx"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.47
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -22 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_feathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 6
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.7,
                            max = 1.1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -50 },
                            max = { 70, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -200,
                            max = 200
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_goldFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 7
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_gold"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.2
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -95, -70 },
                            max = { 95, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -240,
                            max = 240
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_stars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -20 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.9
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -80, -80 },
                            max = { 80, 20 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_flySparks = {
                em = {
                    p = { {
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
                            v = 0.14
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 8 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -25, 30 },
                            max = { 25, 70 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.6, 0.6 }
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
            }
        },
        rr = {
            RenderBackpack = {
                acts = {}
            },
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
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Fly",
                        name = "s_flyfx",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -22 },
                        scale = { 0.73, 0.73 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Ground",
                        name = "s_idle",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -22 },
                        scale = { 0.73, 0.73 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Glide",
                        name = "s_glide",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -22 },
                        scale = { 0.73, 0.73 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Burst",
                        name = "s_burst",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -22 },
                        scale = { 0.73, 0.73 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Super",
                        name = "s_triple",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -22 },
                        scale = { 0.73, 0.73 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Fly",
                        name = "s_fly",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -22 },
                        scale = { 0.73, 0.73 }
                    }
                }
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
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART",
                        name = "ps_jump1"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_jump2"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_feathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_triple"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_goldFeathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_stars"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Wing.Fly",
                        name = "ps_flySparks"
                    } }
            }
        }
    },
    ["voidriftwings.xml"] = {
        sp = {
            s_back = {
                s = "void_rift_wings_back.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_front = {
                s = "void_rift_wings_front.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_flap = {
                s = "void_rift_wings_flap_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_jfx_start = {
                s = "void_rift_wings_jump_fx_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_jfx_double = {
                s = "void_rift_wings_jump_fx_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_shard = {
                s = "void_rift_wings_shards.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_back",
                sprite = "s_back",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front",
                sprite = "s_front",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flap_glide",
                sprite = "s_flap",
                time = 400,
                loop = true,
                onState = "Motion.Jump|Motion.Fall",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flap_burst",
                sprite = "s_flap",
                time = 240,
                loop = false,
                onState = "Flap.Burst",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx_start",
                sprite = "s_jfx_start",
                time = 400,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx_double",
                sprite = "s_jfx_double",
                time = 450,
                loop = false,
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shard",
                sprite = "s_shard",
                time = 400,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            }
        },
        sm = {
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
            },
            {
                name = "Flap",
                states = { "None", "Burst" },
                tr = { {
                        from = "None",
                        to = "Burst",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    }, {
                        from = "Burst",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_flap_burst"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    } }
            }
        },
        ps = {
            ps_jumpStart = {
                em = {
                    p = { {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jfx_start"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -38 }
                        } }
                }
            },
            ps_jumpDouble = {
                em = {
                    p = { {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jfx_double"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -38 }
                        } }
                }
            },
            ps_shards = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 7
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -22 }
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
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -60 },
                            max = { 70, 0 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 160 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -240,
                            max = 240
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move",
                        name = "s_back",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -23 },
                        scale = { 0.73, 0.73 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Jump|Motion.Fall",
                        name = "s_flap",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -23 },
                        scale = { 0.73, 0.73 }
                    } }
            },
            RenderInFront = {
                val = "playerCenter",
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
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move",
                        name = "s_front",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -23 },
                        scale = { 0.73, 0.73 }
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
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART",
                        name = "ps_jumpStart"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_jumpDouble"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_shards"
                    } }
            }
        }
    },
    ["shadowmantle.xml"] = {
        sp = {
            s_back = {
                s = "shadow_mantle_back.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_front = {
                s = "shadow_mantle_front.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_walk = {
                s = "shadow_mantle_walk_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_trail = {
                s = "shadow_mantle_walk_fx_8f.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_back",
                sprite = "s_back",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "a_front",
                sprite = "s_front",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "a_walk",
                sprite = "s_walk",
                time = 660,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                time = 600,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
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
        ps = {
            ps_trail = {
                em = {
                    p = { {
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
                            v = 0.12
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -10, 6 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Jump|Motion.Fall",
                        name = "s_back",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -23 },
                        scale = { 0.73, 0.73 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Move",
                        name = "s_walk",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -23 },
                        scale = { 0.73, 0.73 }
                    } }
            },
            RenderInFront = {
                val = "playerCenter",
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
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Jump|Motion.Fall",
                        name = "s_front",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -23 },
                        scale = { 0.73, 0.73 }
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
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Move",
                        name = "ps_trail"
                    } }
            }
        }
    },
    ["collapsingcrown.xml"] = {
        sp = {
            s_back = {
                s = "collapsing_crown_back.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_front = {
                s = "collapsing_crown_front.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_walk = {
                s = "collapsing_crown_walk_8f.png",
                w = 192,
                h = 192,
                fx = 0,
                fy = 0
            },
            s_trail = {
                s = "collapsing_crown_walk_fx_8f.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_back",
                sprite = "s_back",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "a_front",
                sprite = "s_front",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "a_walk",
                sprite = "s_walk",
                time = 660,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                time = 600,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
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
        ps = {
            ps_trail = {
                em = {
                    p = { {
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
                            v = 0.12
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.73, 0.73 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -14, -46 }
                        } }
                }
            }
        },
        rr = {
            RenderHat = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Jump|Motion.Fall",
                        name = "s_back",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -23 },
                        scale = { 0.73, 0.73 }
                    } }
            },
            RenderInFront = {
                val = "playerCenter",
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
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Jump|Motion.Fall",
                        name = "s_front",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -23 },
                        scale = { 0.73, 0.73 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Move",
                        name = "s_walk",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -23 },
                        scale = { 0.73, 0.73 }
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
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Move",
                        name = "ps_trail"
                    } }
            }
        }
    },
    ["astralwhale.xml"] = {
        crack = {
            s = "astral_whale_attack_fx.png",
            w = 64,
            h = 64,
            stages = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 } }
        },
        opt = {
            HideAvatarOnState = "Whale.BreachReveal|Whale.Transformed|Whale.DiveOut",
            UserNameOffset = 14,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PlayDefaultPunchAudio = true
        },
        sp = {
            s_pet_back = {
                s = "astral_whale_pet_back_16f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_pet_front = {
                s = "astral_whale_pet_front_16f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_breach_in = {
                s = "astral_whale_breach_in_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_breach_rev = {
                s = "astral_whale_breach_in_12f.png",
                w = 256,
                h = 256,
                fx = 2,
                fy = 1
            },
            s_whale_idle = {
                s = "astral_whale_idle_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_hover = {
                s = "astral_whale_hover_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_walk = {
                s = "astral_whale_walk_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_swim = {
                s = "astral_whale_swim_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_jump = {
                s = "astral_whale_jump_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_fall = {
                s = "astral_whale_fall_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_punch = {
                s = "astral_whale_punch_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_dive_out = {
                s = "astral_whale_dive_out_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_dive_rev = {
                s = "astral_whale_dive_out_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 1
            },
            s_walk_fx = {
                s = "astral_whale_walk_fx_8f.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_whale_wake = {
                s = "astral_whale_wake_8f.png",
                w = 96,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_fish = {
                s = "astral_whale_particles.png",
                w = 48,
                h = 48,
                fx = 0,
                fy = 0
            },
            s_drop = {
                s = "astral_whale_particles.png",
                w = 48,
                h = 48,
                fx = 3,
                fy = 0
            },
            s_bubble = {
                s = "astral_whale_particles.png",
                w = 48,
                h = 48,
                fx = 5,
                fy = 0
            },
            s_star = {
                s = "astral_whale_particles.png",
                w = 48,
                h = 48,
                fx = 7,
                fy = 0
            },
            s_baby_shot = {
                s = "astral_whale_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_baby_hit = {
                s = "astral_whale_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
            },
            s_whale_jet = {
                s = "astral_whale_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            },
            s_whale_hit = {
                s = "astral_whale_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 3
            },
            s_block_break = {
                s = "astral_whale_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_pet_back",
                sprite = "s_pet_back",
                time = 1920,
                loop = true,
                onState = "Whale.Normal",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet_front",
                sprite = "s_pet_front",
                time = 1920,
                loop = true,
                onState = "Whale.Normal",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_breach_in",
                sprite = "s_breach_in",
                time = 270,
                loop = false,
                onState = "Whale.BreachEngulf",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_breach_rev",
                sprite = "s_breach_rev",
                time = 330,
                loop = false,
                onState = "Whale.BreachReveal",
                frames = { { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_idle",
                sprite = "s_whale_idle",
                time = 1120,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_hover",
                sprite = "s_whale_hover",
                time = 1120,
                loop = true,
                onState = "Motion.Hover",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_walk",
                sprite = "s_whale_walk",
                time = 680,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_swim",
                sprite = "s_whale_swim",
                time = 720,
                loop = true,
                onState = "Motion.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_jump",
                sprite = "s_whale_jump",
                time = 480,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_fall",
                sprite = "s_whale_fall",
                time = 560,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_punch",
                sprite = "s_whale_punch",
                time = 380,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dive_out",
                sprite = "s_dive_out",
                time = 180,
                loop = false,
                onState = "Whale.DiveOut",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dive_rev",
                sprite = "s_dive_rev",
                time = 220,
                loop = false,
                onState = "Whale.DiveReveal",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_walk_fx",
                sprite = "s_walk_fx",
                time = 520,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_wake",
                sprite = "s_whale_wake",
                time = 560,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fish",
                sprite = "s_fish",
                time = 300,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_drop",
                sprite = "s_drop",
                time = 250,
                loop = false,
                frames = { { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bubble",
                sprite = "s_bubble",
                time = 250,
                loop = false,
                frames = { { 5, 0 }, { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_star",
                sprite = "s_star",
                time = 250,
                loop = false,
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_baby_shot",
                sprite = "s_baby_shot",
                auto = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_baby_hit",
                sprite = "s_baby_hit",
                auto = false,
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_jet",
                sprite = "s_whale_jet",
                auto = false,
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 }, { 7, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_hit",
                sprite = "s_whale_hit",
                auto = false,
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_block_break",
                sprite = "s_block_break",
                auto = false,
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 }, { 7, 4 } }
            }
        },
        sm = {
            {
                name = "Whale",
                states = { "Normal", "BreachEngulf", "BreachReveal", "Transformed", "DiveOut", "DiveReveal" },
                tr = { {
                        from = "Normal|DiveReveal",
                        to = "BreachEngulf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachEngulf",
                        to = "DiveReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachEngulf",
                        to = "BreachReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_breach_in"
                                } }
                        }
                    }, {
                        from = "BreachReveal|Transformed",
                        to = "DiveOut",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachReveal",
                        to = "Transformed",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_breach_rev"
                                } }
                        }
                    }, {
                        from = "DiveOut",
                        to = "DiveReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_dive_out"
                                } }
                        }
                    }, {
                        from = "DiveReveal",
                        to = "Normal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_dive_rev"
                                } }
                        }
                    } }
            },
            {
                name = "Motion",
                states = { "Idle", "Move", "Hover", "Fly", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Idle|Move|Hover|Fly|Jump|Fall",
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
                        from = "Punch|Move|Hover|Fly|Jump|Fall",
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
                        from = "Punch|Idle|Hover|Fly|Jump|Fall",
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
                        from = "Punch|Idle|Move|Hover|Fly|Fall",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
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
                        from = "Punch|Idle|Move|Fly|Jump|Fall",
                        to = "Hover",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 12,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Jump|Fall",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 12,
                                    n = "speed.x",
                                    op = "GreaterOrEqual",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Fly|Jump",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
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
                        from = "Punch|Idle|Move|Hover|Fly|Jump",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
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
        ps = {
            ps_walkRipple = {
                em = {
                    p = { {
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
                            v = 0.16
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_walk_fx"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.52
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.65, 0.65 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -6, 6 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_walkFish = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.55,
                            max = 1.15
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -4 }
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
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.65,
                            max = 0.92
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -48, -96 },
                            max = { 48, -66 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 220 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.52, 0.52 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_walkDrops = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.14,
                            max = 0.24
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -2 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drop"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.35,
                            max = 0.55
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -34, -48 },
                            max = { 34, -16 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 150 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_walkBubbles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.28,
                            max = 0.52
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.7,
                            max = 1.1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -16, -34 },
                            max = { 16, -16 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.42, 0.42 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.9 }, { 0.7, 0.9 }, { 1, 0 } }
                        } }
                }
            },
            ps_whaleWake = {
                em = {
                    p = { {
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
                            v = 0.14
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_whale_wake"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.56
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.85, 0.85 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -24, 6 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_whaleSurfDrops = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.1,
                            max = 0.18
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -6 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drop"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.65
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -56, -68 },
                            max = { 56, -22 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 175 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_breachSplash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drop"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.55,
                            max = 0.9
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -80, -75 },
                            max = { 80, 5 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 165 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_swimBubbles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.18,
                            max = 0.34
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -28, -22 },
                            max = { 28, 12 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.46, 0.46 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.95 }, { 0.7, 0.85 }, { 1, 0 } }
                        } }
                }
            },
            ps_swimStars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.26,
                            max = 0.46
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.85
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -32, -20 },
                            max = { 32, 20 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.42, 0.42 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_babyShot = {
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
                            n = "lifeTime",
                            v = 0.2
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
                            v = "s_baby_shot"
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
                            v = 0.28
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
                            v = { 0.75, 0.75 }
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
            ps_babyHit = {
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
                            v = "s_baby_hit"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.34
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.85, 0.85 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_whaleJet = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, -18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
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
                            v = "s_whale_jet"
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
                            v = 0.3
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
                            v = { 0.95, 0.95 }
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
            ps_whaleHit = {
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
                            v = "s_whale_hit"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.38
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_hitDrops = {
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
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 4
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drop"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.32,
                            max = 0.52
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -55, -60 },
                            max = { 55, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 175 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.42, 0.42 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_blockBreak = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_block_break"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.46
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.05, 1.05 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_breakBubbles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 5
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.45,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -65, -65 },
                            max = { 65, 15 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.48, 0.48 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_breakStars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.7
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -70 },
                            max = { 70, 25 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.48, 0.48 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.55, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Whale.Normal",
                        name = "s_pet_back",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    } }
            },
            RenderInFront = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.Normal",
                        name = "s_pet_front",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.BreachEngulf",
                        name = "s_breach_in",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.BreachReveal",
                        name = "s_breach_rev",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "Group",
                        onState = "Whale.Transformed",
                        acts = {
                            {
                                t = "SpriteRender",
                                onState = "Motion.Idle",
                                name = "s_whale_idle",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Hover",
                                name = "s_whale_hover",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Move",
                                name = "s_whale_walk",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Fly",
                                name = "s_whale_swim",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Jump",
                                name = "s_whale_jump",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Fall",
                                name = "s_whale_fall",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Punch",
                                name = "s_whale_punch",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.DiveOut",
                        name = "s_dive_out",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.DiveReveal",
                        name = "s_dive_rev",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_babyShot"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_babyHit"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_whaleJet"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_whaleHit"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_hitDrops"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_blockBreak"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_breakBubbles"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_breakStars"
                    }
                }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Normal",
                        name = "ps_babyShot"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Transformed",
                        name = "ps_whaleJet"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Normal",
                        name = "ps_babyHit"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Transformed",
                        name = "ps_whaleHit"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Transformed",
                        name = "ps_hitDrops"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_blockBreak"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_breakBubbles"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Transformed",
                        name = "ps_breakStars"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_babyShot"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_babyHit"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_whaleJet"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_whaleHit"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_hitDrops"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_blockBreak"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_breakBubbles"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_breakStars"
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
                                } }
                        }
                    }, {
                        t = "Group",
                        onState = "Whale.Normal",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_walkRipple"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_walkFish"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_walkDrops"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_walkBubbles"
                            } }
                    }, {
                        t = "Group",
                        onState = "Whale.Transformed",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_whaleWake"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_whaleSurfDrops"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_swimBubbles"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_swimStars"
                            } }
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE|JUMPTRIPLE",
                        name = "ps_breachSplash"
                    } }
            }
        }
    }
};