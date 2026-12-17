require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703520Trigger = class("Q703520Trigger", GadgetActorProxy)
Q703520Trigger.defaultAlias = "Q703520Trigger"
local Q7035ClientConfig = require("Quest/Client/Q7035ClientConfig")

local this
local subIDs = Q7035ClientConfig.SubIDs
local datas = Q7035ClientConfig.Datas
local npcs = Q7035ClientConfig.Npcs
local points = Q7035ClientConfig.Points

function Q703520Trigger:OnPostDataPrepare()
    print("Q703520Trigger - OnPostDataPrepare")
    this = self
end

function Q703520Trigger:OnPostComponentPrepare()
    print("Q703520Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7035)
end

function Q703520Trigger:TriggerIn()
    print("Q703520Trigger - TriggerIn")
    actorMgr:GetActor("7035"):PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2309, dungeonId = 1363, questId = 703520, questPointCfgId = 1}, datas.__EmbedClientConfig_18, nil, nil)
    this:DestroySelf()
end

function Q703520Trigger:PreTriggerIn()
    print("Q703520Trigger - PreTriggerIn")
end

function Q703520Trigger:LightUpTriggerIn()
    print("Q703520Trigger - LightUpTriggerIn")
end

function Q703520Trigger:TriggerOut()
    print("Q703520Trigger - TriggerOut")
end

return Q703520Trigger
