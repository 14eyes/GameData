require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009514Trigger = class("Q7009514Trigger", GadgetActorProxy)
Q7009514Trigger.defaultAlias = "Q7009514Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009514Trigger:OnPostDataPrepare()
    print("Q7009514Trigger - OnPostDataPrepare")
    this = self
end

function Q7009514Trigger:OnPostComponentPrepare()
    print("Q7009514Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(11.882554, 25.404858, 25.919151, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009514Trigger:TriggerIn()
    print("Q7009514Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7009514)
    this:DestroySelf()
end

function Q7009514Trigger:PreTriggerIn()
    print("Q7009514Trigger - PreTriggerIn")
end

function Q7009514Trigger:LightUpTriggerIn()
    print("Q7009514Trigger - LightUpTriggerIn")
end

function Q7009514Trigger:TriggerOut()
    print("Q7009514Trigger - TriggerOut")
end

return Q7009514Trigger
