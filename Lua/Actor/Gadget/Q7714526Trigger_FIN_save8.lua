require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714526Trigger_FIN_save8 = class("Q7714526Trigger_FIN_save8", GadgetActorProxy)
Q7714526Trigger_FIN_save8.defaultAlias = "Q7714526Trigger_FIN_save8"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714526Trigger_FIN_save8:OnPostDataPrepare()
    print("Q7714526Trigger_FIN_save8 - OnPostDataPrepare")
    this = self
end

function Q7714526Trigger_FIN_save8:OnPostComponentPrepare()
    print("Q7714526Trigger_FIN_save8 - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714526Trigger_FIN_save8:TriggerIn()
    print("Q7714526Trigger_FIN_save8 - TriggerIn")
    local finishQuestWithParam = actorUtils.FinishQuestWithParam
    local tbl = {}
    local flag = false
    tbl[1] = false
    tbl[2] = flag
    local v = {}
    local n = 7714504
    v[1] = 7714526
    v[2] = n
    finishQuestWithParam(tbl, v)
    this:DestroySelf()
end

function Q7714526Trigger_FIN_save8:PreTriggerIn()
    print("Q7714526Trigger_FIN_save8 - PreTriggerIn")
end

function Q7714526Trigger_FIN_save8:LightUpTriggerIn()
    print("Q7714526Trigger_FIN_save8 - LightUpTriggerIn")
end

function Q7714526Trigger_FIN_save8:TriggerOut()
    print("Q7714526Trigger_FIN_save8 - TriggerOut")
end

return Q7714526Trigger_FIN_save8
