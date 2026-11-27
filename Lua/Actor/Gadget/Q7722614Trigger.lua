require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7722614Trigger = class("Q7722614Trigger", GadgetActorProxy)
Q7722614Trigger.defaultAlias = "Q7722614Trigger"
local Q77226ClientConfig = require("Quest/Client/Q77226ClientConfig")

local this
local subIDs = Q77226ClientConfig.SubIDs
local datas = Q77226ClientConfig.Datas
local npcs = Q77226ClientConfig.Npcs
local points = Q77226ClientConfig.Points

function Q7722614Trigger:OnPostDataPrepare()
    print("Q7722614Trigger - OnPostDataPrepare")
    this = self
end

function Q7722614Trigger:OnPostComponentPrepare()
    print("Q7722614Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(120, 320, 30, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77226)
end

function Q7722614Trigger:TriggerIn()
    print("Q7722614Trigger - TriggerIn")
end

function Q7722614Trigger:PreTriggerIn()
    print("Q7722614Trigger - PreTriggerIn")
end

function Q7722614Trigger:LightUpTriggerIn()
    print("Q7722614Trigger - LightUpTriggerIn")
end

function Q7722614Trigger:TriggerOut()
    print("Q7722614Trigger - TriggerOut")
    actorUtils.FinishQuestWithParam({true}, {7722614})
end

return Q7722614Trigger
