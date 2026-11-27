require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714518Trigger_FIN = class("Q7714518Trigger_FIN", GadgetActorProxy)
Q7714518Trigger_FIN.defaultAlias = "Q7714518Trigger_FIN"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714518Trigger_FIN:OnPostDataPrepare()
    print("Q7714518Trigger_FIN - OnPostDataPrepare")
    this = self
end

function Q7714518Trigger_FIN:OnPostComponentPrepare()
    print("Q7714518Trigger_FIN - OnPostComponentPrepare")
    this:AddCylinderShapeTrigger(35, 80, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714518Trigger_FIN:TriggerIn()
    print("Q7714518Trigger_FIN - TriggerIn")
    local finishQuestWithParam = actorUtils.FinishQuestWithParam
    local tbl = {}
    local flag = false
    tbl[1] = false
    tbl[2] = flag
    local v = {}
    local n = 7714525
    v[1] = 7714518
    v[2] = n
    finishQuestWithParam(tbl, v)
    this:DestroySelf()
end

function Q7714518Trigger_FIN:PreTriggerIn()
    print("Q7714518Trigger_FIN - PreTriggerIn")
end

function Q7714518Trigger_FIN:LightUpTriggerIn()
    print("Q7714518Trigger_FIN - LightUpTriggerIn")
end

function Q7714518Trigger_FIN:TriggerOut()
    print("Q7714518Trigger_FIN - TriggerOut")
end

return Q7714518Trigger_FIN
