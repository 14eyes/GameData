require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702911_TriggerInTalk = class("Q702911_TriggerInTalk", GadgetActorProxy)
Q702911_TriggerInTalk.defaultAlias = "Q702911_TriggerInTalk"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702911_TriggerInTalk:OnPostDataPrepare()
    print("Q702911_TriggerInTalk - OnPostDataPrepare")
    this = self
end

function Q702911_TriggerInTalk:OnPostComponentPrepare()
    print("Q702911_TriggerInTalk - OnPostComponentPrepare")
    this:AddComponentTrigger(80, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702911_TriggerInTalk:TriggerIn()
    print("Q702911_TriggerInTalk - TriggerIn")
    this:DestroySelf()
end

function Q702911_TriggerInTalk:PreTriggerIn()
    print("Q702911_TriggerInTalk - PreTriggerIn")
end

function Q702911_TriggerInTalk:LightUpTriggerIn()
    print("Q702911_TriggerInTalk - LightUpTriggerIn")
    actorMgr:GetActor("7029"):CreateQuestNpcById(702911, 17352, 1, false, 0)
    actorMgr:GetActor("7029"):RequestInteraction(npcs.Npc17352.alias, "", true)
end

function Q702911_TriggerInTalk:TriggerOut()
    print("Q702911_TriggerInTalk - TriggerOut")
end

return Q702911_TriggerInTalk
