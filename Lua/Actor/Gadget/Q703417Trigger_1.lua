require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703417Trigger_1 = class("Q703417Trigger_1", GadgetActorProxy)
Q703417Trigger_1.defaultAlias = "Q703417Trigger_1"
local Q7034ClientConfig = require("Quest/Client/Q7034ClientConfig")

local this
local subIDs = Q7034ClientConfig.SubIDs
local datas = Q7034ClientConfig.Datas
local npcs = Q7034ClientConfig.Npcs
local points = Q7034ClientConfig.Points

function Q703417Trigger_1:OnPostDataPrepare()
    print("Q703417Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q703417Trigger_1:OnPostComponentPrepare()
    print("Q703417Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7034)
end

function Q703417Trigger_1:TriggerIn()
    print("Q703417Trigger_1 - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703417})
    this:DestroySelf()
end

function Q703417Trigger_1:PreTriggerIn()
    print("Q703417Trigger_1 - PreTriggerIn")
end

function Q703417Trigger_1:LightUpTriggerIn()
    print("Q703417Trigger_1 - LightUpTriggerIn")
end

function Q703417Trigger_1:TriggerOut()
    print("Q703417Trigger_1 - TriggerOut")
end

return Q703417Trigger_1
