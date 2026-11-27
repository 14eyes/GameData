require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702308_TriggerInRoom = class("Q702308_TriggerInRoom", GadgetActorProxy)
Q702308_TriggerInRoom.defaultAlias = "Q702308_TriggerInRoom"
local Q7023ClientConfig = require("Quest/Client/Q7023ClientConfig")

local this
local subIDs = Q7023ClientConfig.SubIDs
local datas = Q7023ClientConfig.Datas
local npcs = Q7023ClientConfig.Npcs
local points = Q7023ClientConfig.Points

function Q702308_TriggerInRoom:OnPostDataPrepare()
    print("Q702308_TriggerInRoom - OnPostDataPrepare")
    this = self
end

function Q702308_TriggerInRoom:OnPostComponentPrepare()
    print("Q702308_TriggerInRoom - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7023)
end

function Q702308_TriggerInRoom:TriggerIn()
    print("Q702308_TriggerInRoom - TriggerIn")
    actorMgr:GetActor("7023"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374052, dungeonId = 1346, questId = 702308, questPointCfgId = 1}, datas.__EmbedClientConfig_22, nil, nil)
end

function Q702308_TriggerInRoom:PreTriggerIn()
    print("Q702308_TriggerInRoom - PreTriggerIn")
end

function Q702308_TriggerInRoom:LightUpTriggerIn()
    print("Q702308_TriggerInRoom - LightUpTriggerIn")
end

function Q702308_TriggerInRoom:TriggerOut()
    print("Q702308_TriggerInRoom - TriggerOut")
end

return Q702308_TriggerInRoom
