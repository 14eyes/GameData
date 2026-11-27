require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702321_TriggerIn = class("Q702321_TriggerIn", GadgetActorProxy)
Q702321_TriggerIn.defaultAlias = "Q702321_TriggerIn"
local Q7023ClientConfig = require("Quest/Client/Q7023ClientConfig")

local this
local subIDs = Q7023ClientConfig.SubIDs
local datas = Q7023ClientConfig.Datas
local npcs = Q7023ClientConfig.Npcs
local points = Q7023ClientConfig.Points

function Q702321_TriggerIn:OnPostDataPrepare()
    print("Q702321_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702321_TriggerIn:OnPostComponentPrepare()
    print("Q702321_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7023)
end

function Q702321_TriggerIn:TriggerIn()
    print("Q702321_TriggerIn - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {702321})
    this:DestroySelf()
end

function Q702321_TriggerIn:PreTriggerIn()
    print("Q702321_TriggerIn - PreTriggerIn")
end

function Q702321_TriggerIn:LightUpTriggerIn()
    print("Q702321_TriggerIn - LightUpTriggerIn")
end

function Q702321_TriggerIn:TriggerOut()
    print("Q702321_TriggerIn - TriggerOut")
end

return Q702321_TriggerIn
