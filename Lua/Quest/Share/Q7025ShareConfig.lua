main_id = 7025
local tbl = {}
local n = 702506
local v = 702501
local n2 = 702502
local n3 = 702503
local n4 = 702504
local n5 = 702505
local n6 = 702507
local n7 = 702508
local n8 = 702509
local n9 = 702512
local n10 = 702518
local n11 = 702520
local n12 = 702513
local n13 = 702510
local n14 = 702511
local n15 = 702514
local n16 = 702515
local n17 = 702517
local n18 = 702519
tbl[1] = 702516
tbl[2] = n
tbl[3] = v
tbl[4] = n2
tbl[5] = n3
tbl[6] = n4
tbl[7] = n5
tbl[8] = n6
tbl[9] = n7
tbl[10] = n8
tbl[11] = n9
tbl[12] = n10
tbl[13] = n11
tbl[14] = n12
tbl[15] = n13
tbl[16] = n14
tbl[17] = n15
tbl[18] = n16
tbl[19] = n17
tbl[20] = n18
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}

rewind_data = {
    ["702501"] = {},
    ["702502"] = {},
    ["702503"] = {},
    ["702504"] = {},
    ["702505"] = {},
    ["702506"] = {},
    ["702507"] = {},
    ["702509"] = {},
    ["702511"] = {},
    ["702512"] = {},
    ["702513"] = {},
    ["702514"] = {},
    ["702515"] = {},
    ["702516"] = {},
    ["702517"] = {},
    ["702518"] = {},
    ["702520"] = {}
}

quest_data = {
    ["702501"] = {
        npcs = {
            {
                id = 17826,
                alias = "Npc17826",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_43:-3339.749,296.634,-4550.642,0.000,48.960,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["702502"] = {
        npcs = {
            {
                id = 12076,
                alias = "Npc12076",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_11:-3434.110,323.527,-4620.531,0.000,278.901,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1047,
                alias = "Npc1047",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_449:-3363.537,321.205,-4567.577,0.000,114.462,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 2,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1170}
                }
            },
            {
                id = 1034,
                alias = "Npc1034",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_448:-3357.775,321.205,-4572.003,0.000,49.326,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 3,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1190}
                }
            },
            {
                id = 17824,
                alias = "Npc17824",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_451:-3361.937,321.205,-4567.591,0.000,272.564,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 4,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 17825,
                alias = "Npc17825",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_450:-3362.586,321.205,-4568.666,0.000,322.502,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 5,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1190}
                }
            }
        },
        transmit_points = {
            {
                point_id = 1,
                scene_id = 20374,
                pos = "[20374_89:-3365.064,321.205,-4570.410,0.000,230.205,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702503"] = {
        npcs = {
            {
                id = 1047,
                alias = "Npc1047",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_201:-3373.835,321.171,-4579.753,0.000,286.914,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1170}
                }
            },
            {
                id = 17824,
                alias = "Npc17824",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_446:-3374.765,321.171,-4580.683,0.000,355.301,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 2,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 17825,
                alias = "Npc17825",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_447:-3376.992,321.171,-4577.548,0.000,192.137,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 3,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1076,
                alias = "Npc1076",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_93:-3374.689,321.171,-4579.078,0.000,130.186,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 4,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1190}
                }
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_94:-3377.370,321.171,-4579.199,0.000,17.471,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 5,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1220}
                }
            }
        }
    },
    ["702504"] = {
        npcs = {
            {
                id = 12076,
                alias = "Npc12076",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_98:-3374.520,321.171,-4587.965,0.000,325.366,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1170},
                    emotionParam = {autoBlink = true}
                }
            },
            {
                id = 1076,
                alias = "Npc1076",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_100:-3374.379,321.171,-4586.522,0.000,187.763,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 2,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_99:-3375.375,321.171,-4586.983,0.000,140.626,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 3,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1190}
                }
            },
            {
                id = 17202,
                alias = "Npc17202",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_13:-3113.052,246.655,-4384.564,0.000,230.664,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 4
            }
        }
    },
    ["702505"] = {
        npcs = {
            {
                id = 12076,
                alias = "Npc12076",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_101:-3379.080,321.171,-4582.970,0.000,17.268,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1190}
                }
            },
            {
                id = 1076,
                alias = "Npc1076",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_102:-3379.505,321.171,-4580.892,0.000,170.642,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 2,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1095,
                alias = "Npc1095",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_103:-3377.888,321.171,-4581.400,0.000,224.032,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 3,
                spawnStateParams = {
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}},
                    freestyleParam = {freestyleType = 1240}
                }
            }
        }
    },
    ["702506"] = {
        npcs = {
            {
                id = 1013,
                alias = "Npc1013",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_39:-3064.219,246.802,-4409.238,0.000,81.657,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1033,
                alias = "Npc1033",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_40:-3062.483,246.802,-4408.901,0.000,262.691,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 2
            }
        }
    },
    ["702507"] = {
        npcs = {
            {
                id = 1038,
                alias = "Npc1038",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_15:-4241.861,200.158,-4087.759,0.000,267.178,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["702508"] = {},
    ["702509"] = {
        npcs = {
            {
                id = 12076,
                alias = "Npc12076",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_17:-4316.156,200.136,-4077.194,0.000,87.724,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["702510"] = {},
    ["702511"] = {
        npcs = {
            {
                id = 12076,
                alias = "Npc12076",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_19:-4720.051,479.993,-4263.103,0.000,71.063,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["702512"] = {
        transmit_points = {
            {
                point_id = 1,
                scene_id = 20374,
                pos = "[20374_457:-4403.012,257.430,-4204.802,0.000,259.164,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702513"] = {
        npcs = {
            {
                id = 17202,
                alias = "Npc17202",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_21:-4708.403,479.993,-4259.727,0.000,84.494,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["702514"] = {},
    ["702515"] = {
        npcs = {
            {
                id = 12076,
                alias = "Npc12076",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_22:-3422.517,323.527,-4614.772,0.000,229.859,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {
            {
                point_id = 1,
                scene_id = 20374,
                pos = "[20374_22:-3422.517,323.527,-4614.772,0.000,229.859,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702516"] = {},
    ["702517"] = {},
    ["702518"] = {},
    ["702519"] = {},
    ["702520"] = {}
}
