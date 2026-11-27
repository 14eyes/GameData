require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702707Trigger = class("Q702707Trigger", GadgetActorProxy)
Q702707Trigger.defaultAlias = "Q702707Trigger"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702707Trigger:OnPostDataPrepare()
    print("Q702707Trigger - OnPostDataPrepare")
    this = self
end

function Q702707Trigger:OnPostComponentPrepare()
    print("Q702707Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702707Trigger:TriggerIn()
    print("Q702707Trigger - TriggerIn")
    actorMgr:GetActor("7027"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374007, dungeonId = 1349, questId = 702707, questPointCfgId = 2}, datas.__EmbedClientConfig_53, nil, nil)
end

function Q702707Trigger:PreTriggerIn()
    print("Q702707Trigger - PreTriggerIn")
end

function Q702707Trigger:LightUpTriggerIn()
    print("Q702707Trigger - LightUpTriggerIn")
end

function Q702707Trigger:TriggerOut()
    print("Q702707Trigger - TriggerOut")
end

return Q702707Trigger
