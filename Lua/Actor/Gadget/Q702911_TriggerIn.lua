require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702911_TriggerIn = class("Q702911_TriggerIn", GadgetActorProxy)
Q702911_TriggerIn.defaultAlias = "Q702911_TriggerIn"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702911_TriggerIn:OnPostDataPrepare()
    print("Q702911_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702911_TriggerIn:OnPostComponentPrepare()
    print("Q702911_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702911_TriggerIn:TriggerIn()
    print("Q702911_TriggerIn - TriggerIn")
    actorMgr:GetActor("7029"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374004, dungeonId = 1355, questId = 702911, questPointCfgId = 1}, datas.__EmbedClientConfig_38, nil, nil)
    this:DestroySelf()
end

function Q702911_TriggerIn:PreTriggerIn()
    print("Q702911_TriggerIn - PreTriggerIn")
end

function Q702911_TriggerIn:LightUpTriggerIn()
    print("Q702911_TriggerIn - LightUpTriggerIn")
end

function Q702911_TriggerIn:TriggerOut()
    print("Q702911_TriggerIn - TriggerOut")
end

return Q702911_TriggerIn
