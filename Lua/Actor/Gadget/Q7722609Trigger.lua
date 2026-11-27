require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7722609Trigger = class("Q7722609Trigger", GadgetActorProxy)
Q7722609Trigger.defaultAlias = "Q7722609Trigger"
local Q77226ClientConfig = require("Quest/Client/Q77226ClientConfig")

local this
local subIDs = Q77226ClientConfig.SubIDs
local datas = Q77226ClientConfig.Datas
local npcs = Q77226ClientConfig.Npcs
local points = Q77226ClientConfig.Points

function Q7722609Trigger:OnPostDataPrepare()
    print("Q7722609Trigger - OnPostDataPrepare")
    this = self
end

function Q7722609Trigger:OnPostComponentPrepare()
    print("Q7722609Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(120, 320, 30, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77226)
end

function Q7722609Trigger:TriggerIn()
    print("Q7722609Trigger - TriggerIn")
end

function Q7722609Trigger:PreTriggerIn()
    print("Q7722609Trigger - PreTriggerIn")
end

function Q7722609Trigger:LightUpTriggerIn()
    print("Q7722609Trigger - LightUpTriggerIn")
end

function Q7722609Trigger:TriggerOut()
    print("Q7722609Trigger - TriggerOut")
    actorUtils.FinishQuestWithParam({true}, {7722609})
end

return Q7722609Trigger
