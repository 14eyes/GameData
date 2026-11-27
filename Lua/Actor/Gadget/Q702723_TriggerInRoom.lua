require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702723_TriggerInRoom = class("Q702723_TriggerInRoom", GadgetActorProxy)
Q702723_TriggerInRoom.defaultAlias = "Q702723_TriggerInRoom"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702723_TriggerInRoom:OnPostDataPrepare()
    print("Q702723_TriggerInRoom - OnPostDataPrepare")
    this = self
end

function Q702723_TriggerInRoom:OnPostComponentPrepare()
    print("Q702723_TriggerInRoom - OnPostComponentPrepare")
    this:AddComponentTrigger(80, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702723_TriggerInRoom:TriggerIn()
    print("Q702723_TriggerInRoom - TriggerIn")
    actorMgr:GetActor("7027"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374003, dungeonId = 1360, questId = 702723, questPointCfgId = 2}, datas.__EmbedClientConfig_51, nil, nil)
    this:DestroySelf()
end

function Q702723_TriggerInRoom:PreTriggerIn()
    print("Q702723_TriggerInRoom - PreTriggerIn")
end

function Q702723_TriggerInRoom:LightUpTriggerIn()
    print("Q702723_TriggerInRoom - LightUpTriggerIn")
end

function Q702723_TriggerInRoom:TriggerOut()
    print("Q702723_TriggerInRoom - TriggerOut")
end

return Q702723_TriggerInRoom
