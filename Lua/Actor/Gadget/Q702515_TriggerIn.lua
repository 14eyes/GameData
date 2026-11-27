require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702515_TriggerIn = class("Q702515_TriggerIn", GadgetActorProxy)
Q702515_TriggerIn.defaultAlias = "Q702515_TriggerIn"
local Q7025ClientConfig = require("Quest/Client/Q7025ClientConfig")

local this
local subIDs = Q7025ClientConfig.SubIDs
local datas = Q7025ClientConfig.Datas
local npcs = Q7025ClientConfig.Npcs
local points = Q7025ClientConfig.Points

function Q702515_TriggerIn:OnPostDataPrepare()
    print("Q702515_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702515_TriggerIn:OnPostComponentPrepare()
    print("Q702515_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7025)
end

function Q702515_TriggerIn:TriggerIn()
    print("Q702515_TriggerIn - TriggerIn")
    actorMgr:GetActor("7025"):ShowBlackScreen(0, 3, 0.5, function(arg1)
        actorMgr:GetActor("7025"):TransmitPlayerWithQuestIdByData(702515, 1, datas.TransmitData_Q702515, nil, nil, nil)
        this:DestroySelf()
    end, nil, nil, "", false, true)
end

function Q702515_TriggerIn:PreTriggerIn()
    print("Q702515_TriggerIn - PreTriggerIn")
end

function Q702515_TriggerIn:LightUpTriggerIn()
    print("Q702515_TriggerIn - LightUpTriggerIn")
end

function Q702515_TriggerIn:TriggerOut()
    print("Q702515_TriggerIn - TriggerOut")
end

return Q702515_TriggerIn
