main_id = 7027
local tbl = {}
local n = 702701
local v = 702720
local n2 = 702702
local n3 = 702721
local n4 = 702703
local n5 = 702722
local n6 = 702711
local n7 = 702712
local n8 = 702713
local n9 = 702714
local n10 = 702715
local n11 = 702716
local n12 = 702704
local n13 = 702718
local n14 = 702719
local n15 = 702724
local n16 = 702706
local n17 = 702707
local n18 = 702708
local n19 = 702709
local n20 = 702710
local n21 = 702723
local n22 = 702717
tbl[1] = 702705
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
tbl[21] = n19
tbl[22] = n20
tbl[23] = n21
tbl[24] = n22
sub_ids = tbl
finish_action = {CLIENT = {}, SERVER = {}}
fail_action = {CLIENT = {}, SERVER = {}}
cancel_action = {CLIENT = {}, SERVER = {}}

rewind_data = {
    ["702701"] = {},
    ["702704"] = {},
    ["702705"] = {},
    ["702706"] = {
        avatar = {
            offline_dungeon_id = 1349,
            scene_id = 20381,
            pos = "[20381_1:-1663.015,200.181,10008.050,0.000,196.200,0.000]"
        }
    },
    ["702707"] = {
        avatar = {offline_dungeon_id = 1349, scene_id = 20381, pos = "[20381_3:-2599.279,-668.697,8535.327]"}
    },
    ["702708"] = {},
    ["702709"] = {},
    ["702710"] = {},
    ["702711"] = {},
    ["702712"] = {},
    ["702713"] = {},
    ["702714"] = {},
    ["702715"] = {},
    ["702716"] = {},
    ["702717"] = {},
    ["702718"] = {},
    ["702719"] = {},
    ["702720"] = {},
    ["702721"] = {},
    ["702722"] = {},
    ["702723"] = {},
    ["702724"] = {}
}

quest_data = {
    ["702701"] = {
        npcs = {
            {
                id = 1073,
                alias = "Npc1073",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_123:-1872.815,60.377,8992.803,0.000,5.408,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            },
            {
                id = 1312,
                alias = "Npc1312",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_125:-1871.303,60.377,8993.611,0.000,241.628,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 2
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_124:-1872.641,60.377,8994.528,0.000,187.691,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 3
            }
        }
    },
    ["702702"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[20393_1:-6.205,2.863,0.048,0.000,271.560,0.000]",
                scene_id = 20393,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points_enter_dungeon = {{point_id = 2, dungeon_id = 1360, pos = "[20393_2:-17.782,1.691,0.000,0.000,89.846,0.000]"}}
    },
    ["702703"] = {
        npcs = {
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[20403_3:-14.092,0.032,21.820]",
                scene_id = 20403,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points_enter_dungeon = {{point_id = 2, dungeon_id = 1370, pos = "[20403_1:-7.584,0.032,3.226]"}}
    },
    ["702704"] = {
        npcs = {
            {
                id = 1073,
                alias = "Npc1073",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_242:-2901.504,202.878,9046.336,0.000,321.427,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1312,
                alias = "Npc1312",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_248:-1217.762,303.204,9484.452,0.000,174.865,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 2,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1086,
                alias = "Npc1086",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_243:-2901.975,202.888,9048.397,0.000,182.328,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 3,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1096,
                alias = "Npc1096",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_53:-1639.175,12.797,9717.366,0.000,58.660,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 4
            },
            {
                id = 6092,
                alias = "Npc6092",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_49:-1344.296,164.072,7649.683,0.000,267.700,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 5
            },
            {
                id = 1088,
                alias = "Npc1088",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_50:-2097.066,243.995,8457.594,0.000,222.852,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 6
            },
            {
                id = 14221,
                alias = "Npc14221",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_51:-2096.317,243.995,8456.995,0.000,245.070,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 7
            },
            {
                id = 1092,
                alias = "Npc1092",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_52:-1217.528,303.204,9483.221,0.000,350.561,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 8,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 1098,
                alias = "Npc1098",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_54:-2703.236,326.195,10272.130,0.000,74.503,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 9
            },
            {
                id = 17550,
                alias = "Npc17550",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_132:-1342.158,165.783,7652.250,0.000,265.683,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 10
            },
            {
                id = 17551,
                alias = "Npc17551",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_131:-2107.950,251.513,8430.743,0.000,10.062,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 11
            },
            {
                id = 17552,
                alias = "Npc17552",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_130:-2918.931,206.910,9033.344,0.000,83.412,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 12
            },
            {
                id = 17553,
                alias = "Npc17553",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_128:-1205.516,304.841,9485.762,0.000,349.962,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 13
            },
            {
                id = 17554,
                alias = "Npc17554",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_127:-1649.012,17.198,9709.813,0.000,58.579,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 14
            },
            {
                id = 17555,
                alias = "Npc17555",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_129:-2718.489,330.290,10264.560,0.000,103.071,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 15
            },
            {
                id = 1091,
                alias = "Npc1091",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_253:-2701.733,326.195,10272.660,0.000,254.089,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 16
            },
            {
                id = 1094,
                alias = "Npc1094",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_252:-1637.598,12.796,9717.661,0.000,258.356,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 17
            },
            {
                id = 1307,
                alias = "Npc1307",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_251:-1638.214,12.796,9718.632,0.000,219.010,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 18
            },
            {
                id = 1087,
                alias = "Npc1087",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_241:-2903.653,202.885,9047.310,0.000,94.297,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 19,
                spawnStateParams = {lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}}
            },
            {
                id = 17343,
                alias = "Npc17343",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_262:-2902.380,202.887,9045.924,0.000,330.847,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 20
            },
            {
                id = 17768,
                alias = "Npc17768",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_454:-2880.531,200.000,9057.880,0.000,295.336,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 21,
                spawnStateParams = {
                    skipCloseToGround = true,
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}
                }
            },
            {
                id = 17769,
                alias = "Npc17769",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_455:-2883.106,200.000,9059.064,0.000,113.979,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 22,
                spawnStateParams = {
                    skipCloseToGround = true,
                    lookAtParam = {lockHeadControl = true, lookPos = {x = 0.0, y = 0.0, z = 0.0}}
                }
            }
        },
        transmit_points = {
            {
                point_id = 1,
                scene_id = 20374,
                pos = "[20374_265:-1657.398,200.167,10015.300,0.000,198.535,0.000]"
            }
        }
    },
    ["702705"] = {},
    ["702706"] = {
        transmit_points = {
            {point_id = 1, scene_id = 20381, pos = "[20381_4:-2523.771,-621.156,8429.702,0.000,319.290,0.000]"}
        }
    },
    ["702707"] = {
        npcs = {
            {
                id = 17204,
                alias = "Npc17204",
                script = "Actor/Npc/TempNPC",
                pos = "[20381_3:-2599.279,-668.697,8535.327]",
                scene_id = 20381,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points_enter_dungeon = {{point_id = 2, dungeon_id = 1349, pos = "[20381_3:-2599.279,-668.697,8535.327]"}}
    },
    ["702708"] = {
        transmit_points_enter_dungeon = {
            {
                point_id = 2,
                dungeon_id = 1355,
                pos = "[20389_1:494.578,279.091,572.437,0.000,180.000,0.000]",
                set_revive_point = true
            },
            {point_id = 3, dungeon_id = 1355, pos = "[20389_1:494.578,279.091,572.437,0.000,180.000,0.000]"}
        }
    },
    ["702709"] = {
        npcs = {
            {
                id = 1089,
                alias = "Npc1089",
                script = "Actor/Npc/TempNPC",
                pos = "[20389_15:493.666,279.091,544.338,0.000,180.034,0.000]",
                scene_id = 20389,
                room_id = 0,
                data_index = 1
            }
        }
    },
    ["702710"] = {
        npcs = {
            {
                id = 17204,
                alias = "Npc17204",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_33:-1906.213,52.422,9066.182,0.000,154.982,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points_enter_dungeon = {
            {
                point_id = 2,
                dungeon_id = 1345,
                pos = "[20374_33:-1906.213,52.422,9066.182,0.000,154.982,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702711"] = {},
    ["702712"] = {},
    ["702713"] = {},
    ["702714"] = {},
    ["702715"] = {},
    ["702716"] = {},
    ["702717"] = {
        transmit_points_enter_dungeon = {
            {
                point_id = 2,
                dungeon_id = 1345,
                pos = "[20374_263:-1959.045,64.974,9086.427,0.000,195.959,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702718"] = {
        npcs = {
            {
                id = 17523,
                alias = "Npc17523",
                script = "Actor/Npc/TempNPC",
                pos = "[20374_265:-1657.398,200.167,10015.300,0.000,198.535,0.000]",
                scene_id = 20374,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points = {{point_id = 1, scene_id = 20381, pos = "[20381_2:-1679.561,207.271,9953.999,0.000,198.473,0.000]"}},
        transmit_points_enter_dungeon = {
            {point_id = 2, dungeon_id = 1349, pos = "[20381_2:-1679.561,207.271,9953.999,0.000,198.473,0.000]"}
        }
    },
    ["702719"] = {},
    ["702720"] = {},
    ["702721"] = {
        transmit_points_enter_dungeon = {
            {
                point_id = 2,
                dungeon_id = 1345,
                pos = "[20374_261:-2004.001,176.821,9635.999,0.000,339.891,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702722"] = {
        transmit_points_enter_dungeon = {
            {
                point_id = 2,
                dungeon_id = 1345,
                pos = "[20374_126:-2005.480,176.945,9641.442,0.000,145.266,0.000]",
                set_revive_point = true
            }
        }
    },
    ["702723"] = {
        npcs = {
            {
                id = 17204,
                alias = "Npc17204",
                script = "Actor/Npc/TempNPC",
                pos = "[20393_5:39.024,1.617,-4.355,0.000,56.557,0.000]",
                scene_id = 20393,
                room_id = 0,
                data_index = 1
            }
        },
        transmit_points_enter_dungeon = {{point_id = 2, dungeon_id = 1360, pos = "[20393_5:39.024,1.617,-4.355,0.000,56.557,0.000]"}}
    },
    ["702724"] = {
        transmit_points_enter_dungeon = {
            {
                point_id = 2,
                dungeon_id = 1345,
                pos = "[20374_453:-1649.017,200.000,10045.310,0.000,198.211,0.000]",
                set_revive_point = true
            }
        }
    }
}
