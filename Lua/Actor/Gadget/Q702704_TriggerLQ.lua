require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702704_TriggerLQ = class("Q702704_TriggerLQ", GadgetActorProxy)
Q702704_TriggerLQ.defaultAlias = "Q702704_TriggerLQ"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702704_TriggerLQ:OnPostDataPrepare()
    print("Q702704_TriggerLQ - OnPostDataPrepare")
    this = self
end

function Q702704_TriggerLQ:OnPostComponentPrepare()
    print("Q702704_TriggerLQ - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702704_TriggerLQ:TriggerIn()
    print("Q702704_TriggerLQ - TriggerIn")
    actorMgr:GetActor("7027"):RequestInteraction(npcs.Npc1073.alias, "", true)
    this:DestroySelf()
end

function Q702704_TriggerLQ:PreTriggerIn()
    print("Q702704_TriggerLQ - PreTriggerIn")
end

function Q702704_TriggerLQ:LightUpTriggerIn()
    print("Q702704_TriggerLQ - LightUpTriggerIn")
end

function Q702704_TriggerLQ:TriggerOut()
    print("Q702704_TriggerLQ - TriggerOut")
end

return Q702704_TriggerLQ
