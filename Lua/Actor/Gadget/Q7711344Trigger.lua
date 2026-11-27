require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711344Trigger = class("Q7711344Trigger", GadgetActorProxy)
Q7711344Trigger.defaultAlias = "Q7711344Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711344Trigger:OnPostDataPrepare()
    print("Q7711344Trigger - OnPostDataPrepare")
    this = self
end

function Q7711344Trigger:OnPostComponentPrepare()
    print("Q7711344Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(6.38469, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711344Trigger:TriggerIn()
    print("Q7711344Trigger - TriggerIn")
    actorMgr:GetActor("77113"):QuestNarratorTask(datas.NarratorWithId_7711344, nil)
    this:DestroySelf()
end

function Q7711344Trigger:PreTriggerIn()
    print("Q7711344Trigger - PreTriggerIn")
end

function Q7711344Trigger:LightUpTriggerIn()
    print("Q7711344Trigger - LightUpTriggerIn")
end

function Q7711344Trigger:TriggerOut()
    print("Q7711344Trigger - TriggerOut")
end

return Q7711344Trigger
