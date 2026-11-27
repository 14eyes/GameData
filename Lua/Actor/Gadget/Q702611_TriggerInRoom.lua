require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702611_TriggerInRoom = class("Q702611_TriggerInRoom", GadgetActorProxy)
Q702611_TriggerInRoom.defaultAlias = "Q702611_TriggerInRoom"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702611_TriggerInRoom:OnPostDataPrepare()
    print("Q702611_TriggerInRoom - OnPostDataPrepare")
    this = self
end

function Q702611_TriggerInRoom:OnPostComponentPrepare()
    print("Q702611_TriggerInRoom - OnPostComponentPrepare")
    this:AddComponentTrigger(30, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702611_TriggerInRoom:TriggerIn()
    print("Q702611_TriggerInRoom - TriggerIn")
    actorMgr:GetActor("7026"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374002, dungeonId = 1359, questId = 702611, questPointCfgId = 1}, datas.__EmbedClientConfig_28, nil, nil)
    this:DestroySelf()
end

function Q702611_TriggerInRoom:PreTriggerIn()
    print("Q702611_TriggerInRoom - PreTriggerIn")
end

function Q702611_TriggerInRoom:LightUpTriggerIn()
    print("Q702611_TriggerInRoom - LightUpTriggerIn")
end

function Q702611_TriggerInRoom:TriggerOut()
    print("Q702611_TriggerInRoom - TriggerOut")
end

return Q702611_TriggerInRoom
