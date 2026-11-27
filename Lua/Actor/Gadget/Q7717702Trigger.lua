require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7717702Trigger = class("Q7717702Trigger", GadgetActorProxy)
Q7717702Trigger.defaultAlias = "Q7717702Trigger"
local Q77177ClientConfig = require("Quest/Client/Q77177ClientConfig")

local this
local subIDs = Q77177ClientConfig.SubIDs
local datas = Q77177ClientConfig.Datas
local npcs = Q77177ClientConfig.Npcs
local points = Q77177ClientConfig.Points

function Q7717702Trigger:OnPostDataPrepare()
    print("Q7717702Trigger - OnPostDataPrepare")
    this = self
end

function Q7717702Trigger:OnPostComponentPrepare()
    print("Q7717702Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(13.552782, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77177)
end

function Q7717702Trigger:TriggerIn()
    print("Q7717702Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7717702})
    this:DestroySelf()
end

function Q7717702Trigger:PreTriggerIn()
    print("Q7717702Trigger - PreTriggerIn")
end

function Q7717702Trigger:LightUpTriggerIn()
    print("Q7717702Trigger - LightUpTriggerIn")
end

function Q7717702Trigger:TriggerOut()
    print("Q7717702Trigger - TriggerOut")
end

return Q7717702Trigger
