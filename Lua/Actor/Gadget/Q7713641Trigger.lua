require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7713641Trigger = class("Q7713641Trigger", GadgetActorProxy)
Q7713641Trigger.defaultAlias = "Q7713641Trigger"
local Q77136ClientConfig = require("Quest/Client/Q77136ClientConfig")

local this
local subIDs = Q77136ClientConfig.SubIDs
local datas = Q77136ClientConfig.Datas
local npcs = Q77136ClientConfig.Npcs
local points = Q77136ClientConfig.Points

function Q7713641Trigger:OnPostDataPrepare()
    print("Q7713641Trigger - OnPostDataPrepare")
    this = self
end

function Q7713641Trigger:OnPostComponentPrepare()
    print("Q7713641Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77136)
end

function Q7713641Trigger:TriggerIn()
    print("Q7713641Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7713641})
    this:DestroySelf()
end

function Q7713641Trigger:PreTriggerIn()
    print("Q7713641Trigger - PreTriggerIn")
end

function Q7713641Trigger:LightUpTriggerIn()
    print("Q7713641Trigger - LightUpTriggerIn")
end

function Q7713641Trigger:TriggerOut()
    print("Q7713641Trigger - TriggerOut")
end

return Q7713641Trigger
