require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702317_TriggerOutRoom = class("Q702317_TriggerOutRoom", GadgetActorProxy)
Q702317_TriggerOutRoom.defaultAlias = "Q702317_TriggerOutRoom"
local Q7023ClientConfig = require("Quest/Client/Q7023ClientConfig")

local this
local subIDs = Q7023ClientConfig.SubIDs
local datas = Q7023ClientConfig.Datas
local npcs = Q7023ClientConfig.Npcs
local points = Q7023ClientConfig.Points

function Q702317_TriggerOutRoom:OnPostDataPrepare()
    print("Q702317_TriggerOutRoom - OnPostDataPrepare")
    this = self
end

function Q702317_TriggerOutRoom:OnPostComponentPrepare()
    print("Q702317_TriggerOutRoom - OnPostComponentPrepare")
    this:AddComponentTrigger(200, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7023)
end

function Q702317_TriggerOutRoom:TriggerIn()
    print("Q702317_TriggerOutRoom - TriggerIn")
    actorMgr:GetActor("7023"):PlayerEnterDungeonByData({entrySceneId = 20376, pointId = 1, dungeonId = 1345, questId = 702317, questPointCfgId = 1}, datas.__EmbedClientConfig_24, nil, nil)
end

function Q702317_TriggerOutRoom:PreTriggerIn()
    print("Q702317_TriggerOutRoom - PreTriggerIn")
end

function Q702317_TriggerOutRoom:LightUpTriggerIn()
    print("Q702317_TriggerOutRoom - LightUpTriggerIn")
end

function Q702317_TriggerOutRoom:TriggerOut()
    print("Q702317_TriggerOutRoom - TriggerOut")
end

return Q702317_TriggerOutRoom
