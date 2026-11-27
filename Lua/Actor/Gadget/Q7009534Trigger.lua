require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009534Trigger = class("Q7009534Trigger", GadgetActorProxy)
Q7009534Trigger.defaultAlias = "Q7009534Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009534Trigger:OnPostDataPrepare()
    print("Q7009534Trigger - OnPostDataPrepare")
    this = self
end

function Q7009534Trigger:OnPostComponentPrepare()
    print("Q7009534Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(1, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009534Trigger:TriggerIn()
    print("Q7009534Trigger - TriggerIn")
    this:DestroySelf()
    actorMgr:GetActor("70095"):QuestNarratorTask(datas.NarratorWithId_7009534, nil)
end

function Q7009534Trigger:PreTriggerIn()
    print("Q7009534Trigger - PreTriggerIn")
end

function Q7009534Trigger:LightUpTriggerIn()
    print("Q7009534Trigger - LightUpTriggerIn")
end

function Q7009534Trigger:TriggerOut()
    print("Q7009534Trigger - TriggerOut")
end

return Q7009534Trigger
