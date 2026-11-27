require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702911_TriggerInAgain = class("Q702911_TriggerInAgain", GadgetActorProxy)
Q702911_TriggerInAgain.defaultAlias = "Q702911_TriggerInAgain"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702911_TriggerInAgain:OnPostDataPrepare()
    print("Q702911_TriggerInAgain - OnPostDataPrepare")
    this = self
end

function Q702911_TriggerInAgain:OnPostComponentPrepare()
    print("Q702911_TriggerInAgain - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702911_TriggerInAgain:TriggerIn()
    print("Q702911_TriggerInAgain - TriggerIn")
    actorMgr:GetActor("7029"):ShowBlackScreenWithDialogText(0.5, 3, 0.5, function(arg1)
        actorMgr:GetActor("7029"):PlayerEnterDungeonByData({entrySceneId = 20374, pointId = 20374004, dungeonId = 1355, questId = 702911, questPointCfgId = 1}, datas.__EmbedClientConfig_41, nil, nil)
        this:DestroySelf()
    end, nil, nil, 0, true, true)
end

function Q702911_TriggerInAgain:PreTriggerIn()
    print("Q702911_TriggerInAgain - PreTriggerIn")
end

function Q702911_TriggerInAgain:LightUpTriggerIn()
    print("Q702911_TriggerInAgain - LightUpTriggerIn")
end

function Q702911_TriggerInAgain:TriggerOut()
    print("Q702911_TriggerInAgain - TriggerOut")
end

return Q702911_TriggerInAgain
