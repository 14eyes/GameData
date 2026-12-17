require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703414Trigger = class("Q703414Trigger", GadgetActorProxy)
Q703414Trigger.defaultAlias = "Q703414Trigger"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703414Trigger:OnPostDataPrepare()
    print("Q703414Trigger - OnPostDataPrepare")
    this = self
end

function Q703414Trigger:OnPostComponentPrepare()
    print("Q703414Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703414Trigger:TriggerIn()
    print("Q703414Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 703414)
    this:DestroySelf()
end

function Q703414Trigger:PreTriggerIn()
    print("Q703414Trigger - PreTriggerIn")
end

function Q703414Trigger:LightUpTriggerIn()
    print("Q703414Trigger - LightUpTriggerIn")
end

function Q703414Trigger:TriggerOut()
    print("Q703414Trigger - TriggerOut")
end

return Q703414Trigger
