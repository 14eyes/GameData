require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711329Trigger = class("Q7711329Trigger", GadgetActorProxy)
Q7711329Trigger.defaultAlias = "Q7711329Trigger"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711329Trigger:OnPostDataPrepare()
    print("Q7711329Trigger - OnPostDataPrepare")
    this = self
end

function Q7711329Trigger:OnPostComponentPrepare()
    print("Q7711329Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8.556446, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711329Trigger:TriggerIn()
    print("Q7711329Trigger - TriggerIn")
end

function Q7711329Trigger:PreTriggerIn()
    print("Q7711329Trigger - PreTriggerIn")
end

function Q7711329Trigger:LightUpTriggerIn()
    print("Q7711329Trigger - LightUpTriggerIn")
end

function Q7711329Trigger:TriggerOut()
    print("Q7711329Trigger - TriggerOut")
end

return Q7711329Trigger
