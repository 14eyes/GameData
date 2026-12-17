require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703417Trigger = class("Q703417Trigger", GadgetActorProxy)
Q703417Trigger.defaultAlias = "Q703417Trigger"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703417Trigger:OnPostDataPrepare()
    print("Q703417Trigger - OnPostDataPrepare")
    this = self
end

function Q703417Trigger:OnPostComponentPrepare()
    print("Q703417Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(3, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703417Trigger:TriggerIn()
    print("Q703417Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 703417)
    this:DestroySelf()
end

function Q703417Trigger:PreTriggerIn()
    print("Q703417Trigger - PreTriggerIn")
end

function Q703417Trigger:LightUpTriggerIn()
    print("Q703417Trigger - LightUpTriggerIn")
end

function Q703417Trigger:TriggerOut()
    print("Q703417Trigger - TriggerOut")
end

return Q703417Trigger
