require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest77282 = class("Quest77282", QuestActorProxy)
Quest77282.defaultAlias = "Quest77282"
local clientData
local this
local mainID
local actorAlias
local datas
local npcs

function Quest77282:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
    datas = clientData.Datas
    npcs = clientData.Npcs
end

function Quest77282:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7728204"] = self.OnSubStart7728204,
        ["7728201"] = self.OnSubStart7728201,
        ["7728202"] = self.OnSubStart7728202,
        ["7728203"] = self.OnSubStart7728203
    }
end

function Quest77282:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7728204"] = self.OnSubFinish7728204,
        ["7728201"] = self.OnSubFinish7728201,
        ["7728202"] = self.OnSubFinish7728202,
        ["7728203"] = self.OnSubFinish7728203
    }
end

function Quest77282:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {["7728202"] = self.OnSubFailed7728202}
end

function Quest77282:Start()
    print("Start")
end

function Quest77282:OnDestroy()
    print("OnDestroy")
end

function Quest77282:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest77282:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest77282:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest77282:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest77282:OnSubStart7728204(arg1)
    print("OnSubStart7728204")
    actorUtils.FinishQuestWithParam({false}, {7728204})
end

function Quest77282:OnSubFinish7728204(arg1)
    print("OnSubFinish7728204")
end

function Quest77282:OnSubStart7728201(arg1)
    print("OnSubStart7728201")
end

function Quest77282:OnSubFinish7728201(arg1)
    print("OnSubFinish7728201")
    this:TransmitPlayerByData(arg1, 1, datas.TransmitData7728201, nil, nil, nil)
end

function Quest77282:OnSubStart7728202(arg1)
    print("OnSubStart7728202")
    this:NotifyTo(npcs.Npc3677.alias, 1, true)
end

function Quest77282:OnSubFinish7728202(arg1)
    print("OnSubFinish7728202")
    this:LightNotifyTo(npcs.Npc3677.alias, 0, true)
end

function Quest77282:OnSubFailed7728202(arg1)
    print("OnSubFailed7728202")
    this:RecycleAllRes()
    this:LightNotifyTo(npcs.Npc3677.alias, 0, true)
end

function Quest77282:OnSubStart7728203(arg1)
    print("OnSubStart7728203")
    actorUtils.FinishQuestWithParam({false}, {7728203})
end

function Quest77282:OnSubFinish7728203(arg1)
    print("OnSubFinish7728203")
end

return Quest77282
