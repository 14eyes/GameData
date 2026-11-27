require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702307_TriggerIn = class("Q702307_TriggerIn", GadgetActorProxy)
Q702307_TriggerIn.defaultAlias = "Q702307_TriggerIn"
local Q7023ClientConfig = require("Quest/Client/Q7023ClientConfig")

local this
local subIDs = Q7023ClientConfig.SubIDs
local datas = Q7023ClientConfig.Datas
local npcs = Q7023ClientConfig.Npcs
local points = Q7023ClientConfig.Points

function Q702307_TriggerIn:OnPostDataPrepare()
    print("Q702307_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702307_TriggerIn:OnPostComponentPrepare()
    print("Q702307_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(200, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7023)
end

function Q702307_TriggerIn:TriggerIn()
    print("Q702307_TriggerIn - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {702307})
    this:DestroySelf()
end

function Q702307_TriggerIn:PreTriggerIn()
    print("Q702307_TriggerIn - PreTriggerIn")
end

function Q702307_TriggerIn:LightUpTriggerIn()
    print("Q702307_TriggerIn - LightUpTriggerIn")
end

function Q702307_TriggerIn:TriggerOut()
    print("Q702307_TriggerIn - TriggerOut")
end

return Q702307_TriggerIn
