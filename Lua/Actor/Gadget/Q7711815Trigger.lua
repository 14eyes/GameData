require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711815Trigger = class("Q7711815Trigger", GadgetActorProxy)
Q7711815Trigger.defaultAlias = "Q7711815Trigger"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711815Trigger:OnPostDataPrepare()
    print("Q7711815Trigger - OnPostDataPrepare")
    this = self
end

function Q7711815Trigger:OnPostComponentPrepare()
    print("Q7711815Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711815Trigger:TriggerIn()
    print("Q7711815Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7711815)
    this:DestroySelf()
end

function Q7711815Trigger:PreTriggerIn()
    print("Q7711815Trigger - PreTriggerIn")
end

function Q7711815Trigger:LightUpTriggerIn()
    print("Q7711815Trigger - LightUpTriggerIn")
end

function Q7711815Trigger:TriggerOut()
    print("Q7711815Trigger - TriggerOut")
end

return Q7711815Trigger
