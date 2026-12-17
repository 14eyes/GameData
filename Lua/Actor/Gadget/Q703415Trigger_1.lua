require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703415Trigger_1 = class("Q703415Trigger_1", GadgetActorProxy)
Q703415Trigger_1.defaultAlias = "Q703415Trigger_1"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703415Trigger_1:OnPostDataPrepare()
    print("Q703415Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q703415Trigger_1:OnPostComponentPrepare()
    print("Q703415Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703415Trigger_1:TriggerIn()
    print("Q703415Trigger_1 - TriggerIn")
    actorMgr:GetActor("7034"):PlayerEnterDungeonByData({entrySceneId = 20395, pointId = 1, dungeonId = 1371, questId = 703423, questPointCfgId = 1}, datas.__EmbedClientConfig_50, nil, nil)
    this:DestroySelf()
end

function Q703415Trigger_1:PreTriggerIn()
    print("Q703415Trigger_1 - PreTriggerIn")
end

function Q703415Trigger_1:LightUpTriggerIn()
    print("Q703415Trigger_1 - LightUpTriggerIn")
end

function Q703415Trigger_1:TriggerOut()
    print("Q703415Trigger_1 - TriggerOut")
end

return Q703415Trigger_1
