require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702910_TriggerIn02 = class("Q702910_TriggerIn02", GadgetActorProxy)
Q702910_TriggerIn02.defaultAlias = "Q702910_TriggerIn02"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702910_TriggerIn02:OnPostDataPrepare()
    print("Q702910_TriggerIn02 - OnPostDataPrepare")
    this = self
end

function Q702910_TriggerIn02:OnPostComponentPrepare()
    print("Q702910_TriggerIn02 - OnPostComponentPrepare")
    this:AddComponentTrigger(80, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702910_TriggerIn02:TriggerIn()
    print("Q702910_TriggerIn02 - TriggerIn")
    actorMgr:GetActor("7029"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374004, dungeonId = 1355, questId = 702910, questPointCfgId = 1}, datas.__EmbedClientConfig_40, nil, nil)
    this:DestroySelf()
end

function Q702910_TriggerIn02:PreTriggerIn()
    print("Q702910_TriggerIn02 - PreTriggerIn")
end

function Q702910_TriggerIn02:LightUpTriggerIn()
    print("Q702910_TriggerIn02 - LightUpTriggerIn")
end

function Q702910_TriggerIn02:TriggerOut()
    print("Q702910_TriggerIn02 - TriggerOut")
end

return Q702910_TriggerIn02
