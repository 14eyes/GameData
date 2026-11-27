require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702609_TriggerIn = class("Q702609_TriggerIn", GadgetActorProxy)
Q702609_TriggerIn.defaultAlias = "Q702609_TriggerIn"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702609_TriggerIn:OnPostDataPrepare()
    print("Q702609_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702609_TriggerIn:OnPostComponentPrepare()
    print("Q702609_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702609_TriggerIn:TriggerIn()
    print("Q702609_TriggerIn - TriggerIn")
    actorMgr:GetActor("7026"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374004, dungeonId = 1355, questId = 702609, questPointCfgId = 2}, datas.__EmbedClientConfig_36, nil, nil)
    this:DestroySelf()
end

function Q702609_TriggerIn:PreTriggerIn()
    print("Q702609_TriggerIn - PreTriggerIn")
end

function Q702609_TriggerIn:LightUpTriggerIn()
    print("Q702609_TriggerIn - LightUpTriggerIn")
end

function Q702609_TriggerIn:TriggerOut()
    print("Q702609_TriggerIn - TriggerOut")
end

return Q702609_TriggerIn
