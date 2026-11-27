require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702704_TriggerWL = class("Q702704_TriggerWL", GadgetActorProxy)
Q702704_TriggerWL.defaultAlias = "Q702704_TriggerWL"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702704_TriggerWL:OnPostDataPrepare()
    print("Q702704_TriggerWL - OnPostDataPrepare")
    this = self
end

function Q702704_TriggerWL:OnPostComponentPrepare()
    print("Q702704_TriggerWL - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702704_TriggerWL:TriggerIn()
    print("Q702704_TriggerWL - TriggerIn")
    actorMgr:GetActor("7027"):RequestInteraction(npcs.Npc1098.alias, "", true)
    this:DestroySelf()
end

function Q702704_TriggerWL:PreTriggerIn()
    print("Q702704_TriggerWL - PreTriggerIn")
end

function Q702704_TriggerWL:LightUpTriggerIn()
    print("Q702704_TriggerWL - LightUpTriggerIn")
end

function Q702704_TriggerWL:TriggerOut()
    print("Q702704_TriggerWL - TriggerOut")
end

return Q702704_TriggerWL
