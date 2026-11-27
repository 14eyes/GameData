require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009528Trigger = class("Q7009528Trigger", GadgetActorProxy)
Q7009528Trigger.defaultAlias = "Q7009528Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009528Trigger:OnPostDataPrepare()
    print("Q7009528Trigger - OnPostDataPrepare")
    this = self
end

function Q7009528Trigger:OnPostComponentPrepare()
    print("Q7009528Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(2, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009528Trigger:TriggerIn()
    print("Q7009528Trigger - TriggerIn")
    actorMgr:GetActor("70095"):QuestNarratorTask(datas.NarratorWithId_7009528, nil)
    this:DestroySelf()
end

function Q7009528Trigger:PreTriggerIn()
    print("Q7009528Trigger - PreTriggerIn")
end

function Q7009528Trigger:LightUpTriggerIn()
    print("Q7009528Trigger - LightUpTriggerIn")
end

function Q7009528Trigger:TriggerOut()
    print("Q7009528Trigger - TriggerOut")
end

return Q7009528Trigger
