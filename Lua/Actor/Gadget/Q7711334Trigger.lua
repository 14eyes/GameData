require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711334Trigger = class("Q7711334Trigger", GadgetActorProxy)
Q7711334Trigger.defaultAlias = "Q7711334Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711334Trigger:OnPostDataPrepare()
    print("Q7711334Trigger - OnPostDataPrepare")
    this = self
end

function Q7711334Trigger:OnPostComponentPrepare()
    print("Q7711334Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(1, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711334Trigger:TriggerIn()
    print("Q7711334Trigger - TriggerIn")
    this:DestroySelf()
    actorMgr:GetActor("77113"):QuestNarratorTask(datas.NarratorWithId_7711334, nil)
end

function Q7711334Trigger:PreTriggerIn()
    print("Q7711334Trigger - PreTriggerIn")
end

function Q7711334Trigger:LightUpTriggerIn()
    print("Q7711334Trigger - LightUpTriggerIn")
end

function Q7711334Trigger:TriggerOut()
    print("Q7711334Trigger - TriggerOut")
end

return Q7711334Trigger
