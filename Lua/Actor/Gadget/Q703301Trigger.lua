require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703301Trigger = class("Q703301Trigger", GadgetActorProxy)
Q703301Trigger.defaultAlias = "Q703301Trigger"
local Q7033ClientConfig = require("Quest/Client/Q7033ClientConfig")

local this
local subIDs = Q7033ClientConfig.SubIDs
local datas = Q7033ClientConfig.Datas
local npcs = Q7033ClientConfig.Npcs
local points = Q7033ClientConfig.Points

function Q703301Trigger:OnPostDataPrepare()
    print("Q703301Trigger - OnPostDataPrepare")
    this = self
end

function Q703301Trigger:OnPostComponentPrepare()
    print("Q703301Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7033)
end

function Q703301Trigger:TriggerIn()
    print("Q703301Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 703301)
    this:DestroySelf()
end

function Q703301Trigger:PreTriggerIn()
    print("Q703301Trigger - PreTriggerIn")
end

function Q703301Trigger:LightUpTriggerIn()
    print("Q703301Trigger - LightUpTriggerIn")
end

function Q703301Trigger:TriggerOut()
    print("Q703301Trigger - TriggerOut")
end

return Q703301Trigger
