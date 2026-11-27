require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7730413Trigger = class("Q7730413Trigger", GadgetActorProxy)
Q7730413Trigger.defaultAlias = "Q7730413Trigger"
local Q77304ClientConfig = require("Quest/Client/Q77304ClientConfig")

local this
local subIDs = Q77304ClientConfig.SubIDs
local datas = Q77304ClientConfig.Datas
local npcs = Q77304ClientConfig.Npcs
local points = Q77304ClientConfig.Points

function Q7730413Trigger:OnPostDataPrepare()
    print("Q7730413Trigger - OnPostDataPrepare")
    this = self
end

function Q7730413Trigger:OnPostComponentPrepare()
    print("Q7730413Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77304)
end

function Q7730413Trigger:TriggerIn()
    print("Q7730413Trigger - TriggerIn")
    actorMgr:GetActor("77304"):RequestInteraction(npcs.Paimon.alias, "", true)
end

function Q7730413Trigger:PreTriggerIn()
    print("Q7730413Trigger - PreTriggerIn")
end

function Q7730413Trigger:LightUpTriggerIn()
    print("Q7730413Trigger - LightUpTriggerIn")
end

function Q7730413Trigger:TriggerOut()
    print("Q7730413Trigger - TriggerOut")
end

return Q7730413Trigger
