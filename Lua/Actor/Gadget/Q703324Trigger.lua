require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703324Trigger = class("Q703324Trigger", GadgetActorProxy)
Q703324Trigger.defaultAlias = "Q703324Trigger"
local Q7033ClientConfig = require("Quest/Client/Q7033ClientConfig")

local this
local subIDs = Q7033ClientConfig.SubIDs
local datas = Q7033ClientConfig.Datas
local npcs = Q7033ClientConfig.Npcs
local points = Q7033ClientConfig.Points

function Q703324Trigger:OnPostDataPrepare()
    print("Q703324Trigger - OnPostDataPrepare")
    this = self
end

function Q703324Trigger:OnPostComponentPrepare()
    print("Q703324Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(1, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7033)
end

function Q703324Trigger:TriggerIn()
    print("Q703324Trigger - TriggerIn")
    this:DestroySelf()
end

function Q703324Trigger:PreTriggerIn()
    print("Q703324Trigger - PreTriggerIn")
end

function Q703324Trigger:LightUpTriggerIn()
    print("Q703324Trigger - LightUpTriggerIn")
end

function Q703324Trigger:TriggerOut()
    print("Q703324Trigger - TriggerOut")
end

return Q703324Trigger
