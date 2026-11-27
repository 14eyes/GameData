require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702704_TriggerXM = class("Q702704_TriggerXM", GadgetActorProxy)
Q702704_TriggerXM.defaultAlias = "Q702704_TriggerXM"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702704_TriggerXM:OnPostDataPrepare()
    print("Q702704_TriggerXM - OnPostDataPrepare")
    this = self
end

function Q702704_TriggerXM:OnPostComponentPrepare()
    print("Q702704_TriggerXM - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702704_TriggerXM:TriggerIn()
    print("Q702704_TriggerXM - TriggerIn")
    actorMgr:GetActor("7027"):RequestInteraction(npcs.Npc1088.alias, "", true)
    this:DestroySelf()
end

function Q702704_TriggerXM:PreTriggerIn()
    print("Q702704_TriggerXM - PreTriggerIn")
end

function Q702704_TriggerXM:LightUpTriggerIn()
    print("Q702704_TriggerXM - LightUpTriggerIn")
end

function Q702704_TriggerXM:TriggerOut()
    print("Q702704_TriggerXM - TriggerOut")
end

return Q702704_TriggerXM
