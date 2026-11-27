require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702604_TriggerIn = class("Q702604_TriggerIn", GadgetActorProxy)
Q702604_TriggerIn.defaultAlias = "Q702604_TriggerIn"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702604_TriggerIn:OnPostDataPrepare()
    print("Q702604_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702604_TriggerIn:OnPostComponentPrepare()
    print("Q702604_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702604_TriggerIn:TriggerIn()
    print("Q702604_TriggerIn - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {702604})
    this:DestroySelf()
end

function Q702604_TriggerIn:PreTriggerIn()
    print("Q702604_TriggerIn - PreTriggerIn")
end

function Q702604_TriggerIn:LightUpTriggerIn()
    print("Q702604_TriggerIn - LightUpTriggerIn")
end

function Q702604_TriggerIn:TriggerOut()
    print("Q702604_TriggerIn - TriggerOut")
end

return Q702604_TriggerIn
