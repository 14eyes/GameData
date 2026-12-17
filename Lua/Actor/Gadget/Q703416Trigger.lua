require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703416Trigger = class("Q703416Trigger", GadgetActorProxy)
Q703416Trigger.defaultAlias = "Q703416Trigger"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703416Trigger:OnPostDataPrepare()
    print("Q703416Trigger - OnPostDataPrepare")
    this = self
end

function Q703416Trigger:OnPostComponentPrepare()
    print("Q703416Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703416Trigger:TriggerIn()
    print("Q703416Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 703416)
    this:DestroySelf()
end

function Q703416Trigger:PreTriggerIn()
    print("Q703416Trigger - PreTriggerIn")
end

function Q703416Trigger:LightUpTriggerIn()
    print("Q703416Trigger - LightUpTriggerIn")
end

function Q703416Trigger:TriggerOut()
    print("Q703416Trigger - TriggerOut")
end

return Q703416Trigger
