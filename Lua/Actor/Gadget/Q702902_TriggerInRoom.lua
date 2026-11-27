require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702902_TriggerInRoom = class("Q702902_TriggerInRoom", GadgetActorProxy)
Q702902_TriggerInRoom.defaultAlias = "Q702902_TriggerInRoom"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702902_TriggerInRoom:OnPostDataPrepare()
    print("Q702902_TriggerInRoom - OnPostDataPrepare")
    this = self
end

function Q702902_TriggerInRoom:OnPostComponentPrepare()
    print("Q702902_TriggerInRoom - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702902_TriggerInRoom:TriggerIn()
    print("Q702902_TriggerInRoom - TriggerIn")
    actorMgr:GetActor("7029"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374001, dungeonId = 1358, questId = 702902, questPointCfgId = 1}, datas.__EmbedClientConfig_32, nil, nil)
    this:DestroySelf()
end

function Q702902_TriggerInRoom:PreTriggerIn()
    print("Q702902_TriggerInRoom - PreTriggerIn")
end

function Q702902_TriggerInRoom:LightUpTriggerIn()
    print("Q702902_TriggerInRoom - LightUpTriggerIn")
end

function Q702902_TriggerInRoom:TriggerOut()
    print("Q702902_TriggerInRoom - TriggerOut")
end

return Q702902_TriggerInRoom
