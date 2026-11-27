require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702903_TriggerIn = class("Q702903_TriggerIn", GadgetActorProxy)
Q702903_TriggerIn.defaultAlias = "Q702903_TriggerIn"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702903_TriggerIn:OnPostDataPrepare()
    print("Q702903_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702903_TriggerIn:OnPostComponentPrepare()
    print("Q702903_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(12, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702903_TriggerIn:TriggerIn()
    print("Q702903_TriggerIn - TriggerIn")
    actorMgr:GetActor("7029"):RequestInteraction(npcs.Npc17334.alias, "", true)
    this:DestroySelf()
end

function Q702903_TriggerIn:PreTriggerIn()
    print("Q702903_TriggerIn - PreTriggerIn")
end

function Q702903_TriggerIn:LightUpTriggerIn()
    print("Q702903_TriggerIn - LightUpTriggerIn")
end

function Q702903_TriggerIn:TriggerOut()
    print("Q702903_TriggerIn - TriggerOut")
end

return Q702903_TriggerIn
