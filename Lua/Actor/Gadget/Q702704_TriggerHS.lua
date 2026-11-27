require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702704_TriggerHS = class("Q702704_TriggerHS", GadgetActorProxy)
Q702704_TriggerHS.defaultAlias = "Q702704_TriggerHS"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702704_TriggerHS:OnPostDataPrepare()
    print("Q702704_TriggerHS - OnPostDataPrepare")
    this = self
end

function Q702704_TriggerHS:OnPostComponentPrepare()
    print("Q702704_TriggerHS - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702704_TriggerHS:TriggerIn()
    print("Q702704_TriggerHS - TriggerIn")
    actorMgr:GetActor("7027"):RequestInteraction(npcs.Npc6092.alias, "", true)
    this:DestroySelf()
end

function Q702704_TriggerHS:PreTriggerIn()
    print("Q702704_TriggerHS - PreTriggerIn")
end

function Q702704_TriggerHS:LightUpTriggerIn()
    print("Q702704_TriggerHS - LightUpTriggerIn")
end

function Q702704_TriggerHS:TriggerOut()
    print("Q702704_TriggerHS - TriggerOut")
end

return Q702704_TriggerHS
