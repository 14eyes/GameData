require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q4025514Trigger = class("Q4025514Trigger", GadgetActorProxy)
Q4025514Trigger.defaultAlias = "Q4025514Trigger"
local Q40255ClientConfig = require("Quest/Client/Q40255ClientConfig")

local this
local subIDs = Q40255ClientConfig.SubIDs
local datas = Q40255ClientConfig.Datas
local npcs = Q40255ClientConfig.Npcs

function Q4025514Trigger:OnPostDataPrepare()
    print("Q4025514Trigger - OnPostDataPrepare")
    this = self
end

function Q4025514Trigger:OnPostComponentPrepare()
    print("Q4025514Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 40255)
end

function Q4025514Trigger:TriggerIn()
    print("Q4025514Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {4025514})
    this:DestroySelf()
end

function Q4025514Trigger:PreTriggerIn()
    print("Q4025514Trigger - PreTriggerIn")
end

function Q4025514Trigger:LightUpTriggerIn()
    print("Q4025514Trigger - LightUpTriggerIn")
end

function Q4025514Trigger:TriggerOut()
    print("Q4025514Trigger - TriggerOut")
end

return Q4025514Trigger
