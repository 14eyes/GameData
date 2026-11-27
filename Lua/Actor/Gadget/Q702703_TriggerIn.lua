require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702703_TriggerIn = class("Q702703_TriggerIn", GadgetActorProxy)
Q702703_TriggerIn.defaultAlias = "Q702703_TriggerIn"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702703_TriggerIn:OnPostDataPrepare()
    print("Q702703_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702703_TriggerIn:OnPostComponentPrepare()
    print("Q702703_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702703_TriggerIn:TriggerIn()
    print("Q702703_TriggerIn - TriggerIn")
    actorMgr:GetActor("7027"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374014, dungeonId = 1370, questId = 702703, questPointCfgId = 2}, datas.__EmbedClientConfig_45, nil, nil)
    this:DestroySelf()
end

function Q702703_TriggerIn:PreTriggerIn()
    print("Q702703_TriggerIn - PreTriggerIn")
end

function Q702703_TriggerIn:LightUpTriggerIn()
    print("Q702703_TriggerIn - LightUpTriggerIn")
end

function Q702703_TriggerIn:TriggerOut()
    print("Q702703_TriggerIn - TriggerOut")
end

return Q702703_TriggerIn
