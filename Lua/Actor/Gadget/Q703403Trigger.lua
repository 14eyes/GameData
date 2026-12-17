require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703403Trigger = class("Q703403Trigger", GadgetActorProxy)
Q703403Trigger.defaultAlias = "Q703403Trigger"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703403Trigger:OnPostDataPrepare()
    print("Q703403Trigger - OnPostDataPrepare")
    this = self
end

function Q703403Trigger:OnPostComponentPrepare()
    print("Q703403Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703403Trigger:TriggerIn()
    print("Q703403Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 703403)
    this:DestroySelf()
end

function Q703403Trigger:PreTriggerIn()
    print("Q703403Trigger - PreTriggerIn")
end

function Q703403Trigger:LightUpTriggerIn()
    print("Q703403Trigger - LightUpTriggerIn")
end

function Q703403Trigger:TriggerOut()
    print("Q703403Trigger - TriggerOut")
end

return Q703403Trigger
