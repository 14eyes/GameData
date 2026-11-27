require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702904_TriggerInTeleport = class("Q702904_TriggerInTeleport", GadgetActorProxy)
Q702904_TriggerInTeleport.defaultAlias = "Q702904_TriggerInTeleport"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702904_TriggerInTeleport:OnPostDataPrepare()
    print("Q702904_TriggerInTeleport - OnPostDataPrepare")
    this = self
end

function Q702904_TriggerInTeleport:OnPostComponentPrepare()
    print("Q702904_TriggerInTeleport - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(300, 200, 200, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702904_TriggerInTeleport:TriggerIn()
    print("Q702904_TriggerInTeleport - TriggerIn")
    actorMgr:GetActor("7029"):TransmitPlayerWithQuestIdByData(702904, 1, datas.TransmitData_Q702904, nil, nil, nil)
end

function Q702904_TriggerInTeleport:PreTriggerIn()
    print("Q702904_TriggerInTeleport - PreTriggerIn")
end

function Q702904_TriggerInTeleport:LightUpTriggerIn()
    print("Q702904_TriggerInTeleport - LightUpTriggerIn")
end

function Q702904_TriggerInTeleport:TriggerOut()
    print("Q702904_TriggerInTeleport - TriggerOut")
end

return Q702904_TriggerInTeleport
