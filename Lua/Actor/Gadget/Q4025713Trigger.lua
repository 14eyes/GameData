require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q4025713Trigger = class("Q4025713Trigger", GadgetActorProxy)
Q4025713Trigger.defaultAlias = "Q4025713Trigger"
local Q40257ClientConfig = require("Quest/Client/Q40257ClientConfig")

local this
local subIDs = Q40257ClientConfig.SubIDs
local datas = Q40257ClientConfig.Datas
local npcs = Q40257ClientConfig.Npcs
local points = Q40257ClientConfig.Points

function Q4025713Trigger:OnPostDataPrepare()
    print("Q4025713Trigger - OnPostDataPrepare")
    this = self
end

function Q4025713Trigger:OnPostComponentPrepare()
    print("Q4025713Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 40257)
end

function Q4025713Trigger:TriggerIn()
    print("Q4025713Trigger - TriggerIn")
    this:DestroySelf()
end

function Q4025713Trigger:PreTriggerIn()
    print("Q4025713Trigger - PreTriggerIn")
end

function Q4025713Trigger:LightUpTriggerIn()
    print("Q4025713Trigger - LightUpTriggerIn")
    actorMgr:GetActor("40257"):ShowBlackScreenWithDialogText(0, 1, 0, nil, nil, nil, 0, true, true)
end

function Q4025713Trigger:TriggerOut()
    print("Q4025713Trigger - TriggerOut")
end

return Q4025713Trigger
