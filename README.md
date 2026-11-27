# Game data

| | Files |
|-|-|
| BinOutput | 176,142 (incl. 2,556 in `_meta`, 204 in `_unknown`) |
| ExcelBinOutput | 2,044 |
| Lua | 31,000 |

## Notes
- Only files that exist and parse in live: nothing is carried over from older versions.
- Values are never dropped for being default; floats are doubles.
- AbilityGroup, QuestExcelConfigData and DialogExcelConfigData are parsed correctly.
- Lua is decompiled and prettified.
- No TextMap yet.
- `DialogExcelConfigData` and `TalkExcelConfigData` are split into `_0`/`_1` parts (GitHub's 100 MB limit).

### Unknown files
- `BinOutput/_meta/<category>`: path unknown but the category is known, so these are almost certainly parsed correctly.
- `BinOutput/_unknown/<root>`: path and category unknown; mostly parsed correctly.

## New folders

- **BinOutput:** AbilityTimeTrack, AbyssPurify, AbyssWarRegion, ActivityAutoChessData, ActivityDigV2, ActivityMapMarkValidArea, ActivityMusicParty, ActivityMusicPartyV2, ActivityShortVideo, ActivityTowerDefenseData, ActivityTpsDefenseData, AnimatorLayerSetupData, AvatarMastery, Beyond, BeyondAvatarDisturber, BeyondHallDummy, BeyondHallFacility, BlackScreenTPL, BomberDodoco, BomberV3, BulletDistributionTemplate, CinePlay, CustomSkill, CutsceneEvent, DanicaDinner, DataSnake, DrugCollect, EffectIDData, EffectPath, Firmament, FirmamentDeform, ForgeOreInfo, GadgetMark, GalleryPreload, GalleryTheme, JoypadForbid, LevelPaimonEnableSetting, LevelSetting, LocalSpecialty, MapAction, MarkOfLife, MusicGameBook, NeferChess, QuestClueDecryption, QuestPlayMap, QuestSpecHint, QuickTimeCombat, ShaderConvert, ShortDialog, SoundBankMediaRef, TalkLinkBehavior, TicTacToe, ToonPerspective, TrafficGroupData, UGCBrick, UGCGadgetState, UGCGadgetTrigger, UGCMonsterGroupTrigger, UGCMonsterWaveTrigger, UGCSuite
- **AnimatorConfig:** NPC_Monster_Controller, NPC_Others_Controller
- **Audio:** Area3DAmbience/Area3DAmbienceDynamic, Beyond, GME, Maglev, Mono, MusicSegmentActs, Preload
- **AutoGen:** LSOConfig, LSOGroupedConfig, UgcHallGadget
- **Avatar:** Beyond
- **Camera:** ConfigCameraFramingParamData
- **CharacterMiscs:** AimOffset, GrapplingHookMove, LevelCurveMoveAvatar
- **Guide:** Dive, UGC
- **InterAction:** Activity/ThemeParkSim, and 117 QuestDialogue folders (WQ 84, AQ 10, Anecdote 8, EQ 5, HomeWorld 5, RoleCombat 2, COOP 1, GCG 1, Q303 1)
- **LevelDesign:** Curves, CustomGadgetVolumes, RegionalPlay/AsyncGadget, RegionalPlay/BlockIceCreature, SimplePolygons/MpForbiddenAreas, TPSCovers
- **MultilayerMapRegion:** Hesperides
- **Scene:** SceneBrokenIceTile, SceneNpcVision, SceneProp, SceneVar
- **Talent:** EquipTalents/TPSWeaponTalents
- **Talk:** Furniture, Scenery, SceneryGroup

## New excels
`<Name>ExcelConfigDataPrimaryIndex` for BydMaterial, CusmtomGadgetConfigId, CusmtomGadgetSlot, CustomGadgetRoot, CustomGadgetTab, Dungeon, DynamicBookDetails, Gadget, InferenceConclusion, InferencePage, InferenceWord, MagicStorybookDialog, Material, Npc, ProudSkill, QuestCheckBonus, QuestCheck, Reliquary, Reward.

## Not parsed

**6 BinOutput files** have no reader found in the client: `Widget/ConfigWidget`, `ResourceCollection/ConfigResourceCollection`, `SGVRegister/ConfigSGVRegister`, `WhiteList/ConfigWhiteList`, `HomeworldFurnitureLight`, `UGCLevelRecommend`.

**85 excels** ship in game files but the client has no reader found for them. Other excels missing here are not shipped.

<details>
<summary>List of the 85</summary>
ActivityAdventurerStatueWatcherTypeConfigData
ActivityAutoTimeStopMonsterExcelConfigData
ActivityBubbleDramaBladeOverallExcelConfigData
ActivityCatcafeCatExcelConfigData
ActivityGCGPVPABCEnemyExcelConfigData
ActivityGCGPVPABCRoundExcelConfigData
AlchemySimPropFactorExcelConfigData
AquariumDivingDangerExcelConfigData
AquariumDivingDropExcelConfigData
AquariumDivingDropExtraExcelConfigData
AquariumDivingGetHitExcelConfigData
AquariumDivingMonsterExcelConfigData
AquariumSellUpGoodsExcelConfigData
AutoChessTutorialData
AvatarExtraPropExcelConfigData
BeyondActivityCondExcelConfigData
BeyondActivityLevelSetExcelConfigData
BeyondActivityWelfareOverallExcelConfigData
BeyondCompAffixExcelConfigData
BeyondCompUsabilityExcelConfigData
BeyondGlobalExcelConfigData
BeyondMatchingPunishExcelConfigData
BeyondMPActionCheckExcelConfigData
BlossomOpenExcelConfigData
BrickBreakerLimitChallengeExcelConfigData
BrickBreakerWorldLevelExcelConfigData
BydMaterialChangeExcelConfigData
DeathRegionLevelExcelConfigData
DungeonExcelConfigDataSceneIndex
DungeonRosterConfigData
EnvAnimalGatherOverloadExcelConfigData
EnvAnimalWeightExcelConfigData
ForgeRandomExcelConfigData
GamblingChessPosExcelConfigData
GatherBundleExcelConfigData
GCGMatchExcelConfigData
GCGSceneDistributionExcelConfigData
GCGWeekRefreshExcelConfigData
HomeWorldServerGadgetExcelConfigData
LanV3ShadowCameraExcelConfigData
LanV3ShadowExcelConfigData
LanV3ShadowLevelExcelConfigData
LevelTagGroupsExcelConfigData
MatchNewRuleExcelConfigData
MatchNewRuleSpecifiedExcelConfigData
MaterialAdditionalKeysExcelConfigData
MichiaeOfferingDataExcelConfigData
MonsterChessTargetExcelConfigData
MonsterChessTurnRuleExcelConfigData
MonsterChessV2SkillExcelConfigData
MonsterRelationshipExcelConfigData
MonsterRelOverloadExcelConfigData
MoonFatigueLevelExcelConfigData
MultistageExcelConfigData
OfferingRandomRewardExcelConfigData
OraionokamiDescExcelConfigData
ProductAppleGiftCardDetailConfigData
ProductGoogleGiftCardDetailConfigData
ProductPS4PackageDetailConfigData
ProductPsnCompensationDetailConfigData
ProudSkillExcelConfigDataIndexGroupId
ProudSkillExcelConfigDataIndexGroupIdAndLevel
PS4DLCExcelConfigData
PS4GroupExcelConfigData
PS5GroupExcelConfigData
PSActivitiesActivityConfigData
PSActivitiesSubTaskConfigData
PSActivitiesTaskConfigData
PuzzleFighterPreloadBlockExcelConfigData
QuestAbyssWarMistExcelConfigData
QuestChoicesExcelConfigData
QuestSummarizationTextExcelConfigData
RaffleTicketMarkExcelConfigData
RandTaskRewardConfigData
RefreshPolicyExcelConfigData
SnezhnayaTrainSGVExcelConfigData
SnezhnayaTrainTrackGraphExcelConfigData
TowerDefenseArtifactGroupExcelConfigData
TpsCombatExcelConfigData
TransPointRewardConfigData
VineManRunOverallExcelConfigData
WeatherTemplateExcelConfigData
WidgetActiveExcelConfigData
WorldAreaLevelupConfigData
WorldWatcherCondConfigData
</details>

**23 unknown files** that no found reader can read, by their asset-index neighbours. 20 sit between excels, so they are most likely more reader-less Excels.

<details>
<summary>List of the 23</summary>

| Hash | Previous | Next |
|-|-|-|
| 1106553538968314970 | LevelDesign/RegionalPlay/DeathZone/GamePlayDeathZoneConfig | LevelDesign/Routes/scene1_0_0_routes |
| 12084900476852081385 | LevelDesign/RegionalPlay/DeathZone/GamePlayDeathZoneConfig | LevelDesign/Routes/scene1_0_0_routes |
| 18149365982751639929 | Beyond/Editor/Timeline/NoteTemplates/Templates | Beyond/MonsterDefinedState/ConfigDefinedState_Beyd_Animal_Bird_Medium_Swan_01 |
| 11827258415327939101 | | Excel: AbilityOverrideExcelConfigData |
| 9679430880602698565 | Excel: AlchemySimRewardExcelConfigData | Excel: AlchemySimSellingExcelConfigData |
| 16150180900195023176 | Excel: AnecdoteExtraExcelConfigData | Excel: AnecdoteSLTActivityExcelConfigData |
| 12810657109414549258 | Excel: BartenderTaskOrderExcelConfigData | Excel: BattlePassLevelExcelConfigData |
| 18133497939345575968 | Excel: BeyondEffectTagExcelConfigData | Excel: BeyondEmojiExcelConfigData |
| 10536699783068239412 | Excel: BeyondFetterLevelExcelConfigData | Excel: BeyondGachaBaseExcelConfigData |
| 14186214566221663998 | Excel: BeyondFetterLevelExcelConfigData | Excel: BeyondGachaBaseExcelConfigData |
| 4825424419975442690 | Excel: BeyondLevelWatcherExcelConfigData | Excel: BeyondMatchingPunishExcelConfigData |
| 909745092656868331 | Excel: BeyondMatchingPunishExcelConfigData | Excel: BeyondMonsterBaseExcelConfigData |
| 12023880624651808913 | Excel: BeyondSocialLevelExcelConfigData | Excel: BeyondTransferEffectExcelConfigData |
| 12127870732655167346 | Excel: GCGAbcAccelerateExcelConfigData | Excel: GCGArenaIconExcelConfigData |
| 15673377187295123837 | Excel: LilouparDataData | Excel: LimitRegionExcelConfigData |
| 16786687206630136823 | Excel: MonsterAffixExcelConfigData | Excel: MonsterChessArtifactExcelConfigData |
| 13088576088431529844 | Excel: MonsterChessV2TagExcelConfigData | Excel: MonsterCurveExcelConfigData |
| 4318116067059236637 | Excel: NickRoomExcelConfigData | Excel: NightCrowArgumentExcelConfigData |
| 17082360204742913995 | Excel: ProductPsnCompensationDetailConfigData | Excel: ProfileFrameExcelConfigData |
| 9443513822800780222 | Excel: ProductPsnCompensationDetailConfigData | Excel: ProfileFrameExcelConfigData |
| 12299534604162148266 | Excel: PS5GroupExcelConfigData | Excel: PSActivitiesActivityConfigData |
| 7808504307699682588 | Excel: SeaStringEffectConfigData | Excel: ServerMessageExcelConfigData |
| 13256527909215150922 | Excel: TimeStopPhotoSettingExcelConfigData | Excel: TowerBuffExcelConfigData |

</details>
