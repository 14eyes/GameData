require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703420Trigger = class("Q703420Trigger", GadgetActorProxy)
Q703420Trigger.defaultAlias = "Q703420Trigger"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703420Trigger:OnPostDataPrepare()
    print("Q703420Trigger - OnPostDataPrepare")
    this = self
end

function Q703420Trigger:OnPostComponentPrepare()
    print("Q703420Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703420Trigger:TriggerIn()
    print("Q703420Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703420})
    this:DestroySelf()
end

function Q703420Trigger:PreTriggerIn()
    print("Q703420Trigger - PreTriggerIn")
end

function Q703420Trigger:LightUpTriggerIn()
    print("Q703420Trigger - LightUpTriggerIn")
end

function Q703420Trigger:TriggerOut()
    print("Q703420Trigger - TriggerOut")
end

return Q703420Trigger
