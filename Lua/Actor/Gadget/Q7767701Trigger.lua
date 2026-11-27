require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7767701Trigger = class("Q7767701Trigger", GadgetActorProxy)
Q7767701Trigger.defaultAlias = "Q7767701Trigger"
local Q77677ClientConfig = require("Quest/Client/Q77677ClientConfig")

local this
local subIDs = Q77677ClientConfig.SubIDs
local datas = Q77677ClientConfig.Datas
local npcs = Q77677ClientConfig.Npcs
local points = Q77677ClientConfig.Points

function Q7767701Trigger:OnPostDataPrepare()
    print("Q7767701Trigger - OnPostDataPrepare")
    this = self
end

function Q7767701Trigger:OnPostComponentPrepare()
    print("Q7767701Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77677)
end

function Q7767701Trigger:TriggerIn()
    print("Q7767701Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7767701})
    this:DestroySelf()
end

function Q7767701Trigger:PreTriggerIn()
    print("Q7767701Trigger - PreTriggerIn")
end

function Q7767701Trigger:LightUpTriggerIn()
    print("Q7767701Trigger - LightUpTriggerIn")
end

function Q7767701Trigger:TriggerOut()
    print("Q7767701Trigger - TriggerOut")
end

return Q7767701Trigger
