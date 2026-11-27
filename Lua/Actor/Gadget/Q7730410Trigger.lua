require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7730410Trigger = class("Q7730410Trigger", GadgetActorProxy)
Q7730410Trigger.defaultAlias = "Q7730410Trigger"
local Q77304ClientConfig = require("Quest/Client/Q77304ClientConfig")

local this
local subIDs = Q77304ClientConfig.SubIDs
local datas = Q77304ClientConfig.Datas
local npcs = Q77304ClientConfig.Npcs
local points = Q77304ClientConfig.Points

function Q7730410Trigger:OnPostDataPrepare()
    print("Q7730410Trigger - OnPostDataPrepare")
    this = self
end

function Q7730410Trigger:OnPostComponentPrepare()
    print("Q7730410Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77304)
end

function Q7730410Trigger:TriggerIn()
    print("Q7730410Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7730410)
    this:DestroySelf()
end

function Q7730410Trigger:PreTriggerIn()
    print("Q7730410Trigger - PreTriggerIn")
end

function Q7730410Trigger:LightUpTriggerIn()
    print("Q7730410Trigger - LightUpTriggerIn")
end

function Q7730410Trigger:TriggerOut()
    print("Q7730410Trigger - TriggerOut")
end

return Q7730410Trigger
