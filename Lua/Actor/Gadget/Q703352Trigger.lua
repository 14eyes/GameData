require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703352Trigger = class("Q703352Trigger", GadgetActorProxy)
Q703352Trigger.defaultAlias = "Q703352Trigger"
local Q7033ClientConfig = require("Quest/Client/Q7033ClientConfig")

local this
local subIDs = Q7033ClientConfig.SubIDs
local datas = Q7033ClientConfig.Datas
local npcs = Q7033ClientConfig.Npcs
local points = Q7033ClientConfig.Points

function Q703352Trigger:OnPostDataPrepare()
    print("Q703352Trigger - OnPostDataPrepare")
    this = self
end

function Q703352Trigger:OnPostComponentPrepare()
    print("Q703352Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7033)
end

function Q703352Trigger:TriggerIn()
    print("Q703352Trigger - TriggerIn")
    actorMgr:GetActor("7033"):PlayerEnterDungeonByData({entrySceneId = 3, pointId = 2285, dungeonId = 1368, questId = 703352, questPointCfgId = 1}, datas.__EmbedClientConfig_41, nil, nil)
    this:DestroySelf()
end

function Q703352Trigger:PreTriggerIn()
    print("Q703352Trigger - PreTriggerIn")
end

function Q703352Trigger:LightUpTriggerIn()
    print("Q703352Trigger - LightUpTriggerIn")
end

function Q703352Trigger:TriggerOut()
    print("Q703352Trigger - TriggerOut")
end

return Q703352Trigger
