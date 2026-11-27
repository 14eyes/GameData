require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702616_TriggerIn01 = class("Q702616_TriggerIn01", GadgetActorProxy)
Q702616_TriggerIn01.defaultAlias = "Q702616_TriggerIn01"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702616_TriggerIn01:OnPostDataPrepare()
    print("Q702616_TriggerIn01 - OnPostDataPrepare")
    this = self
end

function Q702616_TriggerIn01:OnPostComponentPrepare()
    print("Q702616_TriggerIn01 - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702616_TriggerIn01:TriggerIn()
    print("Q702616_TriggerIn01 - TriggerIn")
    actorMgr:GetActor("7026"):TransmitPlayerWithQuestIdByData(702616, 1, datas.TransmitData_Q702616, nil, nil, nil)
    this:DestroySelf()
end

function Q702616_TriggerIn01:PreTriggerIn()
    print("Q702616_TriggerIn01 - PreTriggerIn")
end

function Q702616_TriggerIn01:LightUpTriggerIn()
    print("Q702616_TriggerIn01 - LightUpTriggerIn")
end

function Q702616_TriggerIn01:TriggerOut()
    print("Q702616_TriggerIn01 - TriggerOut")
end

return Q702616_TriggerIn01
