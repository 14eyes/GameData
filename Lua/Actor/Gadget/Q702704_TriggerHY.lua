require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702704_TriggerHY = class("Q702704_TriggerHY", GadgetActorProxy)
Q702704_TriggerHY.defaultAlias = "Q702704_TriggerHY"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702704_TriggerHY:OnPostDataPrepare()
    print("Q702704_TriggerHY - OnPostDataPrepare")
    this = self
end

function Q702704_TriggerHY:OnPostComponentPrepare()
    print("Q702704_TriggerHY - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702704_TriggerHY:TriggerIn()
    print("Q702704_TriggerHY - TriggerIn")
    actorMgr:GetActor("7027"):RequestInteraction(npcs.Npc1092.alias, "", true)
    this:DestroySelf()
end

function Q702704_TriggerHY:PreTriggerIn()
    print("Q702704_TriggerHY - PreTriggerIn")
end

function Q702704_TriggerHY:LightUpTriggerIn()
    print("Q702704_TriggerHY - LightUpTriggerIn")
end

function Q702704_TriggerHY:TriggerOut()
    print("Q702704_TriggerHY - TriggerOut")
end

return Q702704_TriggerHY
