require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702704_TriggerYM = class("Q702704_TriggerYM", GadgetActorProxy)
Q702704_TriggerYM.defaultAlias = "Q702704_TriggerYM"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702704_TriggerYM:OnPostDataPrepare()
    print("Q702704_TriggerYM - OnPostDataPrepare")
    this = self
end

function Q702704_TriggerYM:OnPostComponentPrepare()
    print("Q702704_TriggerYM - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702704_TriggerYM:TriggerIn()
    print("Q702704_TriggerYM - TriggerIn")
    actorMgr:GetActor("7027"):RequestInteraction(npcs.Npc1096.alias, "", true)
    this:DestroySelf()
end

function Q702704_TriggerYM:PreTriggerIn()
    print("Q702704_TriggerYM - PreTriggerIn")
end

function Q702704_TriggerYM:LightUpTriggerIn()
    print("Q702704_TriggerYM - LightUpTriggerIn")
end

function Q702704_TriggerYM:TriggerOut()
    print("Q702704_TriggerYM - TriggerOut")
end

return Q702704_TriggerYM
