package Game_fla
{
   import com.adcolony.airadc.*;
   import com.milkmangames.nativeextensions.android.*;
   import com.milkmangames.nativeextensions.android.events.*;
   import flare.basic.*;
   import flare.core.*;
   import flare.flsl.*;
   import flare.loaders.*;
   import flare.materials.*;
   import flare.materials.filters.*;
   import flare.modifiers.*;
   import flare.primitives.*;
   import flare.system.*;
   import flare.utils.*;
   import flash.accessibility.*;
   import flash.desktop.*;
   import flash.display.*;
   import flash.display3D.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filesystem.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.net.drm.*;
   import flash.system.*;
   import flash.text.*;
   import flash.text.ime.*;
   import flash.ui.*;
   import flash.utils.*;
   import wr3d.core.GameContext;
   import wr3d.math.MathUtils;
   import wr3d.combat.IHeavyFurnitureWeaponService;
   import wr3d.math.AngleMath;
   import wr3d.math.StatMath;
   import wr3d.core.ScreenRouter;
   import wr3d.core.DebugLog;
   import wr3d.core.Flare3DForceLink;
   import wr3d.combat.ILimbDamageService;
   import wr3d.ai.IImmuneRepertoireService;
   import wr3d.ai.ISmartAIService;
   import wr3d.physics.IWeightPhysicsService;
   import wr3d.combat.ISignatureFinisherService;

   public dynamic class MainTimeline extends MovieClip
   {

      public var NameBox:TextField;

      public var NameOutline:TextField;

      public var optDevice:int;

      public var optRestore:int;

      public var optLoad:int;

      public var optTV:int;

      public var optRecord:int;

      public var optControl:int;

      public var optGamepad:int;

      public var optMultiplayer:int;

      public var optTextInput:int;

      public var loadedDefaultChars:int;

      public var loadedDefaultRosters:int;

      public var loadedDeviceChars:int;

      public var loadedDeviceRosters:int;

      public var optFlare3D:int;

      public var gamVersion:Number;

      public var gamOldVersion:Number;

      public var gamBootCount:int;

      public var gamMode:int;

      public var gamCard:int;

      public var gamSegment:int;

      public var gamTutorial:int;

      public var gamTutorialProgress:int;

      public var gamWrestler:int;

      public var gamBooker:int;

      public var gamCrossoverOffered:int;

      public var gamPaid:Array;

      public var screen:int;

      public var oldScreen:int;

      public var nextScreen:int;

      public var screenPage:int;

      public var screenAgenda:int;

      public var screenLoaded:int;

      public var screenPaused:int;

      public var optFullscreen:int;

      public var screenWidth:int;

      public var screenHeight:int;

      public var resX:Number;

      public var resY:Number;

      public var screenDeviceWidth:int;

      public var screenDeviceHeight:int;

      public var screenSize:Number;

      public var go:int;

      public var gotim:int;

      public var keytim:int;

      public var leaveTim:int;

      public var flashTim:int;

      public var foc:int;

      public var oldFoc:int;

      public const pi:* = 3.141592653589793;

      public var cyc:int;

      public var v:int;

      public var a:int;

      public var count:int;

      public var n:int;

      public var newbie:int;

      public var temp:int;

      public var randy:Number;

      public var chance:int;

      public var tX:Number;

      public var tY:Number;

      public var tZ:Number;

      public var tA:Number;

      public var centreX:Number;

      public var centreY:Number;

      public var centreZ:Number;

      public var projectX:Number;

      public var projectY:Number;

      public var projectZ:Number;

      public var edgeX:Number;

      public var edgeY:Number;

      public var edgeZ:Number;

      public var northSide:Number;

      public var southSide:Number;

      public var eastSide:Number;

      public var westSide:Number;

      public var outer:Number;

      public var inner:Number;

      public var inside:int;

      public var side:int;

      public var ps5Menu:Object;

      public var ps5Options:Object;

      public var ps5Display:Object;

      public var ps5Shows:Object;

      public var ps5Roster:Object;

      public var ps5CharSelect:Object;

      public var ps5Search:Object;

      public var ps5Editor:Object;

      public var ps5MatchSetup:Object;

      public var ps5Chrome:Object;

      public var offset:Number;

      public var offsetX:Number;

      public var offsetY:Number;

      public var offsetZ:Number;

      public var range:Number;

      public var rangeX:Number;

      public var rangeY:Number;

      public var rangeZ:Number;

      public var angle:Number;

      public var distance:Number;

      public var hi:int;

      public var nearest:int;

      public var farthest:int;

      public var anim:int;

      public var animTim:int;

      public var transition:int;

      public var animA:int;

      public var animB:int;

      public var animC:int;

      public var s:int;

      public var startFrame:int;

      public var intensity:int;

      public var viable:int;

      public var abort:int;

      public var conflict:int;

      public var accel:Number;

      public var factor:Number;

      public var mag:Number;

      public var scaler:Number;

      public var speeder:Number;

      public var speedX:Number;

      public var speedY:Number;

      public var speedZ:Number;

      public var r:Number;

      public var g:Number;

      public var b:Number;

      public var pain:int;

      public var contact:int;

      public var impactX:Number;

      public var impactY:Number;

      public var impactZ:Number;

      public var moving:int;

      public var plat:int;

      public var dir:int;

      public var satisfied:int;

      public var its:int;

      public var w:int;

      public var blocked:int;

      public var ready:int;

      public var level:int;

      public var faller:int;

      public var differ:int;

      public var divider:int;

      public var adder:int;

      public var listX:int;

      public var listY:int;

      public var spacing:int;

      public var min:int;

      public var max:int;

      public var runBlock:int;

      public var excused:int;

      public var tim:int;

      public var delay:int;

      public var confirmer:int;

      public var stringer:String;

      public var namer:String;

      public var prefix:String;

      public var affix:String;

      public var lineA:String;

      public var lineB:String;

      public var url:String;

      public var optLieTim:int;

      public var optCrawlTim:int;

      public var optHealthTim:int;

      public var optLevel:int;

      public var optLength:int;

      public var optOldLength:int;

      public var optMusicVol:int;

      public var optPromos:int;

      public var optEntrances:int;

      public var optTagControl:int;

      public var optReferees:int;

      public var optManagers:int;

      public var optIntruders:int;

      public var optFrameRate:int;

      public var optTraining:int;

      public var optLanguage:int;

      public var optLabels:int;

      public var optMeters:int;

      public var optShadows:int;

      public var optGore:int;

      public var optFX:int;

      public var optLight:int;

      public var optFog:int;

      public var optSmooth:int;

      public var optSigns:int;

      public var optCrowd:int;

      public var optOutline:int;

      public var optText:int;

      public var optButtonSize:int;

      public var optCastLimit:int;

      public var optItemLimit:int;

      public var optRopes:int;

      public var optModels:int;

      public var optExpressions:int;

      public var optQuality:int;

      public var optKeyPrompts:int;

      public var optMenuDiagram:int;

      public var optGameDiagram:int;

      public var gBackground:Bitmap;

      public var gLoading:MovieClip;

      public var gLoader:MovieClip;

      public var gRingLoader:MovieClip;

      public var gLogo:MovieClip;

      public var gScreenMask:Bitmap;

      public var gBlackout:MovieClip;

      public var gSearchIcon:MovieClip;

      public var gSkip:MovieClip;

      public var gTabs:MovieClip;

      public var gCash:MovieClip;

      public var gInfo:MovieClip;

      public var gPurchase:Array;

      public var saveFile:SharedObject;

      public var file:File;

      public var fileCheck:File;

      public var fileString:String;

      public var fileContents:Array;

      public var fileCount:int;

      public var no_saved:int;

      public var optPurchases:int;

      public var productUpgrade:String;

      public var productBackstage:String;

      public var productKey:String;

      public var fontComicClass:Font;

      public var fontComic:TextFormat;

      public var fontRevolutionClass:Font;

      public var fontRevolution:TextFormat;

      public var no_textfields:int;

      public var textMessage:Array;

      public var textOutline:Array;

      public var fontResize:TextFormat;

      public var textInputField:StageText;

      public var textInput:String;

      public var comTim:int;

      public var comText:String;

      public var comSubText:String;

      public var comColour:*;

      public var comSubColour:*;

      public var comTextX:int;

      public var comTextY:int;

      public var comIconX:int;

      public var comIconY:int;

      public var gNameplate:Array;

      public var textFirstName:Array;

      public var textFemaleName:Array;

      public var textSurname:Array;

      public var textNickName:Array;

      public var textMonth:Array;

      public var textEvent:Array;

      public var textInjury:Array;

      public var textOnOff:Array;

      public var textYesNo:Array;

      public var textControl:Array;

      public var textLevel:Array;

      public var textLength:Array;

      public var textPresence:Array;

      public var textTagControl:Array;

      public var textTraining:Array;

      public var textResolution:Array;

      public var textModelQuality:Array;

      public var textShadows:Array;

      public var textRopeQuality:Array;

      public var textCrowdQuality:Array;

      public var textButtonSize:Array;

      public var textCageLogic:Array;

      public var textMatch:Array;

      public var textGimmick:Array;

      public var textAim:Array;

      public var textRules:Array;

      public var textFormat:Array;

      public var textIgnore:Array;

      public var textKOs:Array;

      public var textCountOuts:Array;

      public var textReward:Array;

      public var textDecor:Array;

      public var textRingShape:Array;

      public var textRopes:Array;

      public var textCage:Array;

      public var textCorner:Array;

      public var textApronColour:Array;

      public var textCanvas:Array;

      public var textMat:Array;

      public var textBarriers:Array;

      public var textLayout:Array;

      public var textStat:Array;

      public var textGender:Array;

      public var He:Array;

      public var His:Array;

      public var Him:Array;

      public var textRole:Array;

      public var textAllegiance:Array;

      public var textDemeanour:Array;

      public var textLight:Array;

      public var textHairModel:Array;

      public var textBuild:Array;

      public var textBaggy:Array;

      public var no_boxes:int;

      public var menuTextCount:int;

      public var menuBox:Array;

      public var menuType:Array;

      public var menuX:Array;

      public var menuY:Array;

      public var menuTitle:Array;

      public var menuOldTitle:Array;

      public var menuTitleID:Array;

      public var menuVariable:Array;

      public var menuOldVariable:Array;

      public var menuEntry:Array;

      public var menuActive:Array;

      public var menuColoured:Array;

      public var menuClicked:Array;

      public var menuPortrait:Array;

      public var menuIcon:Array;

      public var menuSlider:Array;

      public var menuSliderClicked:Array;

      public var menuArrow:Array;

      public var menuArrowTim:Array;

      public var menuActiveColourA:*;

      public var menuInactiveColourA:*;

      public var menuActiveColourB:*;

      public var menuInactiveColourB:*;

      public var scrollX:Number;

      public var scrollY:Number;

      public var scrollTX:Number;

      public var scrollTY:Number;

      public var scrollSpeedX:Number;

      public var scrollSpeedY:Number;

      public var scrollLimit:int;

      public var scrollTim:int;

      public var libAlphabet:Array;

      public var libAlphabetSource:Array;

      public var libAlphabetStrings:Array;

      public var listRank:Array;

      public var listRanked:Array;

      public var listReturnPage:int;

      public var listReturnFoc:int;

      public var no_options:int;

      public var chTheme:SoundChannel;

      public var chThemePlaying:int;

      public var chThemePause:int;

      public var chThemeVol:Number;

      public var chThemeTarget:Number;

      public var sTheme:*;

      public var no_themes:int;

      public var req:URLRequest;

      public var sound:Sound;

      public var sClick:Sound;

      public var sBrowse:Sound;

      public var sProceed:Sound;

      public var sBack:Sound;

      public var sBlock:Sound;

      public var sTrash:Sound;

      public var sWhistle:Sound;

      public var sCash:Sound;

      public var sPage:Sound;

      public var sScribble:Sound;

      public var sTick:Sound;

      public var sPaperThud:Sound;

      public var sSignature:Sound;

      public var sThud:Sound;

      public var sFall:Sound;

      public var sHardFall:Sound;

      public var sSwing:Sound;

      public var sRope:Sound;

      public var sStep:*;

      public var sHighImpact:*;

      public var sLowImpact:*;

      public var sPain:*;

      public var sAgony:*;

      public var sChoke:Sound;

      public var sFemPain:*;

      public var sFemAgony:*;

      public var sFemChoke:Sound;

      public var sBleed:Sound;

      public var sBend:Sound;

      public var sCageSmash:Sound;

      public var sCageStep:*;

      public var sItem:Sound;

      public var sGlass:Sound;

      public var sBell:Sound;

      public var sBuzzer:Sound;

      public var sDQ:Sound;

      public var sRopeBreak:Sound;

      public var sCount:*;

      public var chCrowd:SoundChannel;

      public var crowdTransform:SoundTransform;

      public var crowdVol:Number;

      public var crowdTarget:Number;

      public var crowdSize:Number;

      public var crowdMood:int;

      public var crowdMoodTim:int;

      public var sCrowdLoop:Sound;

      public var sCrowd:*;

      public var arenaAtmos:int;

      public var chAtmos:SoundChannel;

      public var atmosTransform:SoundTransform;

      public var atmosVol:Number;

      public var atmosTarget:Number;

      public var sAtmos:*;

      public var chTransform:SoundChannel;

      public var sTransform:SoundTransform;

      public var optDeviceMusic:int;

      public var songID:String;

      public var songTitle:String;

      public var songArtist:String;

      public var songLength:Number;

      public var gamOnline:int;

      public var onlineData:Array;

      public var onlineFile:URLLoader;

      public var productPrice:Number;

      public var adLeadboltTest:int;

      public var adDay:int;

      public var adHour:int;

      public var optAds:int;

      public var adType:int;

      public var adInters:int;

      public var adAlternate:int;

      public var adShowing:int;

      public var adShown:int;

      public var adLoaded:int;

      public var adTim:int;

      public var adClicked:int;

      public var adLinked:int;

      public var adIntro:int;

      public var adRequest:int;

      public var adBreak:int;

      public var adWindow:StageWebView;

      public var adURL:String;

      public var adPassback:String;

      public var adWidth:int;

      public var adHeight:int;

      public var adCompatible:Array;

      public var optVideoAds:int;

      public var optVideosOK:int;

      public var optNewVungle:int;

      public var gamSaved:int;

      public var gamChar:int;

      public var gamDate:int;

      public var gamNextDate:int;

      public var gamYear:int;

      public var gamStartYear:int;

      public var date:int;

      public var focDate:int;

      public var day:int;

      public var week:int;

      public var month:int;

      public var year:int;

      public var gamSchedule:Array;

      public var gamMatch:Array;

      public var gamMatchSize:Array;

      public var gamGimmick:Array;

      public var gamPromo:Array;

      public var gamPromoPerspective:Array;

      public var gamPromoVariable:Array;

      public var gamOpponent:Array;

      public var gamResult:Array;

      public var gamMission:int;

      public var gamTarget:int;

      public var gamDeadline:int;

      public var arenaParts:int;

      public var gamAttendance:int;

      public var gamTicket:int;

      public var gamOldArena:Array;

      public var gamArena:Array;

      public var gamBlackOut:int;

      public var gamDraw:Array;

      public var gamCity:Array;

      public var gamBestMatchScore:Array;

      public var gamBestMatchChar:Array;

      public var gamBestMatchDescribe:Array;

      public var gamBank:int;

      public var gamBankMilestone:int;

      public var gamFinances:Array;

      public var gFinances:MovieClip;

      public var gamManagerCut:int;

      public var gamCostumeChanges:int;

      public var gamProduction:int;

      public var gamNegotiated:Array;

      public var gamRights:Array;

      public var no_rights:int;

      public var textRights:Array;

      public var cTouchCount:int;

      public var cTouch:Array;

      public var cTouchTim:Array;

      public var cTouchX:Array;

      public var cTouchY:Array;

      public var cTouchSX:Array;

      public var cTouchSY:Array;

      public var t:int;

      public var nearestPoint:int;

      public var cPinch:int;

      public var cZigZag:int;

      public var cClick:int;

      public var cDoubleClick:int;

      public var cDoubleClickTim:int;

      public var cMouseX:int;

      public var cMouseY:int;

      public var cMouseSX:int;

      public var cMouseSY:int;

      public var cMouseOldX:int;

      public var cMouseOldY:int;

      public var cExit:int;

      public var cAccess:int;

      public var cPause:int;

      public var cSkip:int;

      public var cUp:Number;

      public var cDown:Number;

      public var cLeft:Number;

      public var cRight:Number;

      public var keyEnter:int;

      public var keySpace:int;

      public var keyCtrl:int;

      public var keyShift:int;

      public var keyA:int;

      public var keyS:int;

      public var keyD:int;

      public var keyF:int;

      public var keyL:int;

      public var keyZ:int;

      public var keyX:int;

      public var keyC:int;

      public var keyP:int;

      public var keyB:int;

      public var keyW:int;

      public var keyI:int;

      public var keyT:int;

      public var keyY:int;

      public var keyAngleLeft:int;

      public var keyAngleRight:int;

      public var keyMinus:int;

      public var keyPlus:int;

      public var keyDelete:int;

      public var keyTab:int;

      public var keyQ:int;

      public var keyE:int;

      public var keyR:int;

      public var keyNum:Array;

      public var testDevice:String;

      public var testInput:String;

      public var port:int;

      public var padConnected:Array;

      public var padType:Array;

      public var padLeft:Array;

      public var padRight:Array;

      public var padUp:Array;

      public var padDown:Array;

      public var padLeftStickX:Array;

      public var padLeftStickY:Array;

      public var padRightStickX:Array;

      public var padRightStickY:Array;

      public var padButtonA:Array;

      public var padButtonS:Array;

      public var padButtonZ:Array;

      public var padButtonX:Array;

      public var padLeftShoulder:Array;

      public var padRightShoulder:Array;

      public var padLeftTrigger:Array;

      public var padRightTrigger:Array;

      public var padLeftStickPress:Array;

      public var padRightStickPress:Array;

      public var padTaunt:Array;

      public var padSwitch:Array;

      public var padSelect:Array;

      public var padStart:Array;

      public var padHome:Array;

      public var controlHub:GameInput;

      public var padMap:Array;

      public var gControlDiagram:MovieClip;

      public var controlTim:int;

      public var gDirection:Array;

      public var gButton:Array;

      public var buttonResX:Number;

      public var buttonResY:Number;

      public var no_keys:int;

      public var gKey:Array;

      public var keyMessage:String;

      public var keyMessageTim:int;

      public var scene:Scene3D;

      public var light:Light3D;

      public var dummy:Pivot3D;

      public var shadowProject:ShadowProjector3D;

      public var camDefaultType:int;

      public var camDefaultFoc:int;

      public var camType:int;

      public var camFoc:int;

      public var camLevel:int;

      public var camMagnify:int;

      public var camCircleA:Number;

      public var camA:Number;

      public var camZoom:int;

      public var camX:Number;

      public var camY:Number;

      public var camZ:Number;

      public var camOldX:Number;

      public var camOldY:Number;

      public var camOldZ:Number;

      public var camTX:Number;

      public var camTY:Number;

      public var camTZ:Number;

      public var camOldTX:Number;

      public var camOldTY:Number;

      public var camOldTZ:Number;

      public var camFocX:Number;

      public var camFocY:Number;

      public var camFocZ:Number;

      public var camFocTX:Number;

      public var camFocTY:Number;

      public var camFocTZ:Number;

      public var camOldFocTX:Number;

      public var camOldFocTY:Number;

      public var camOldFocTZ:Number;

      public var camSpeed:int;

      public var camFocSpeed:int;

      public var camTempTim:int;

      public var camTempFoc:int;

      public var camOldFoc:int;

      public var camShaky:int;

      public var camInstantFrame:int;

      public var camCageLogic:int;

      public var no_cameras:int;

      public var textCamType:Array;

      public var textCamZoom:Array;

      public var textCamLevel:Array;

      public var textCamShaky:Array;

      public var optArenaLoad:int;

      public var arena:Pivot3D;

      public var arenaShape:int;

      public var arenaWidth:Number;

      public var arenaDepth:Number;

      public var arenaGround:Number;

      public var arenaCeiling:Number;

      public var arenaCurtain:int;

      public var no_barriers:int;

      public var arenaBarriers:int;

      public var arenaDecor:int;

      public var no_decors:int;

      public var decorWalls:int;

      public var decorCeiling:int;

      public var decorGround:int;

      public var ring:Pivot3D;

      public var ringShape:int;

      public var no_rings:int;

      public var ringX:Number;

      public var ringZ:Number;

      public var ringSize:Number;

      public var ringGround:Number;

      public var ringMiddleRope:Number;

      public var ringTopRope:Number;

      public var ringAnim:int;

      public var ringAnimTim:int;

      public var ringTransition:int;

      public var ringFrame:int;

      public var ringOldFrame:int;

      public var no_posts:int;

      public var arenaPosts:int;

      public var arenaSupports:int;

      public var no_pads:int;

      public var arenaPads:int;

      public var no_canvases:int;

      public var arenaCanvas:int;

      public var no_aprons:int;

      public var arenaApron:int;

      public var wrestlemaniaLogo:int;

      public var arenaTrim:int;

      public var no_mats:int;

      public var arenaMat:int;

      public var arenaCrowd:int;

      public var crowdTransition:int;

      public var crowdSpeed:int;

      public var crowdAnimTim:int;

      public var crowdFrame:int;

      public var crowdOldFrame:int;

      public var no_lights:int;

      public var arenaLighting:int;

      public var lightSetting:int;

      public var lightR:Number;

      public var lightG:Number;

      public var lightB:Number;

      public var lightTR:Number;

      public var lightTG:Number;

      public var lightTB:Number;

      public var lightSpeed:Number;

      public var arenaFilter:int;

      public var no_blocks:int;

      public var blockSquare:Array;

      public var blockX:Array;

      public var blockZ:Array;

      public var blockY:Array;

      public var blockClimb:Array;

      public var corner:int;

      public var no_corners:int;

      public var cornerX:Array;

      public var cornerZ:Array;

      public var cornerA:Array;

      public var arenaRopes:int;

      public var no_rope_colours:int;

      public var no_rope_combos:int;

      public var no_ropes:int;

      public var no_sides:int;

      public var ropes:Array;

      public var ropeX:Array;

      public var ropeZ:Array;

      public var ropeA:Array;

      public var ropeAnim:Array;

      public var ropeAnimTim:Array;

      public var ropeFrame:Array;

      public var ropeOldFrame:Array;

      public var ropeTransition:Array;

      public var no_cages:int;

      public var arenaCage:int;

      public var cageScale:Number;

      public var cageTop:Number;

      public var cage:Array;

      public var cageAnim:Array;

      public var cageAnimTim:Array;

      public var cageTransition:Array;

      public var cageFrame:Array;

      public var cageOldFrame:Array;

      public var cageDoor:Array;

      public var cageOrder:int;

      public var optEmbed:int;

      public var model:Pivot3D;

      public var no_builds:int;

      public var no_hairstyles:int;

      public var modelBuild:Array;

      public var modelAnims:Array;

      public var modelExecute:Array;

      public var modelReceive:Array;

      public var material:Shader3D;

      public var tex:Texture3D;

      public var matArray:Array;

      public var tWhite:Texture3D;

      public var tBlack:Texture3D;

      public var tSkinColour:Array;

      public var flesh:int;

      public var shade:int;

      public var no_hats:int;

      public var tHat:Array;

      public var no_hairs:int;

      public var no_alpha_hairs:int;

      public var tHair:Array;

      public var no_shaves:int;

      public var tShave:Array;

      public var no_faces:int;

      public var tFace:Array;

      public var tBrows:Array;

      public var no_eyes:int;

      public var tEyes:Array;

      public var tMouth:Array;

      public var no_beards:int;

      public var tBeard:Array;

      public var no_alpha_beards:int;

      public var tAlphaBeard:Array;

      public var no_necks:int;

      public var tNeck:Array;

      public var no_necks_flesh:int;

      public var tNeckBase:Array;

      public var tNeckFlesh:Array;

      public var tNeckShade:Array;

      public var no_bodies:int;

      public var tBody:Array;

      public var no_bodies_flesh:int;

      public var tBodyBase:Array;

      public var tBodyFlesh:Array;

      public var tBodyShade:Array;

      public var no_arms:int;

      public var tArm:Array;

      public var no_arms_flesh:int;

      public var tArmBase:Array;

      public var tArmFlesh:Array;

      public var tArmShade:Array;

      public var no_elbowpads:int;

      public var tPadBase:Array;

      public var tElbowPad:Array;

      public var no_hands:int;

      public var tHand:Array;

      public var no_hands_flesh:int;

      public var tHandBase:Array;

      public var tHandFlesh:Array;

      public var tHandShade:Array;

      public var no_legs:int;

      public var tLegs:Array;

      public var no_legs_flesh:int;

      public var tLegBase:Array;

      public var tLegFlesh:Array;

      public var tLegShade:Array;

      public var no_kneepads:int;

      public var tKneePads:Array;

      public var no_feet:int;

      public var tFoot:Array;

      public var tShadow:Texture3D;

      public var tFaceScar:Array;

      public var no_crowders:int;

      public var tCrowd:Array;

      public var tCrowdTier:Array;

      public var tRope:Array;

      public var tWindow:Shader3D;

      public var tBrokenWindow:Texture3D;

      public var tChair:Texture3D;

      public var tBelt:Array;

      public var no_items:int;

      public var itemSelection:int;

      public var itemLayout:int;

      public var iType:Array;

      public var iModel:Array;

      public var iX:Array;

      public var iY:Array;

      public var iZ:Array;

      public var iOldX:Array;

      public var iOldY:Array;

      public var iOldZ:Array;

      public var iGround:Array;

      public var iAnim:Array;

      public var iAnimTim:Array;

      public var iFrame:Array;

      public var iOldFrame:Array;

      public var iTransition:Array;

      public var iSell:Array;

      public var iBroken:Array;

      public var iStacked:Array;

      public var iCarrier:Array;

      public var iRider:Array;

      public var iFire:Array;

      public var iPointX:Array;

      public var iPointZ:Array;

      public var iNE:Array;

      public var iSE:Array;

      public var iSW:Array;

      public var iNW:Array;

      public var iCornerTaken:Array;

      public var iA:Array;

      public var iOldA:Array;

      public var iTravel:Array;

      public var iTravelA:Array;

      public var iRockX:Array;

      public var iRockTX:Array;

      public var iRockSpeedX:Array;

      public var iRockZ:Array;

      public var iRockTZ:Array;

      public var iRockSpeedZ:Array;

      public var no_itemtypes:int;

      public var iName:Array;

      public var iFile:Array;

      public var iSound:Array;

      public var iDamage:Array;

      public var iMeasureA:Array;

      public var iMeasure:Array;

      public var iHeight:Array;

      public var iCarryA:Array;

      public var iCarryDepth:Array;

      public var iCarryHeight:Array;

      public var iBrokenDepth:Array;

      public var iBrokenHeight:Array;

      public var iFlammable:Array;

      public var iSeat:Array;

      public var iMould:Array;

      public var no_weaps:int;

      public var weapSelection:int;

      public var weapLayout:int;

      public var weapType:Array;

      public var weapModel:Array;

      public var weapX:Array;

      public var weapY:Array;

      public var weapZ:Array;

      public var weapOldX:Array;

      public var weapOldY:Array;

      public var weapOldZ:Array;

      public var weapGround:Array;

      public var weapAnim:Array;

      public var weapAnimTim:Array;

      public var weapFrame:Array;

      public var weapOldFrame:Array;

      public var weapStacked:Array;

      public var weapHolder:Array;

      public var weapWear:Array;

      public var weapFire:Array;

      public var weapA:Array;

      public var weapOldA:Array;

      public var weapGravity:Array;

      public var weapTravel:Array;

      public var weapTravelA:Array;

      public var weapTurn:Array;

      public var weapRockX:Array;

      public var weapRockTX:Array;

      public var weapRockSpeedX:Array;

      public var weapRockZ:Array;

      public var weapRockTZ:Array;

      public var weapRockSpeedZ:Array;

      public var no_weaptypes:int;

      public var weapMould:Array;

      public var weapName:Array;

      public var weapFile:Array;

      public var weapSound:Array;

      public var weapTexture:Array;

      public var weapDamage:Array;

      public var weapSize:Array;

      public var weapWeight:Array;

      public var weapHold:Array;

      public var weapExplode:Array;

      public var weapFlammable:Array;

      public var weapCost:Array;

      public var weapTaunt:Array;

      public var matchPromo:int;

      public var matchStartPromo:int;

      public var promoPage:int;

      public var promoTim:int;

      public var promoReact:int;

      public var promoFoc:int;

      public var promoGesture:int;

      public var promoTopic:int;

      public var promoNonsense:int;

      public var promoScrewUp:int;

      public var promoShoot:int;

      public var promoConsequence:int;

      public var gSpeech:MovieClip;

      public var promoTX:int;

      public var promoX:int;

      public var promoY:int;

      public var promoLineA:String;

      public var promoLineB:String;

      public var promoColourA:*;

      public var promoColourB:*;

      public var promoActor:Array;

      public var promoChar:Array;

      public var promoTitle:Array;

      public var promoExplain:Array;

      public var promoRole:Array;

      public var promoUsed:Array;

      public var promoLib:Array;

      public var promoCategoryName:Array;

      public var promoCategory:int;

      public var promoScript:int;

      public var promoUpdated:int;

      public var gPromoActor:Array;

      public var gTrainMeter:MovieClip;

      public var trainState:int;

      public var trainProgress:int;

      public var trainExpect:int;

      public var trainInput:int;

      public var trainOldInput:int;

      public var trainOldStat:int;

      public var trainChance:int;

      public var no_plays:int;

      public var no_wrestlers:int;

      public var matchSize:int;

      public var no_refs:int;

      public var no_managers:int;

      public var matchPlayer:int;

      public var matchOpponent:int;

      public var matchRemaining:int;

      public var matchActive:int;

      public var matchSurvivor:int;

      public var matchFinalist:int;

      public var matchWinner:int;

      public var matchLoser:int;

      public var matchLeader:int;

      public var matchHi:int;

      public var matchCast:Array;

      public var matchCastSlot:int;

      public var matchControlTim:int;

      public var matchPreset:int;

      public var no_matches:int;

      public var matchRules:int;

      public var matchType:int;

      public var matchPins:int;

      public var matchSubs:int;

      public var matchBlood:int;

      public var matchKOs:int;

      public var matchCounter:int;

      public var matchCountOuts:int;

      public var matchTeams:int;

      public var matchTimeLim:int;

      public var matchGimmick:int;

      public var no_gimmicks:int;

      public var matchSmashes:int;

      public var matchFists:int;

      public var matchReward:int;

      public var matchTrophy:int;

      public var matchTeamTrophy:int;

      public var matchInferno:int;

      public var matchLegit:int;

      public var matchState:int;

      public var matchEnter:int;

      public var matchEnterTim:int;

      public var matchClock:int;

      public var matchSecs:int;

      public var matchMins:int;

      public var matchShowSecs:int;

      public var matchShowMins:int;

      public var matchBellTim:int;

      public var matchDeclareTim:int;

      public var matchWinStyle:int;

      public var matchPaused:int;

      public var matchSkip:int;

      public var matchBannedMove:int;

      public var matchDamages:int;

      public var matchRated:int;

      public var cueChar:Array;

      public var cueMins:Array;

      public var no_segments:int;

      public var cardBox:Array;

      public var cardShape:Array;

      public var cardX:Array;

      public var cardY:Array;

      public var cardWidth:Array;

      public var cardHeight:Array;

      public var cardText:Array;

      public var cardColour:Array;

      public var cardR:Array;

      public var cardG:Array;

      public var cardB:Array;

      public var cardActive:Array;

      public var cardRatingScaleX:Array;

      public var cardRatingScaleY:Array;

      public var cardWinlight:Array;

      public var gRatings:MovieClip;

      public var entDisplay:int;

      public var entLevel:int;

      public var entHype:int;

      public var entWorkers:int;

      public var entPotential:int;

      public var entPotentialFilter:int;

      public var entBored:int;

      public var entBoreTim:int;

      public var entClose:int;

      public var entChemistry:int;

      public var entFeud:int;

      public var entScore:int;

      public var entTotal:int;

      public var entEndScore:int;

      public var entHardcore:int;

      public var entAdjective:Array;

      public var segChar:Array;

      public var segTime:Array;

      public var segDescription:Array;

      public var segScore:Array;

      public var segHardcore:Array;

      public var segCardText:Array;

      public var segCardHighlight:Array;

      public var no_shows:int;

      public var showName:Array;

      public var showPop:Array;

      public var showRanked:Array;

      public var showOldRank:Array;

      public var chartShow:Array;

      public var gChart:Array;

      public var no_chars:int;

      public var char:int;

      public var focChar:int;

      public var editChar:int;

      public var editMould:int;

      public var editReload:int;

      public var editPoints:int;

      public var clipChar:int;

      public var idol:int;

      public var moveFoc:int;

      public var searchChar:int;

      public var charName:Array;

      public var charTeamName:Array;

      public var charAge:Array;

      public var charGender:Array;

      public var charRole:Array;

      public var charHeel:Array;

      public var charOldHeel:Array;

      public var charTheme:Array;

      public var charDeviceTheme:Array;

      public var charThemeName:Array;

      public var charThemeStart:Array;

      public var charLight:Array;

      public var charProp:Array;

      public var stat:int;

      public var charStat:Array;

      public var charOldStat:Array;

      public var charNewStat:Array;

      public var charPeaked:Array;

      public var coz:int;

      public var charBuild:Array;

      public var charHeight:Array;

      public var charBaggy:Array;

      public var charFlesh:Array;

      public var charLimb:Array;

      public var charR:Array;

      public var charG:Array;

      public var charB:Array;

      public var charPads:Array;

      public var charBrows:Array;

      public var charEyes:Array;

      public var charHairStyle:Array;

      public var charHairLength:Array;

      public var charShave:Array;

      public var charBeard:Array;

      public var charMove:Array;

      public var charBackMove:Array;

      public var charGroundMove:Array;

      public var charAttack:Array;

      public var charCrush:Array;

      public var charStance:Array;

      public var charWalk:Array;

      public var charTaunt:Array;

      public var charFed:Array;

      public var charOldFed:Array;

      public var charWorth:Array;

      public var charContract:Array;

      public var charOldContract:Array;

      public var charNewContract:Array;

      public var charSalary:Array;

      public var charOldSalary:Array;

      public var charNewSalary:Array;

      public var charClause:Array;

      public var charVacant:Array;

      public var charOldVacant:Array;

      public var charInjured:Array;

      public var charOldInjured:Array;

      public var charInjuryTime:Array;

      public var charHealth:Array;

      public var charOldHealth:Array;

      public var charNewHealth:Array;

      public var charTraining:Array;

      public var charArrived:Array;

      public var charWorked:Array;

      public var charRelationship:Array;

      public var charAgreement:Array;

      public var charEvent:Array;

      public var charEditBlock:Array;

      public var limb:int;

      public var no_limbs:int;

      public var limbFoc:int;

      public var limbOldFoc:int;

      public var limbX:Array;

      public var limbY:Array;

      public var limbUpdate:Array;

      public var limbName:Array;

      public var fed:int;

      public var no_feds:int;

      public var fedLeader:int;

      public var fedOldLeader:int;

      public var fedLoser:int;

      public var fedOldLoser:int;

      public var gFed:Array;

      public var fedBlocked:Array;

      public var fedName:Array;

      public var fedShortName:Array;

      public var fedPop:Array;

      public var fedOldPop:Array;

      public var fedNewPop:Array;

      public var fedRep:Array;

      public var fedOldRep:Array;

      public var fedNewRep:Array;

      public var fedBank:Array;

      public var fedRoster:Array;

      public var fedSize:Array;

      public var fedOwner:Array;

      public var fedBooker:Array;

      public var fedChamp:Array;

      public var fedOldChamp:Array;

      public var fedBeltName:Array;

      public var fedPolicy:Array;

      public var fedBannedMove:Array;

      public var fedCountry:Array;

      public var fedCity:Array;

      public var pChar:Array;

      public var pCostume:Array;

      public var pMould:Array;

      public var pBuild:Array;

      public var pModel:Array;

      public var pLimb:Array;

      public var pScale:Array;

      public var pRole:Array;

      public var pTeam:Array;

      public var pManager:Array;

      public var pClient:Array;

      public var pActive:Array;

      public var pX:Array;

      public var pY:Array;

      public var pZ:Array;

      public var pOldX:Array;

      public var pOldY:Array;

      public var pOldZ:Array;

      public var pOffsetY:Array;

      public var pOffsetTY:Array;

      public var pA:Array;

      public var pTA:Array;

      public var pTurnSpeed:Array;

      public var pAccel:Array;

      public var pRopes:Array;

      public var pPlatform:Array;

      public var pOldPlatform:Array;

      public var pPlatformX:Array;

      public var pPlatformY:Array;

      public var pPlatformZ:Array;

      public var pPlatformA:Array;

      public var pPlatformBind:Array;

      public var pStep:Array;

      public var pSeat:Array;

      public var pExcusedWorld:Array;

      public var pExcusedPlays:Array;

      public var pExcusedItems:Array;

      public var pFrames:Array;

      public var pOldAnim:Array;

      public var pAnim:Array;

      public var pAnimTim:Array;

      public var pAnimFrame:Array;

      public var pOldFrame:Array;

      public var pUpperFrame:Array;

      public var pLowerFrame:Array;

      public var pLimbFrame:Array;

      public var pOldLimbFrame:Array;

      public var pTransition:Array;

      public var pLimbTransition:Array;

      public var pInstantFrame:Array;

      public var pHeadTim:Array;

      public var pAnimSeq:Array;

      public var pWalkTim:Array;

      public var pHurtTim:Array;

      public var pBreathe:Array;

      public var pBreatheTim:Array;

      public var pStance:Array;

      public var pSell:Array;

      public var pSellTim:Array;

      public var pLeftSell:Array;

      public var pRightSell:Array;

      public var pSellA:Array;

      public var pInjured:Array;

      public var pBlind:Array;

      public var pDizzy:Array;

      public var pTaunt:Array;

      public var pTauntAnim:Array;

      public var pTauntTim:Array;

      public var pReaction:Array;

      public var pAcknowledge:Array;

      public var pCharge:Array;

      public var pSting:Array;

      public var pMultiSting:Array;

      public var pItemSting:Array;

      public var pWeapSting:Array;

      public var pCageSting:Array;

      public var pRopeSting:Array;

      public var pRunUp:Array;

      public var pGravity:Array;

      public var pHangTime:Array;

      public var pGround:Array;

      public var pLandX:Array;

      public var pLandY:Array;

      public var pLandZ:Array;

      public var pBounceY:Array;

      public var pBounceTY:Array;

      public var pSink:Array;

      public var pDashState:Array;

      public var pDashTim:Array;

      public var pTravel:Array;

      public var pTravelA:Array;

      public var pTravelTim:Array;

      public var pFallA:Array;

      public var pFallTurn:Array;

      public var pLimbTex:Array;

      public var pBlinkTim:Array;

      public var pBrows:Array;

      public var pOldBrows:Array;

      public var pBrowLayer:Array;

      public var pEyes:Array;

      public var pOldEyes:Array;

      public var pEyeLayer:Array;

      public var pMouth:Array;

      public var pOldMouth:Array;

      public var pMouthLayer:Array;

      public var pSpeaking:Array;

      public var pBlood:Array;

      public var pControl:Array;

      public var pGamepad:Array;

      public var pAttack:Array;

      public var pOldAttack:Array;

      public var pGrapple:Array;

      public var pOldGrapple:Array;

      public var pRun:Array;

      public var pOldRun:Array;

      public var pPickUp:Array;

      public var pOldPickUp:Array;

      public var pPin:Array;

      public var pSetFire:Array;

      public var pAttackMode:Array;

      public var pSwitchTim:Array;

      public var pFoc:Array;

      public var pAgenda:Array;

      public var pOldAgenda:Array;

      public var pTX:Array;

      public var pTZ:Array;

      public var pTY:Array;

      public var pGoalX:Array;

      public var pGoalZ:Array;

      public var pCheckpoint:Array;

      public var pRunX:Array;

      public var pRunZ:Array;

      public var pFollow:Array;

      public var pFriction:Array;

      public var pNowhere:Array;

      public var pSatisfied:Array;

      public var pAnger:Array;

      public var pChaosTim:Array;

      public var pCarrying:Array;

      public var pHolding:Array;

      public var pWeaponVictim:Array;

      public var pItemVictim:Array;

      public var pPop:Array;

      public var pStat:Array;

      public var pHealth:Array;

      public var pHealthLimit:Array;

      public var pShowHealth:Array;

      public var pHP:Array;

      public var pDT:Array;

      public var pHeat:Array;

      public var pShowHeat:Array;

      public var pSpecial:Array;

      public var oldGrappler:int;

      public var pGrappling:Array;

      public var pGrappler:Array;

      public var pGrappleAssist:Array;

      public var pMoveA:Array;

      public var pMoveY:Array;

      public var pReverse:Array;

      public var pStretched:Array;

      public var pStretchTim:Array;

      public var pTapping:Array;

      public var pReleaseAnim:Array;

      public var pAttacker:Array;

      public var pPinning:Array;

      public var pPinner:Array;

      public var pPinCount:Array;

      public var pOutCount:Array;

      public var pCountTim:Array;

      public var pRefVictim:Array;

      public var pRefAward:Array;

      public var pChecked:Array;

      public var pEliminated:Array;

      public var pEliminatedTim:Array;

      public var pFalls:Array;

      public var pDeclare:Array;

      public var pDeclareDelay:Array;

      public var pShadow:Array;

      public var pLabelSprite:Array;

      public var pLabel:Array;

      public var pOldLabel:Array;

      public var pLabelFlash:Array;

      public var pWhisperTim:Array;

      public var pWhisperText:Array;

      public var team:int;

      public var teamLegal:Array;

      public var teamSize:Array;

      public var teamFalls:Array;

      public var teamHealth:Array;

      public var meter:Array;

      public var meterPortrait:Array;

      public var meterFoc:Array;

      public var meterOldFoc:Array;

      public var gProfile:MovieClip;

      public var gContract:MovieClip;

      public var animFiles:int;

      public var animStandardFiles:int;

      public var animMoveFiles:int;

      public var animAppendix:Array;

      public var animID:Array;

      public var no_stances:int;

      public var no_walks:int;

      public var tauntStandard:Array;

      public var tauntReferee:Array;

      public var tauntCelebrate:Array;

      public var tauntDisappoint:Array;

      public var tauntSpeech:Array;

      public var tauntNews:Array;

      public var tauntSeq:Array;

      public var tauntSpeed:Array;

      public var tauntLoop:Array;

      public var libMove:Array;

      public var libRunMove:Array;

      public var libFlyMove:Array;

      public var libFlyCounter:Array;

      public var libBackwardLean:Array;

      public var libFrontDrag:Array;

      public var libCornerMove:Array;

      public var textMove:Array;

      public var libBackMove:Array;

      public var libRearDrag:Array;

      public var libGroundMove:Array;

      public var libAttack:Array;

      public var libCrush:Array;

      public var negTopic:int;

      public var negVariable:int;

      public var negSetting:int;

      public var negView:int;

      public var negChar:int;

      public var negVisitor:int;

      public var negInfo:int;

      public var negVerdict:int;

      public var negStage:int;

      public var optionA:String;

      public var optionB:String;

      public var negWorth:int;

      public var negContractWorth:int;

      public var negClauseWorth:int;

      public var negPayOff:int;

      public var negSalary:int;

      public var negContract:int;

      public var negClause:Array;

      public var negOldClause:Array;

      public var negOldPayOff:int;

      public var negOldSalary:int;

      public var negOldContract:int;

      public var negPayment:int;

      public var negOldPayment:int;

      public var negMax:int;

      public var negSignTim:int;

      public var negChangeTim:int;

      public var negChances:int;

      public var negPitch:int;

      public var negPayOffPrefer:Number;

      public var negClausePrefer:Array;

      public var negPayOffLimit:int;

      public var negSalaryLimit:int;

      public var negContractLimit:int;

      public var negClauseLimit:Array;

      public var negBuyOut:int;

      public var negArriveDelay:int;

      public var negChanged:int;

      public var no_renewals:int;

      public var negRenewChar:Array;

      public var negRenewTopic:Array;

      public var gContractPage:MovieClip;

      public var gPen:MovieClip;

      public var gamMeetings:int;

      public var gMagazine:MovieClip;

      public var gArticle:MovieClip;

      public var revContext:String;

      public var revResult:String;

      public var revTime:String;

      public var no_events:int;

      public var eEvent:Array;

      public var eBG:Array;

      public var eZoom:Array;

      public var eChar:Array;

      public var eCostume:Array;

      public var eAnim:Array;

      public var eDir:Array;

      public var eHeadline:Array;

      public var eSubline:Array;

      public var eText:Array;

      public var eReaction:Array;

      public var eVariable:int;

      public var eFatality:int;

      public var eStatFoc:int;

      public var eStatChange:Array;

      public var gPhotoWidth:Number;

      public var gPhotoHeight:Number;

      public var gScreenshot:BitmapData;

      public var gScreenPortion:BitmapData;

      public var gPhoto:Bitmap;

      public var linkFoc:int;

      public var gLinkLogo:Array;

      public var gDisplayIcon:MovieClip;

      public var purchaseTim:Array;

      public var gCrossover:MovieClip;

      public var revealTim:int;

      public var revealFoc:int;

      public var lastPage:int;

      public var oldWrestlerCount:int;

      public var oldRefCount:int;

      public var nameBox:Array;

      public var nameX:Array;

      public var nameY:Array;

      public var nameOldX:Array;

      public var nameOldY:Array;

      public var nameScale:Array;

      public var listYA:int;

      public var listYB:int;

      public var no_names:int;

      public var oldStick:Number;

      public var gAlphabet:MovieClip;

      public var searchCriteria:String;

      public var oldCriteria:String;

      public var no_results:int;

      public var searchResult:Array;

      public var oldDate:int;

      public var previewRules:int;

      public var gMonth:Array;

      public var weekClip:MovieClip;

      public var showTim:int;

      public var oldCostume:int;

      public var limbMap:Array;

      public var testFile:Array;

      public var testFrame:Array;

      public var testAngle:int;

      public var testRange:int;

      public var testAngleB:int;

      public var testRangeB:int;

      public var sustainAd:int;

      public var textTitan:Array;

      public var charTitan:Array;

      public var no_Titan:int;

      public var arenaTitan:int;

      public var titanSetting:int;

      public var weapHang:Array;

      public var pyro:Pivot3D;

      public var no_pyro:int;

      public var a_backstage:Pivot3D;

      public var charPyro:Array;

      public var charGear:Array;

      public var no_gears:int;

      public var textPyro:Array;

      public var textGear:Array;

      public var sPyroA:Sound;

      public var pyroSetting:int = 0;

      public var videoTitan:Array;

      public var no_arenas:int = 0;

      public var gameVer:GameVer;

      public var xmlData:XML;

      public var faceLimit:int = 0;

      public var bodyLimit:int = 0;

      public var legsLimit:int = 0;

      public var armLimit:int = 0;

      public var _router:ScreenRouter;

      public var _context:GameContext;

      public var negDate:int = 0;

      public var negMatch:int = 0;

      public var negGimmick:int = 0;

      public var adSize:* = null;

      public var alignX:* = null;

      public var alignY:* = null;

      public var align:* = null;

      public var matchScorer:int = 0;

      public var no_portraits:int = 0;

      public var gWarning:MovieClip = null;

      public var adColonyZone:String = "";

      public var adAndroidInterID:String = "";

      public var adiOSInterID:String = "";

      public var arenaSetup:int = 0;

      public var gamActive:int = 0;

      public var arenaRing:int = 0;

      public var fileDir:URLRequest = null;

      public function MainTimeline()
      {
         super();
         Flare3DForceLink.CLASSES;
         DebugLog.init(this.loaderInfo);
         this._router = new ScreenRouter(this);
         this._context = new GameContext(this);
         this._router.boot();
      }

      public function GetLimbDamageService():wr3d.combat.ILimbDamageService
      {
         return this._context.limbDamage;
      }

      public function GetImmuneAI():wr3d.ai.IImmuneRepertoireService
      {
         return this._context.immuneAI;
      }

      public function ResetImmuneAI():void
      {
         this._context.immuneAI.resetMatch();
      }

      public function GetSmartAI():wr3d.ai.ISmartAIService
      {
         return this._context.smartAI;
      }

      public function ResetSmartAI():void
      {
         this._context.smartAI.resetMatch();
      }

      public function GetLadderAI():wr3d.ai.ILadderMatchAIService
      {
         return this._context.ladderAI;
      }

      public function GetDualHand():wr3d.combat.IDualHandItemService
      {
         return this._context.dualHand;
      }

      public function GetHeavyFurniture():wr3d.combat.IHeavyFurnitureWeaponService
      {
         return this._context.heavyFurniture;
      }

      public function ResetHeavyFurniture():void
      {
         this._context.heavyFurniture.resetMatch();
      }

      public function ResetDualHand():void
      {
         this._context.dualHand.resetMatch();
      }

      public function ResetLadderAI():void
      {
         this._context.ladderAI.resetMatch();
      }

      public function GetWeightPhysics():wr3d.physics.IWeightPhysicsService
      {
         return this._context.weightPhysics;
      }

      public function GetSignatureFinisher():wr3d.combat.ISignatureFinisherService
      {
         return this._context.signatureFinisher;
      }

      public function ResetSignatureFinisher():void
      {
         this._context.signatureFinisher.resetMatch();
      }

      public function ResetLimbDamage():void
      {
         this._context.limbDamage.resetAll(20);
      }

      public function CanWrestlerRun(cyc:int):Boolean
      {
         return this._context.limbDamage.canRun(cyc);
      }

      public function HasLegInjury(cyc:int):Boolean
      {
         return this._context.limbDamage.hasAnyLegInjury(cyc);
      }

      public function GetMoveSpeedMult(cyc:int):Number
      {
         return this._context.limbDamage.getMoveSpeedMultiplier(cyc);
      }

      public function GetStrikePowerMult(cyc:int):Number
      {
         return this._context.limbDamage.getStrikePowerMultiplier(cyc);
      }

      public function GetLiftSuccessMult(cyc:int):Number
      {
         return this._context.limbDamage.getLiftSuccessMultiplier(cyc);
      }

      public function ApplyLimbDamage(cyc:int, impactY:Number, pain:Number, isSubmission:Boolean = false):void
      {
         var sideHint:int = (this.Rnd(0, 2) - 1);
         var zone:int = this._context.limbDamage.mapImpactYToZone(impactY, sideHint);
         var scaled:Number = pain / 45.0;
         if (scaled < 1.5)
         {
            scaled = 1.5;
         }
         if (scaled > 18)
         {
            scaled = 18;
         }
         this._context.limbDamage.applyZoneDamage(cyc, zone, scaled, isSubmission);
      }

      public function ApplyLimbDamageByContact(cyc:int, contact:int, pain:Number, isSubmission:Boolean = false):void
      {
         var sideHint:int = (this.Rnd(0, 2) - 1);
         var zone:int = this._context.limbDamage.mapContactToZone(contact, sideHint);
         var scaled:Number = pain / 45.0;
         if (scaled < 1.5)
         {
            scaled = 1.5;
         }
         if (scaled > 18)
         {
            scaled = 18;
         }
         this._context.limbDamage.applyZoneDamage(cyc, zone, scaled, isSubmission);
      }

      public function LoadSystem():void
      {
         this._context.persistence.LoadSystem();
      }

      public function SaveSystem():void
      {
         this._context.persistence.SaveSystem();
      }

      public function LoadOptions():void
      {
         this._context.persistence.LoadOptions();
      }

      public function SaveOptions():void
      {
         this._context.persistence.SaveOptions();
      }

      public function Rnd(min:int, max:int):int
      {
         return MathUtils.Rnd(min, max);
      }

      public function RndOr(optionA:Number, optionB:Number):Number
      {
         return MathUtils.RndOr(optionA, optionB);
      }

      public function RandomDecimal(min:Number, max:Number):Number
      {
         return MathUtils.RandomDecimal(min, max);
      }

      public function RndDec(min:Number, max:Number):Number
      {
         return MathUtils.RndDec(min, max);
      }

      public function FindHighest(numA:Number, numB:Number):Number
      {
         return MathUtils.FindHighest(numA, numB);
      }

      public function FindLowest(numA:Number, numB:Number):Number
      {
         return MathUtils.FindLowest(numA, numB);
      }

      public function GetDifference(numA:Number, numB:Number):Number
      {
         return MathUtils.GetDifference(numA, numB);
      }

      public function GetDistance(sourceX:Number, sourceY:Number, destX:Number, destY:Number):Number
      {
         return MathUtils.GetDistance(sourceX, sourceY, destX, destY);
      }

      public function GetCentre(numA:Number, numB:Number):Number
      {
         return MathUtils.GetCentre(numA, numB);
      }

      public function Reached(current:Number, target:Number, range:Number):Boolean
      {
         return MathUtils.Reached(current, target, range);
      }

      public function ReachedCord(sX:Number, sY:Number, tX:Number, tY:Number, range:Number):Boolean
      {
         return MathUtils.ReachedCord(sX, sY, tX, tY, range);
      }

      public function LookAngle(sourceX:Number, sourceZ:Number, targetX:Number, targetZ:Number):int
      {
         return AngleMath.LookAngle(sourceX, sourceZ, targetX, targetZ);
      }

      public function CleanAngle(angle:Number):Number
      {
         return AngleMath.CleanAngle(angle);
      }

      public function PursueAngle(currentAngle:Number, targetAngle:Number, transition:int):Number
      {
         return AngleMath.PursueAngle(currentAngle, targetAngle, transition);
      }

      public function AngleTurn(currentAngle:Number, targetAngle:Number):Number
      {
         return AngleMath.AngleTurn(currentAngle, targetAngle);
      }

      public function AngleDistance(currentAngle:Number, targetAngle:Number):Number
      {
         return AngleMath.AngleDistance(currentAngle, targetAngle);
      }

      public function SnapAngle(baseAngle:Number, angle:Number):Number
      {
         return AngleMath.SnapAngle(baseAngle, angle);
      }

      public function SmoothTransition(currentValue:Number, targetValue:Number, transition:int):Number
      {
         return MathUtils.SmoothTransition(currentValue, targetValue, transition);
      }

      public function AdvanceX(angle:Number, distance:Number):Number
      {
         return AngleMath.AdvanceX(angle, distance);
      }

      public function AdvanceY(angle:Number, distance:Number):Number
      {
         return AngleMath.AdvanceY(angle, distance);
      }

      public function AdvanceZ(angle:Number, distance:Number):Number
      {
         return AngleMath.AdvanceZ(angle, distance);
      }

      public function AngleEdgeX(baseX:Number, baseZ:Number, topX:Number, topZ:Number, currentZ:Number):Number
      {
         return AngleMath.AngleEdgeX(baseX, baseZ, topX, topZ, currentZ);
      }

      public function AngleEdgeZ(baseX:Number, baseZ:Number, topX:Number, topZ:Number, currentX:Number):Number
      {
         return AngleMath.AngleEdgeZ(baseX, baseZ, topX, topZ, currentX);
      }

      public function PercentOf(num:Number, percent:Number):Number
      {
         return MathUtils.PercentOf(num, percent);
      }

      public function GetPercent(numA:Number, numB:Number):Number
      {
         return MathUtils.GetPercent(numA, numB);
      }

      public function RoundOff(num:Number, degree:int):Number
      {
         return MathUtils.RoundOff(num, degree);
      }

      public function DecimalPlace(num:Number, places:int):Number
      {
         return MathUtils.DecimalPlace(num, places);
      }

      public function ChangeColour(entity:*, r:Number, g:Number, b:Number):void
      {
         this._context.render.ChangeColour(entity, r, g, b);
      }

      public function DrainColour(image:DisplayObject):void
      {
         this._context.render.DrainColour(image);
      }

      public function SetQuality(quality:int):void
      {
         this._context.render.SetQuality(quality);
      }

      public function FindInArray(array:Array, val:*):int
      {
         return MathUtils.FindInArray(array, val);
      }

      public function RndArray(array:Array, min:int):*
      {
         return MathUtils.RndArray(array, min);
      }

      public function FileExists(path:String):int
      {
         return MathUtils.FileExists(path);
      }

      public function onServiceReady(e:AndroidBillingEvent):void
      {
         this._context.platform.onServiceReady(e);
      }

      public function onServiceUnsupported(e:AndroidBillingEvent):void
      {
         this._context.platform.onServiceUnsupported(e);
      }

      public function onInventoryLoaded(e:AndroidBillingEvent):void
      {
         this._context.platform.onInventoryLoaded(e);
      }

      public function onInventoryFailed(e:AndroidBillingEvent):void
      {
         this._context.platform.onInventoryFailed(e);
      }

      public function onItemDetails(e:AndroidBillingEvent):void
      {
         this._context.platform.onItemDetails(e);
      }

      public function onDetailsFailed(e:AndroidBillingEvent):void
      {
         this._context.platform.onDetailsFailed(e);
      }

      public function onPurchaseSuccess(e:AndroidBillingEvent):void
      {
         this._context.platform.onPurchaseSuccess(e);
      }

      public function onPurchaseFailed(e:AndroidBillingEvent):void
      {
         this._context.platform.onPurchaseFailed(e);
      }

      public function BuySubscription(productID:String):void
      {
         this._context.platform.BuySubscription(productID);
      }

      public function BuyProduct(productID:String):void
      {
         this._context.platform.BuyProduct(productID);
      }

      public function RestorePurchases():void
      {
         this._context.platform.RestorePurchases();
      }

      public function ChangeFont(textfield:TextField, font:TextFormat, size:int, bold:int, alignment:int):void
      {
         this._context.text.ChangeFont(textfield, font, size, bold, alignment);
      }

      public function LoadTextFields(newTextFields:int):void
      {
         this._context.text.LoadTextFields(newTextFields);
      }

      public function DisplayText(id:int, script:String, textX:int, textY:int, centred:int, font:TextFormat, size:int, bold:int, colour:*, outline:*, transparency:int):void
      {
         this._context.text.DisplayText(id, script, textX, textY, centred, font, size, bold, colour, outline, transparency);
      }

      public function ResetText():void
      {
         this._context.text.ResetText();
      }

      public function SqueezeFont(string:String, defaultSize:int, maxSize:int):int
      {
         return this._context.text.SqueezeFont(string, defaultSize, maxSize);
      }

      public function SqueezeText(string:String, maxSize:int):Number
      {
         return this._context.text.SqueezeText(string, maxSize);
      }

      public function ResizeTextfield(textfield:TextField, offsetX:Number, offsetY:Number, maxSize:Number):void
      {
         this._context.text.ResizeTextfield(textfield, offsetX, offsetY, maxSize);
      }

      public function OutlineTextfield(sourceField:TextField, outlineField:TextField, colour:*):void
      {
         this._context.text.OutlineTextfield(sourceField, outlineField, colour);
      }

      public function PostMessage(script:String):void
      {
         this._context.text.PostMessage(script);
      }

      public function AddTagline(char:int):void
      {
         this._context.text.AddTagline(char);
      }

      public function DisplayCommentary():void
      {
         this._context.text.DisplayCommentary();
      }

      public function DescribeNumber(num:int):String
      {
         return this._context.text.DescribeNumber(num);
      }

      public function DescribeHeight(scale:int):String
      {
         return this._context.text.DescribeHeight(scale);
      }

      public function Dig(num:int):String
      {
         return this._context.text.Dig(num);
      }

      public function DisplayFigure(num:int):String
      {
         return this._context.text.DisplayFigure(num);
      }

      public function RemoveSpaces(string:String):String
      {
         return this._context.text.RemoveSpaces(string);
      }

      public function FirstLetter(string:String):String
      {
         return this._context.text.FirstLetter(string);
      }

      public function LastLetter(string:String):String
      {
         return this._context.text.LastLetter(string);
      }

      public function FirstWord(namer:String):String
      {
         return this._context.text.FirstWord(namer);
      }

      public function LastWord(namer:String):String
      {
         return this._context.text.LastWord(namer);
      }

      public function Pluralize(string:String):String
      {
         return this._context.text.Pluralize(string);
      }

      public function DescribeA(string:String):String
      {
         return this._context.text.DescribeA(string);
      }

      public function ShortName(namer:String, detail:int):String
      {
         return this._context.text.ShortName(namer, detail);
      }

      public function GenerateName(char:int):String
      {
         return this._context.text.GenerateName(char);
      }

      public function FindTeamName(cyc:int):String
      {
         return this._context.text.FindTeamName(cyc);
      }

      public function TranslateText():void
      {
         this._context.text.TranslateText();
      }

      public function LoadMenuBoxes(newMenuBoxes:int):void
      {
         this._context.screens.LoadMenuBoxes(newMenuBoxes);
      }

      public function MenuCycle():void
      {
         this._context.screens.MenuCycle();
      }

      public function BrowseOption(startValue:Number, menuID:int, increment:Number, delay:int, min:Number, max:Number, cycle:int):Number
      {
         return this._context.screens.BrowseOption(startValue, menuID, increment, delay, min, max, cycle);
      }

      public function PauseProcess():void
      {
         this._context.screens.PauseProcess();
      }

      public function TogglePauseMenu():void
      {
         this._context.screens.TogglePauseMenu();
      }

      public function ChangeMenu():void
      {
         this._context.screens.ChangeMenu();
      }

      public function TranslateMenus():void
      {
         this._context.text.TranslateMenus();
      }

      public function CreateAlphabet():void
      {
         this._context.screens.CreateAlphabet();
      }

      public function GetListName(cyc:int):String
      {
         return this._context.screens.GetListName(cyc);
      }

      public function FindAlphabetMatch(char:int):void
      {
         this._context.screens.FindAlphabetMatch(char);
      }

      public function ApplyListSelection(char:int):void
      {
         this._context.screens.ApplyListSelection(char);
      }

      public function MaskLoading(messageText:String):void
      {
         this._context.boot.MaskLoading(messageText);
      }

      public function StopSounds():void
      {
         this._context.audio.StopSounds();
      }

      public function RestoreSounds():void
      {
         this._context.audio.RestoreSounds();
      }

      public function ProduceSound(sound:Sound, soundX:Number, soundZ:Number, vol:Number):void
      {
         this._context.audio.ProduceSound(sound, soundX, soundZ, vol);
      }

      public function PainSound(cyc:int, vol:Number):void
      {
         this._context.audio.PainSound(cyc, vol);
      }

      public function ChokeVoice(cyc:int, vol:Number):void
      {
         this._context.audio.ChokeVoice(cyc, vol);
      }

      public function AgonyVoice(cyc:int, style:int, vol:Number):void
      {
         this._context.audio.AgonyVoice(cyc, style, vol);
      }

      public function StepSound(cyc:int, vol:Number):void
      {
         this._context.audio.StepSound(cyc, vol);
      }

      public function RopeSound(cyc:int, vol:Number):void
      {
         this._context.audio.RopeSound(cyc, vol);
      }

      public function LoadAtmos():void
      {
         this._context.audio.LoadAtmos();
      }

      public function ManageCrowd():void
      {
         this._context.audio.ManageCrowd();
      }

      public function ManageAtmos():void
      {
         this._context.audio.ManageAtmos();
      }

      public function Pop(cyc:int, sound:int, minVol:Number):void
      {
         this._context.audio.Pop(cyc, sound, minVol);
      }

      public function PickDeviceSong():void
      {
         this._context.audio.PickDeviceSong();
      }

      public function PlayDeviceSong(songID:String, startTim:Number):void
      {
         this._context.audio.PlayDeviceSong(songID, startTim);
      }

      public function StopDeviceSong():void
      {
         this._context.audio.StopDeviceSong();
      }

      public function PlayTheme(theme:int, startTim:int, vol:Number):void
      {
         this._context.audio.PlayTheme(theme, startTim, vol);
      }

      public function PlayCharTheme(char:int):void
      {
         this._context.audio.PlayCharTheme(char);
      }

      public function ChangeMusicVol(vol:Number):void
      {
         this._context.audio.ChangeMusicVol(vol);
      }

      public function StopTheme():void
      {
         this._context.audio.StopTheme();
      }

      public function CheckOnline():void
      {
         this._context.platform.CheckOnline();
      }

      public function RetrievedOnlineData(event:Event):void
      {
         this._context.platform.RetrievedOnlineData(event);
      }

      public function OnlineFailed(e:IOErrorEvent):void
      {
         this._context.platform.OnlineFailed(e);
      }

      public function AdViable():int
      {
         return this._context.platform.AdViable();
      }

      public function ChangeAdProvider():void
      {
         this._context.platform.ChangeAdProvider();
      }

      public function ShowAd(startX:int, startY:int, bannerWidth:int, bannerHeight:int):void
      {
         this._context.platform.ShowAd(startX, startY, bannerWidth, bannerHeight);
      }

      public function LoadedHTML(event:Event):void
      {
         this._context.platform.LoadedHTML(event);
      }

      public function UpdateHTML(event:LocationChangeEvent):void
      {
         this._context.platform.UpdateHTML(event);
      }

      public function MoveAd(newX:int, newY:int):void
      {
         this._context.platform.MoveAd(newX, newY);
      }

      public function AdVisible(newState:Boolean):void
      {
         this._context.platform.AdVisible(newState);
      }

      public function CheckAdFailure():void
      {
         this._context.platform.CheckAdFailure();
      }

      public function RemoveAd():void
      {
         this._context.platform.RemoveAd();
      }

      public function PrepareInterstitial():void
      {
         this._context.platform.PrepareInterstitial();
      }

      public function InterstitialReady():int
      {
         return this._context.platform.InterstitialReady();
      }

      public function DisplayInterstitial(wait:int):void
      {
         this._context.platform.DisplayInterstitial(wait);
      }

      public function PrepareVideoAd():void
      {
         this._context.platform.PrepareVideoAd();
      }

      public function VideoReady():int
      {
         return this._context.platform.VideoReady();
      }

      public function DisplayVideoAd():void
      {
         this._context.platform.DisplayVideoAd();
      }

      public function PrepareMatchAd():void
      {
         this._context.platform.PrepareMatchAd();
      }

      public function VisitStore():void
      {
         this._context.platform.VisitStore();
      }

      public function GenerateCareer():void
      {
         this._context.career.GenerateCareer();
      }

      public function StartBookingCareer(fed:int):void
      {
         this._context.career.StartBookingCareer(fed);
      }

      public function LoadProgress():void
      {
         this._context.persistence.LoadProgress();
      }

      public function SaveProgress():void
      {
         this._context.persistence.SaveProgress();
      }

      public function GetRealHour():int
      {
         return this._context.career.GetRealHour();
      }

      public function GetWeekDay():int
      {
         return this._context.career.GetWeekDay();
      }

      public function GetRealDay():int
      {
         return this._context.career.GetRealDay();
      }

      public function GetRealWeek():int
      {
         return this._context.career.GetRealWeek();
      }

      public function GetRealMonth():int
      {
         return this._context.career.GetRealMonth();
      }

      public function GetRealYear():int
      {
         return this._context.career.GetRealYear();
      }

      public function CareerAge(char:int):int
      {
         return this._context.career.CareerAge(char);
      }

      public function GetDate(month:int, week:int):int
      {
         return this._context.career.GetDate(month, week);
      }

      public function GetMonth(date:int):int
      {
         return this._context.career.GetMonth(date);
      }

      public function GetWeek(date:int):int
      {
         return this._context.career.GetWeek(date);
      }

      public function DescribeDate(date:int, detail:int):String
      {
         return this._context.career.DescribeDate(date, detail);
      }

      public function ResetSchedule(startDate:int):void
      {
         this._context.career.ResetSchedule(startDate);
      }

      public function ResetDate(date:int):*
      {
         return this._context.career.ResetDate(date);
      }

      public function AdjustSchedule():void
      {
         this._context.career.AdjustSchedule();
      }

      public function BookDate(date:int):void
      {
         this._context.career.BookDate(date);
      }

      public function AssignMatch(date:int):int
      {
         return this._context.career.AssignMatch(date);
      }

      public function AssignGimmick(date:int, match:int):int
      {
         return this._context.career.AssignGimmick(date, match);
      }

      public function AssignOpponent(char:int, date:int, task:int):int
      {
         return this._context.career.AssignOpponent(char, date, task);
      }

      public function AssignPartner(char:int, task:int):int
      {
         return this._context.career.AssignPartner(char, task);
      }

      public function AssignReferee():int
      {
         return this._context.career.AssignReferee();
      }

      public function CastMatch(star:int, opponent:int):void
      {
         this._context.career.CastMatch(star, opponent);
      }

      public function AssignPromo():*
      {
         return this._context.promos.AssignPromo();
      }

      public function PromoUsed(promo:int):int
      {
         return this._context.promos.PromoUsed(promo);
      }

      public function TitleHolder(char:int):int
      {
         return this._context.career.TitleHolder(char);
      }

      public function DescribeTitle(char:int):String
      {
         return this._context.career.DescribeTitle(char);
      }

      public function TitleMatch(char:int, opponent:int):int
      {
         return this._context.career.TitleMatch(char, opponent);
      }

      public function NextFreeDate(date:int):int
      {
         return this._context.career.NextFreeDate(date);
      }

      public function LastResult():int
      {
         return this._context.career.LastResult();
      }

      public function MatchRecord(task:int):int
      {
         return this._context.career.MatchRecord(task);
      }

      public function OpponentHistory(char:int):int
      {
         return this._context.career.OpponentHistory(char);
      }

      public function LastOpponent():int
      {
         return this._context.career.LastOpponent();
      }

      public function RemoveOpponent(char:int):void
      {
         this._context.career.RemoveOpponent(char);
      }

      public function FindStreak():int
      {
         return this._context.career.FindStreak();
      }

      public function BookInterpromotional():void
      {
         this._context.career.BookInterpromotional();
      }

      public function DeactivateDevice(event:Event):void
      {
         this._context.input.DeactivateDevice(event);
      }

      public function ReactivateDevice(event:Event):void
      {
         this._context.input.ReactivateDevice(event);
      }

      public function TouchBegin(e:TouchEvent):void
      {
         this._context.input.TouchBegin(e);
      }

      public function TouchMove(e:TouchEvent):void
      {
         this._context.input.TouchMove(e);
      }

      public function TouchRelease(e:TouchEvent):void
      {
         this._context.input.TouchRelease(e);
      }

      public function FindGestures():void
      {
         this._context.input.FindGestures();
      }

      public function MousePress(event:MouseEvent):void
      {
         this._context.input.MousePress(event);
      }

      public function MouseRelease(event:MouseEvent):void
      {
         this._context.input.MouseRelease(event);
      }

      public function KeyPress(event:KeyboardEvent):void
      {
         this._context.input.KeyPress(event);
      }

      public function KeyRelease(event:KeyboardEvent):void
      {
         this._context.input.KeyRelease(event);
      }

      public function SetKeyStatus(k:*, num:*):void
      {
         this._context.input.SetKeyStatus(k, num);
      }

      public function GetInput(cyc:int):void
      {
         this._context.input.GetInput(cyc);
      }

      public function TranslateInput(cyc:int):void
      {
         this._context.input.TranslateInput(cyc);
      }

      public function ControlNewPlayer(cyc:int, newbie:int, role:int):void
      {
         this._context.input.ControlNewPlayer(cyc, newbie, role);
      }

      public function DirPressed(cyc:int):Boolean
      {
         return this._context.input.DirPressed(cyc);
      }

      public function ActionPressed(cyc:int):Boolean
      {
         return this._context.input.ActionPressed(cyc);
      }

      public function FindStruggle(cyc:int):int
      {
         return this._context.input.FindStruggle(cyc);
      }

      public function NearestPoint(sX:Number, sY:Number, tX:Number, tY:Number, points:int):int
      {
         return this._context.input.NearestPoint(sX, sY, tX, tY, points);
      }

      public function RequestAngle(cyc:int):int
      {
         return this._context.input.RequestAngle(cyc);
      }

      public function SwitchFocus(cyc:int, dir:int):void
      {
         this._context.input.SwitchFocus(cyc, dir);
      }

      public function PinViable(cyc:int, v:int):int
      {
         return this._context.backGroundMma.PinViable(cyc, v);
      }

      public function ControllerActivated(e:GameInputEvent):void
      {
         this._context.input.ControllerActivated(e);
      }

      public function ControllerRemoved(event:GameInputEvent):void
      {
         this._context.input.ControllerRemoved(event);
      }

      public function UpdateP1Gamepad(event:Event):void
      {
         this._context.input.UpdateP1Gamepad(event);
      }

      public function UpdateP2Gamepad(event:Event):void
      {
         this._context.input.UpdateP2Gamepad(event);
      }

      public function UpdateP3Gamepad(event:Event):void
      {
         this._context.input.UpdateP3Gamepad(event);
      }

      public function UpdateP4Gamepad(event:Event):void
      {
         this._context.input.UpdateP4Gamepad(event);
      }

      public function MapGamepad(cyc:int, controlID:String, controlValue:Number):void
      {
         this._context.input.MapGamepad(cyc, controlID, controlValue);
      }

      public function NavigateMenu():void
      {
         this._context.input.NavigateMenu();
      }

      public function FindNewOption(cyc:int, searchX:Number, searchY:Number):int
      {
         return this._context.input.FindNewOption(cyc, searchX, searchY);
      }

      public function ButtonPressed(port:int):int
      {
         return this._context.input.ButtonPressed(port);
      }

      public function ButtonBrowse(port:int, stick:int):int
      {
         return this._context.input.ButtonBrowse(port, stick);
      }

      public function LoadControlDiagram(page:int):void
      {
         this._context.input.LoadControlDiagram(page);
      }

      public function LoadVirtualControls():void
      {
         this._context.input.LoadVirtualControls();
      }

      public function VirtualInput(cyc:int):void
      {
         this._context.input.VirtualInput(cyc);
      }

      public function GamepadLogic():void
      {
         this._context.input.GamepadLogic();
      }

      public function AssignControls():void
      {
         this._context.input.AssignControls();
      }

      public function MapKeysToGamepad(port:int):void
      {
         this._context.input.MapKeysToGamepad(port);
      }

      public function GamepadInput(cyc:int, port:int):void
      {
         this._context.input.GamepadInput(cyc, port);
      }

      public function GetAnalog(port:int):Number
      {
         return this._context.input.GetAnalog(port);
      }

      public function LoadKeyPrompts():void
      {
         this._context.input.LoadKeyPrompts();
      }

      public function DisplayKeyPrompts():void
      {
         this._context.input.DisplayKeyPrompts();
      }

      public function AI(cyc:int):void
      {
         this._context.ai.AI(cyc);
      }

      public function FocViable(cyc:int):int
      {
         return this._context.ai.FocViable(cyc);
      }

      public function NearestOpponent(cyc:int):int
      {
         return this._context.ai.NearestOpponent(cyc);
      }

      public function AttackSensible(cyc:int, v:int):int
      {
         return this._context.ai.AttackSensible(cyc, v);
      }

      public function AvoidDQ(cyc:int):void
      {
         this._context.ai.AvoidDQ(cyc);
      }

      public function LoadingProgress(e:Event):void
      {
         this._context.boot.LoadingProgress(e);
      }

      public function ResourcesLoaded(e:Event):void
      {
         this._context.boot.ResourcesLoaded(e);
      }

      public function LoadCamera():void
      {
         this._context.render.LoadCamera();
      }

      public function ManageCamera():void
      {
         this._context.render.ManageCamera();
      }

      public function ClosestCamAngle(angleA:Number, angleB:Number):Number
      {
         return this._context.render.ClosestCamAngle(angleA, angleB);
      }

      public function CamViable(cyc:int):int
      {
         return this._context.render.CamViable(cyc);
      }

      public function TempFocus(cyc:int, tim:int):void
      {
         this._context.render.TempFocus(cyc, tim);
      }

      public function RenderScreen(e:Event):void
      {
         this._context.render.RenderScreen(e);
      }

      public function LoadLights():void
      {
         this._context.render.LoadLights();
      }

      public function ManageLighting():void
      {
         this._context.render.ManageLighting();
      }

      public function GenerateArena(fed:int):void
      {
         this._context.arena.GenerateArena(fed);
      }

      public function GenerateAttendance(fed:int):int
      {
         return this._context.arena.GenerateAttendance(fed);
      }

      public function SaveArena():void
      {
         this._context.persistence.SaveArena();
      }

      public function RestoreArena():void
      {
         this._context.persistence.RestoreArena();
      }

      public function BackupArena():void
      {
         this._context.persistence.BackupArena();
      }

      public function ArenaCosts():int
      {
         return this._context.arena.ArenaCosts();
      }

      public function LoadArena():void
      {
         this._context.arena.LoadArena();
      }

      public function SetupArena():void
      {
         this._context.arena.SetupArena();
      }

      public function SetupRing():void
      {
         this._context.arena.SetupRing();
      }

      public function ManageRing():void
      {
         this._context.arena.ManageRing();
      }

      public function ShakeRing(cyc:int, level:int):void
      {
         this._context.arena.ShakeRing(cyc, level);
      }

      public function MeasureBlocks():void
      {
         this._context.physics.MeasureBlocks();
      }

      public function InsideBlock(v:int, checkX:Number, checkZ:Number, offset:Number):int
      {
         return this._context.physics.InsideBlock(v, checkX, checkZ, offset);
      }

      public function EnforceBlocks(cyc:int):void
      {
         this._context.physics.EnforceBlocks(cyc);
      }

      public function WorldBlocks(cyc:int):void
      {
         this._context.physics.WorldBlocks(cyc);
      }

      public function PlatformBlocks(cyc:int):void
      {
         this._context.physics.PlatformBlocks(cyc);
      }

      public function InsideRing(checkX:Number, checkZ:Number, offset:Number):int
      {
         return this._context.physics.InsideRing(checkX, checkZ, offset);
      }

      public function BetweenRings(checkX:Number, checkZ:Number):int
      {
         return this._context.physics.BetweenRings(checkX, checkZ);
      }

      public function RingCentre(checkX:Number):Number
      {
         return this._context.physics.RingCentre(checkX);
      }

      public function InsideBarriers(checkX:Number, checkZ:Number, offset:Number):int
      {
         return this._context.physics.InsideBarriers(checkX, checkZ, offset);
      }

      public function FixLocation(cyc:int):void
      {
         this._context.physics.FixLocation(cyc);
      }

      public function MeasureCorners():void
      {
         this._context.arena.MeasureCorners();
      }

      public function TouchingCorner(checkX:Number, checkZ:Number, range:Number):int
      {
         return this._context.arena.TouchingCorner(checkX, checkZ, range);
      }

      public function NearestCorner(checkX:Number, checkZ:Number):int
      {
         return this._context.arena.NearestCorner(checkX, checkZ);
      }

      public function NearestOfCorners(optionA:int, optionB:int, optionC:int, checkX:Number, checkZ:Number):int
      {
         return this._context.arena.NearestOfCorners(optionA, optionB, optionC, checkX, checkZ);
      }

      public function TranslateDoubleCorner(oldCorner:int):int
      {
         return this._context.arena.TranslateDoubleCorner(oldCorner);
      }

      public function FindCornerSlumps(cyc:int, angle:Number):void
      {
         this._context.arena.FindCornerSlumps(cyc, angle);
      }

      public function CornerMoves(cyc:int):void
      {
         this._context.backGroundMma.CornerMoves(cyc);
      }

      public function CornerSync(corner:int, cyc:int, projectA:Number, projectRange:Number, tY:Number, angle:Number, transition:int):void
      {
         this._context.backGroundMma.CornerSync(corner, cyc, projectA, projectRange, tY, angle, transition);
      }

      public function RiskCornerLiftCounters(cyc:int, v:int):void
      {
         this._context.backGroundMma.RiskCornerLiftCounters(cyc, v);
      }

      public function RiskCornerKnockDown(cyc:int, v:int):void
      {
         this._context.backGroundMma.RiskCornerKnockDown(cyc, v);
      }

      public function MeasureRopes():void
      {
         this._context.arena.MeasureRopes();
      }

      public function SetupRopes():void
      {
         this._context.arena.SetupRopes();
      }

      public function ManageRopes():void
      {
         this._context.arena.ManageRopes();
      }

      public function InRopes(checkX:Number, checkZ:Number, range:Number):int
      {
         return this._context.arena.InRopes(checkX, checkZ, range);
      }

      public function TouchingRopes(cyc:int):int
      {
         return this._context.arena.TouchingRopes(cyc);
      }

      public function NearestRopes(checkX:Number, checkZ:Number):int
      {
         return this._context.arena.NearestRopes(checkX, checkZ);
      }

      public function RopeSegment(cyc:int, checkX:Number, checkZ:Number):int
      {
         return this._context.arena.RopeSegment(cyc, checkX, checkZ);
      }

      public function ApronBlocks(cyc:int):void
      {
         this._context.physics.ApronBlocks(cyc);
      }

      public function ConfineToRing(cyc:int, plat:int):void
      {
         this._context.physics.ConfineToRing(cyc, plat);
      }

      public function ApronViable(cyc:int, checkX:Number, checkZ:Number):int
      {
         return this._context.physics.ApronViable(cyc, checkX, checkZ);
      }

      public function TagViable(cyc:int):int
      {
         return this._context.match.TagViable(cyc);
      }

      public function TagCorner(team:int):int
      {
         return this._context.match.TagCorner(team);
      }

      public function TagPosition(team:int, checkX:Number, checkZ:Number):int
      {
         return this._context.match.TagPosition(team, checkX, checkZ);
      }

      public function FindTags(cyc:int):int
      {
         return this._context.match.FindTags(cyc);
      }

      public function SetupCage():void
      {
         this._context.arena.SetupCage();
      }

      public function ReorderCage(side:int):void
      {
         this._context.arena.ReorderCage(side);
      }

      public function ManageCage():void
      {
         this._context.arena.ManageCage();
      }

      public function ShakeCage(cyc:int, dir:int, level:int):void
      {
         this._context.arena.ShakeCage(cyc, dir, level);
      }

      public function CageClimbingAnims(cyc:int):void
      {
         this._context.anim.CageClimbingAnims(cyc);
      }

      public function RiskCageFall(cyc:int, chance:int):void
      {
         this._context.arena.RiskCageFall(cyc, chance);
      }

      public function CageDivide(cyc:int, v:int):int
      {
         return this._context.arena.CageDivide(cyc, v);
      }

      public function FindCageGap(cyc:int, side:int):int
      {
         return this._context.arena.FindCageGap(cyc, side);
      }

      public function ChangeCageDoors(newState:int):void
      {
         this._context.arena.ChangeCageDoors(newState);
      }

      public function LoadModelPaths():void
      {
         this._context.costumes.LoadModelPaths();
      }

      public function LoadTextures():void
      {
         this._context.costumes.LoadTextures();
      }

      public function CheckCostumeLimits(char:int, coz:int, limb:int):void
      {
         this._context.costumes.CheckCostumeLimits(char, coz, limb);
      }

      public function ApplyTexture(model:Pivot3D, texture:Texture3D, transparent:int):void
      {
         this._context.costumes.ApplyTexture(model, texture, transparent);
      }

      public function BrowsingCostumes():int
      {
         return this._context.costumes.BrowsingCostumes();
      }

      public function SameTexture(char:int, coz:int, sourceLimb:int, targetLimb:int):int
      {
         return this._context.costumes.SameTexture(char, coz, sourceLimb, targetLimb);
      }

      public function GetRace(char:int):int
      {
         return this._context.costumes.GetRace(char);
      }

      public function FindFlesh(char:int, coz:int, limb:int):int
      {
         return this._context.costumes.FindFlesh(char, coz, limb);
      }

      public function FindBareFeet(char:int, coz:int, limb:int):int
      {
         return this._context.costumes.FindBareFeet(char, coz, limb);
      }

      public function RacialShade(char:int, coz:int, limb:int):int
      {
         return this._context.costumes.RacialShade(char, coz, limb);
      }

      public function HairShade(hair:int):int
      {
         return this._context.costumes.HairShade(hair);
      }

      public function ChangeFilter(material:Shader3D, layer:int, r:Number, g:Number, b:Number):void
      {
         this._context.costumes.ChangeFilter(material, layer, r, g, b);
      }

      public function OffsetSkinTones(material:Shader3D, layer:int, char:int, coz:int):void
      {
         this._context.costumes.OffsetSkinTones(material, layer, char, coz);
      }

      public function OffsetSkinTone(materialValue:Number, skinValue:Number):Number
      {
         return this._context.costumes.OffsetSkinTone(materialValue, skinValue);
      }

      public function ApplyFleshColour(material:Shader3D, layer:int, char:int, coz:int, flesh:int):void
      {
         this._context.costumes.ApplyFleshColour(material, layer, char, coz, flesh);
      }

      public function ApplyCostume(cyc:int, char:int, coz:int):void
      {
         this._context.costumes.ApplyCostume(cyc, char, coz);
      }

      public function ApplyLimb(cyc:int, char:int, coz:int, limb:int):void
      {
         this._context.costumes.ApplyLimb(cyc, char, coz, limb);
      }

      public function ApplyFace(cyc:int, char:int):void
      {
         this._context.costumes.ApplyFace(cyc, char);
      }

      public function MouthOffset(c:int):Number
      {
         return this._context.costumes.MouthOffset(c);
      }

      public function ApplyHair(cyc:int, char:int, coz:int):void
      {
         this._context.costumes.ApplyHair(cyc, char, coz);
      }

      public function ApplyHeadwear(cyc:int, char:int, coz:int):void
      {
         this._context.costumes.ApplyHeadwear(cyc, char, coz);
      }

      public function BlackoutPortrait(char:int):int
      {
         return this._context.costumes.BlackoutPortrait(char);
      }

      public function UpdateCostume(cyc:int, char:int, coz:int):void
      {
         this._context.costumes.UpdateCostume(cyc, char, coz);
      }

      public function UpdateLimb(cyc:int, char:int, coz:int, limb:int):void
      {
         this._context.costumes.UpdateLimb(cyc, char, coz, limb);
      }

      public function UpdateHairstyle(cyc:int, char:int, coz:int):void
      {
         this._context.costumes.UpdateHairstyle(cyc, char, coz);
      }

      public function UpdateHeadwear(cyc:int, char:int, coz:int):void
      {
         this._context.costumes.UpdateHeadwear(cyc, char, coz);
      }

      public function UpdateModelVisibility(cyc:int, char:int, coz:int, limb:int):void
      {
         this._context.costumes.UpdateModelVisibility(cyc, char, coz, limb);
      }

      public function ToggleClothing(cyc:int, parentLimb:String, optionLimb:String, useOption:int):void
      {
         this._context.costumes.ToggleClothing(cyc, parentLimb, optionLimb, useOption);
      }

      public function GrimaceViable(cyc:int):int
      {
         return this._context.costumes.GrimaceViable(cyc);
      }

      public function FacialExpressions(cyc:int):void
      {
         this._context.costumes.FacialExpressions(cyc);
      }

      public function GenerateCharacter(char:int):void
      {
         this._context.charGen.GenerateCharacter(char);
      }

      public function GenerateStats(char:int):void
      {
         this._context.charGen.GenerateStats(char);
      }

      public function GenerateRelationships(char:int):void
      {
         this._context.charGen.GenerateRelationships(char);
      }

      public function GenerateGimmick(char:int, idol:int):void
      {
         this._context.charGen.GenerateGimmick(char, idol);
      }

      public function GenerateAttacks(char:int, idolize:int):void
      {
         this._context.charGen.GenerateAttacks(char, idolize);
      }

      public function GenerateMoves(char:int, idolize:int):void
      {
         this._context.charGen.GenerateMoves(char, idolize);
      }

      public function CopyCharacter(sourceChar:int, targetChar:int):void
      {
         this._context.charGen.CopyCharacter(sourceChar, targetChar);
      }

      public function CopyMoves(sourceChar:int, targetChar:int):void
      {
         this._context.charGen.CopyMoves(sourceChar, targetChar);
      }

      public function GenerateCostume(char:int, coz:int):void
      {
         this._context.charGen.GenerateCostume(char, coz);
      }

      public function GenerateHairStyle(char:int):void
      {
         this._context.charGen.GenerateHairStyle(char);
      }

      public function GenerateHairColour(char:int):void
      {
         this._context.charGen.GenerateHairColour(char);
      }

      public function GenerateBeard(char:int):void
      {
         this._context.charGen.GenerateBeard(char);
      }

      public function GenerateFace(char:int):void
      {
         this._context.charGen.GenerateFace(char);
      }

      public function GenerateHeadwear(char:int, coz:int):void
      {
         this._context.charGen.GenerateHeadwear(char, coz);
      }

      public function GenerateColour(char:int, coz:int, limb:int):void
      {
         this._context.charGen.GenerateColour(char, coz, limb);
      }

      public function GenderCompatible(char:int, coz:int, limb:int):int
      {
         return this._context.charGen.GenderCompatible(char, coz, limb);
      }

      public function MaskedFace(c:int):int
      {
         return this._context.charGen.MaskedFace(c);
      }

      public function WearReferee(char:int, coz:int):void
      {
         this._context.charGen.WearReferee(char, coz);
      }

      public function StripCostume(char:int, coz:int):void
      {
         this._context.charGen.StripCostume(char, coz);
      }

      public function CopyCostume(sourceChar:int, sourceCoz:int, targetChar:int, targetCoz:int, appearance:int):void
      {
         this._context.charGen.CopyCostume(sourceChar, sourceCoz, targetChar, targetCoz, appearance);
      }

      public function CopyCostumes(sourceChar:int, targetChar:int):void
      {
         this._context.charGen.CopyCostumes(sourceChar, targetChar);
      }

      public function CopyLimb(char:int, sourceCoz:int, sourceLimb:int, targetCoz:int, targetLimb:int):void
      {
         this._context.charGen.CopyLimb(char, sourceCoz, sourceLimb, targetCoz, targetLimb);
      }

      public function CopyColour(char:int, coz:int, sourceLimb:int, targetLimb:int):void
      {
         this._context.charGen.CopyColour(char, coz, sourceLimb, targetLimb);
      }

      public function ResetColour(char:int, coz:int, limb:int):void
      {
         this._context.charGen.ResetColour(char, coz, limb);
      }

      public function ConformToGender(char:int, coz:int):void
      {
         this._context.charGen.ConformToGender(char, coz);
      }

      public function FindCostumeChanges(char:int, old:int):int
      {
         return this._context.charGen.FindCostumeChanges(char, old);
      }

      public function LoadItems():void
      {
         this._context.arena.LoadItems();
      }

      public function SetupItems():void
      {
         this._context.arena.SetupItems();
      }

      public function ItemCycle():void
      {
         this._context.arena.ItemCycle();
      }

      public function MeasureItem(cyc:int):void
      {
         this._context.physics.MeasureItem(cyc);
      }

      public function RotateItemPoints(cyc:int, dir:int):void
      {
         this._context.physics.RotateItemPoints(cyc, dir);
      }

      public function InsideItem(v:int, checkX:Number, checkZ:Number, offset:Number):int
      {
         return this._context.physics.InsideItem(v, checkX, checkZ, offset);
      }

      public function NearestItem(cyc:int):int
      {
         return this._context.physics.NearestItem(cyc);
      }

      public function NearestItemSide(v:int, checkX:Number, checkZ:Number, includeAll:int):int
      {
         return this._context.physics.NearestItemSide(v, checkX, checkZ, includeAll);
      }

      public function ScalingItem(cyc:int):int
      {
         return this._context.physics.ScalingItem(cyc);
      }

      public function ItemBlocks(cyc:int):void
      {
         this._context.physics.ItemBlocks(cyc);
      }

      public function ExtraItemBlocks(cyc:int):void
      {
         this._context.physics.ExtraItemBlocks(cyc);
      }

      public function MountItem(cyc:int, plat:int):void
      {
         this._context.arena.MountItem(cyc, plat);
      }

      public function DropItem(cyc:int, angle:Number, travel:Number):void
      {
         this._context.arena.DropItem(cyc, angle, travel);
      }

      public function StackItem(cyc:int, ontop:int):void
      {
         this._context.arena.StackItem(cyc, ontop);
      }

      public function TopOfStack(cyc:int):int
      {
         return this._context.arena.TopOfStack(cyc);
      }

      public function BaseOfStack(cyc:int):int
      {
         return this._context.arena.BaseOfStack(cyc);
      }

      public function ResetItemStings(cyc:int):void
      {
         this._context.arena.ResetItemStings(cyc);
      }

      public function FindSmashes(cyc:int, impactY:Number, landing:int, includeHumans:int):void
      {
         this._context.physics.FindSmashes(cyc, impactY, landing, includeHumans);
      }

      public function ShakePlatform(cyc:int, risk:int):void
      {
         this._context.arena.ShakePlatform(cyc, risk);
      }

      public function BreakItem(cyc:int, v:int):void
      {
         this._context.arena.BreakItem(cyc, v);
      }

      public function RockItem(cyc:int, rockX:Number, rockZ:Number):void
      {
         this._context.arena.RockItem(cyc, rockX, rockZ);
      }

      public function ItemInteraction(cyc:int):void
      {
         this._context.arena.ItemInteraction(cyc);
      }

      public function LoadWeapons():void
      {
         this._context.arena.LoadWeapons();
      }

      public function LoadWeapon(cyc:int, specify:int):void
      {
         this._context.arena.LoadWeapon(cyc, specify);
      }

      public function SetupWeapons():void
      {
         this._context.arena.SetupWeapons();
      }

      public function WeaponCycle():void
      {
         this._context.arena.WeaponCycle();
      }

      public function NearestWeapon(cyc:int):int
      {
         return this._context.arena.NearestWeapon(cyc);
      }

      public function AcquireWeapon(cyc:int, w:int):void
      {
         this._context.arena.AcquireWeapon(cyc, w);
      }

      public function AcquireWeaponToHand(cyc:int, w:int, preferLeft:Boolean = false):void
      {
         this._context.arena.AcquireWeaponToHand(cyc, w, preferLeft);
      }

      public function ReattachDualWeapons(cyc:int):void
      {
         this._context.arena.ReattachDualWeapons(cyc);
      }

      public function DropHandWeapon(cyc:int, hand:int, risk:int):void
      {
         this._context.arena.DropHandWeapon(cyc, hand, risk);
      }

      public function BindWeapon(cyc:int, v:int):void
      {
         this._context.arena.BindWeapon(cyc, v);
      }

      public function DropViable(cyc:int):int
      {
         return this._context.arena.DropViable(cyc);
      }

      public function DropWeapon(cyc:int, risk:int):void
      {
         this._context.arena.DropWeapon(cyc, risk);
      }

      public function RockWeapon(cyc:int, rockX:Number, rockZ:Number):void
      {
         this._context.arena.RockWeapon(cyc, rockX, rockZ);
      }

      public function WeaponBlocks(cyc:int):void
      {
         this._context.physics.WeaponBlocks(cyc);
      }

      public function WeaponImpact(cyc:int, v:int, bodyPart:int, level:Number):void
      {
         this._context.arena.WeaponImpact(cyc, v, bodyPart, level);
      }

      public function WeaponInteraction(cyc:int):void
      {
         this._context.arena.WeaponInteraction(cyc);
      }

      public function CareerPromos():void
      {
         this._context.promos.CareerPromos();
      }

      public function LoadSpeechBubble():void
      {
         this._context.promos.LoadSpeechBubble();
      }

      public function ManagePromos():void
      {
         this._context.promos.ManagePromos();
      }

      public function DisplayPromo():void
      {
         this._context.promos.DisplayPromo();
      }

      public function TriggerPromo(promo:int):void
      {
         this._context.promos.TriggerPromo(promo);
      }

      public function CastActors(promo:int):void
      {
         this._context.promos.CastActors(promo);
      }

      public function FindActor(cyc:int):int
      {
         return this._context.promos.FindActor(cyc);
      }

      public function MakeSpeech(cyc:int, v:int, expression:int, gesture:int):*
      {
         return this._context.promos.MakeSpeech(cyc, v, expression, gesture);
      }

      public function GetNewPromoGesture():void
      {
         this._context.promos.GetNewPromoGesture();
      }

      public function SwitchAllegiance(char:int, newAllegiance:int):void
      {
         this._context.promos.SwitchAllegiance(char, newAllegiance);
      }

      public function RiskTurn(char:int, v:int):void
      {
         this._context.promos.RiskTurn(char, v);
      }

      public function FindStrength(char:int, v:int):int
      {
         return this._context.promos.FindStrength(char, v);
      }

      public function FindContractStrength(char:int, v:int):int
      {
         return this._context.promos.FindContractStrength(char, v);
      }

      public function TutorialTriggers():void
      {
         this._context.promos.TutorialTriggers();
      }

      public function TutorialPromos():void
      {
         this._context.promos.TutorialPromos();
      }

      public function TrainingScripts():void
      {
         this._context.promos.TrainingScripts();
      }

      public function TrainingAnims(cyc:int):void
      {
         this._context.anim.TrainingAnims(cyc);
      }

      public function UpdateTrainingSpeed(transition:int):int
      {
         return this._context.anim.UpdateTrainingSpeed(transition);
      }

      public function TrainingEffects(char:int):void
      {
         this._context.promos.TrainingEffects(char);
      }

      public function TrainingSideEffects(char:int, stat:int):void
      {
         this._context.promos.TrainingSideEffects(char, stat);
      }

      public function SpontaneousPromos():void
      {
         this._context.promos.SpontaneousPromos();
      }

      public function PostMatchAngles():void
      {
         this._context.promos.PostMatchAngles();
      }

      public function RiskMatch(char:int, opponent:int, date:int, risk:int):void
      {
         this._context.career.RiskMatch(char, opponent, date, risk);
      }

      public function ResetMatch():void
      {
         this._context.match.ResetMatch();
      }

      public function GetMatchRules(match:int):void
      {
         this._context.match.GetMatchRules(match);
      }

      public function CheckCast():void
      {
         this._context.match.CheckCast();
      }

      public function GenerateMatchSize(fed:int, match:int):int
      {
         return this._context.match.GenerateMatchSize(fed, match);
      }

      public function ChangeMatchSize(size:int):void
      {
         this._context.match.ChangeMatchSize(size);
      }

      public function AddGimmick(gimmick:int):void
      {
         this._context.match.AddGimmick(gimmick);
      }

      public function ConsistentRules():void
      {
         this._context.match.ConsistentRules();
      }

      public function GenerateExhibition(fed:int):void
      {
         this._context.match.GenerateExhibition(fed);
      }

      public function DescribeMatch():String
      {
         return this._context.match.DescribeMatch();
      }

      public function DescribeGimmick():String
      {
         return this._context.match.DescribeGimmick();
      }

      public function FindTitleInCast():int
      {
         return this._context.match.FindTitleInCast();
      }

      public function DescribeRules(line:int):String
      {
         return this._context.match.DescribeRules(line);
      }

      public function ManageEntrance(cyc:*):void
      {
         this._context.match.ManageEntrance(cyc);
      }

      public function ManageMatch():void
      {
         this._context.match.ManageMatch();
      }

      public function PersonalScoreKeeping(cyc:int):void
      {
         this._context.match.PersonalScoreKeeping(cyc);
      }

      public function RefViable(cyc:int):int
      {
         return this._context.match.RefViable(cyc);
      }

      public function AutoRef(cyc:int):void
      {
         this._context.match.AutoRef(cyc);
      }

      public function RiskDQ(cyc:int, v:int):void
      {
         this._context.match.RiskDQ(cyc, v);
      }

      public function LegalMan(cyc:int):int
      {
         return this._context.match.LegalMan(cyc);
      }

      public function GetNewLegal(cyc:int, newbie:int):int
      {
         return this._context.match.GetNewLegal(cyc, newbie);
      }

      public function FallsCount(cyc:int):int
      {
         return this._context.match.FallsCount(cyc);
      }

      public function DeclareFall(cyc:int, v:int):void
      {
         this._context.match.DeclareFall(cyc, v);
      }

      public function EndMatch(cyc:int):void
      {
         this._context.match.EndMatch(cyc);
      }

      public function CauseChaos(chaos:int):void
      {
         this._context.match.CauseChaos(chaos);
      }

      public function DisplayLabels(cyc:int):void
      {
         this._context.match.DisplayLabels(cyc);
      }

      public function RestartMatch():void
      {
         this._context.match.RestartMatch();
      }

      public function DisplayClock():void
      {
         this._context.match.DisplayClock();
      }

      public function ReadCard(card:int, segment:int):void
      {
         this._context.match.ReadCard(card, segment);
      }

      public function DescribeSegment(n:int, winner:int):void
      {
         this._context.match.DescribeSegment(n, winner);
      }

      public function UpdateLoadingDescription():void
      {
         this._context.match.UpdateLoadingDescription();
      }

      public function ShowPromos():void
      {
         this._context.promos.ShowPromos();
      }

      public function ResetCard():void
      {
         this._context.match.ResetCard();
      }

      public function ResetSegment(cyc:int):void
      {
         this._context.match.ResetSegment(cyc);
      }

      public function CountSegments():int
      {
         return this._context.match.CountSegments();
      }

      public function InitialRatings():void
      {
         this._context.match.InitialRatings();
      }

      public function MonitorEntertainment():void
      {
         this._context.match.MonitorEntertainment();
      }

      public function ToggleRatingsDisplay(display:int):void
      {
         this._context.match.ToggleRatingsDisplay(display);
      }

      public function FindClose():void
      {
         this._context.match.FindClose();
      }

      public function FindChemistry():void
      {
         this._context.match.FindChemistry();
      }

      public function FindChaos():int
      {
         return this._context.match.FindChaos();
      }

      public function GetMatchRating(score:int):int
      {
         return this._context.match.GetMatchRating(score);
      }

      public function GetShowScore():int
      {
         return this._context.match.GetShowScore();
      }

      public function GetShowRating(score:int):int
      {
         return this._context.match.GetShowRating(score);
      }

      public function RatingReaction(rating:int, vol:Number):void
      {
         this._context.audio.RatingReaction(rating, vol);
      }

      public function ApplyShowRating(fed:int, score:int):void
      {
         this._context.match.ApplyShowRating(fed, score);
      }

      public function SaveCard():void
      {
         this._context.persistence.SaveCard();
      }

      public function SimulateResult():void
      {
         this._context.match.SimulateResult();
      }

      public function UpdateTVListings():void
      {
         this._context.career.UpdateTVListings();
      }

      public function RankTVShows():void
      {
         this._context.career.RankTVShows();
      }

      public function SaveCharts():void
      {
         this._context.persistence.SaveCharts();
      }

      public function SaveDefaultChars():void
      {
         this._context.persistence.SaveDefaultChars();
      }

      public function LoadDefaultChars():void
      {
         this._context.persistence.LoadDefaultChars();
      }

      public function LoadedDefaultChars(event:Event):void
      {
         this._context.persistence.LoadedDefaultChars(event);
      }

      public function LoadDeviceChars():void
      {
         this._context.persistence.LoadDeviceChars();
      }

      public function SaveDeviceChars(char:int):void
      {
         this._context.persistence.SaveDeviceChars(char);
      }

      public function SaveDeviceChar(char:int):void
      {
         this._context.persistence.SaveDeviceChar(char);
      }

      public function LoadProfile(char:int, displayX:int, displayY:int, includeFed:int, includePortrait:int, includeContract:int):void
      {
         this._context.screens.LoadProfile(char, displayX, displayY, includeFed, includePortrait, includeContract);
      }

      public function UpdateProfile(char:int):void
      {
         this._context.screens.UpdateProfile(char);
      }

      public function UpdateProfilePortrait(cyc:int, newChar:int):void
      {
         this._context.screens.UpdateProfilePortrait(cyc, newChar);
      }

      public function FindBestChar(promotion:int, category:int):int
      {
         return this._context.career.FindBestChar(promotion, category);
      }

      public function ChangeWeight(char:int, changer:int):void
      {
         this._context.career.ChangeWeight(char, changer);
      }

      public function SaveDefaultRosters():void
      {
         this._context.persistence.SaveDefaultRosters();
      }

      public function LoadDefaultRosters():void
      {
         this._context.persistence.LoadDefaultRosters();
      }

      public function LoadedDefaultRosters(event:Event):void
      {
         this._context.persistence.LoadedDefaultRosters(event);
      }

      public function LoadDeviceRosters():void
      {
         this._context.persistence.LoadDeviceRosters();
      }

      public function SaveDeviceRosters():void
      {
         this._context.persistence.SaveDeviceRosters();
      }

      public function GenerateRosters():void
      {
         this._context.career.GenerateRosters();
      }

      public function MoveChar(char:int, newFed:int):void
      {
         this._context.career.MoveChar(char, newFed);
      }

      public function FindTopFed():int
      {
         return this._context.career.FindTopFed();
      }

      public function FindWorstFed():int
      {
         return this._context.career.FindWorstFed();
      }

      public function UpdateFedProfile(cyc:int):void
      {
         this._context.career.UpdateFedProfile(cyc);
      }

      public function FedAverage(cyc:int, stat:int):int
      {
         return this._context.career.FedAverage(cyc, stat);
      }

      public function CountRatio(cyc:int, allegiance:int):int
      {
         return this._context.career.CountRatio(cyc, allegiance);
      }

      public function CountGender(cyc:int, gender:int):int
      {
         return this._context.career.CountGender(cyc, gender);
      }

      public function CountWages(cyc:int):int
      {
         return this._context.career.CountWages(cyc);
      }

      public function ResetCast():void
      {
         this._context.match.ResetCast();
      }

      public function FindCharacter(char:int):int
      {
         return this._context.match.FindCharacter(char);
      }

      public function FindInCast(char:int):int
      {
         return this._context.match.FindInCast(char);
      }

      public function AddExtras():void
      {
         this._context.match.AddExtras();
      }

      public function AddIntruder(specify:int):void
      {
         this._context.match.AddIntruder(specify);
      }

      public function IncludeHuman():int
      {
         return this._context.match.IncludeHuman();
      }

      public function LoadPlayers():void
      {
         this._context.anim.LoadPlayers();
      }

      public function LoadPlayer(cyc:int):void
      {
         this._context.anim.LoadPlayer(cyc);
      }

      public function SetupPlayers(no_entitys:int):void
      {
         this._context.anim.SetupPlayers(no_entitys);
      }

      public function SetupPlayer(cyc:int):void
      {
         this._context.anim.SetupPlayer(cyc);
      }

      public function PlayerCycle(init:int):void
      {
         this._context.anim.PlayerCycle(init);
      }

      public function RenderPlayer(cyc:int, init:int):void
      {
         this._context.render.RenderPlayer(cyc, init);
      }

      public function PostUpdateEffects(e:Event):void
      {
         this._context.render.PostUpdateEffects(e);
      }

      public function PointHead(cyc:int, v:int):void
      {
         this._context.anim.PointHead(cyc, v);
      }

      public function Counterpart(cyc:int):int
      {
         return this._context.anim.Counterpart(cyc);
      }

      public function MonitorStatus(cyc:int):*
      {
         return this._context.strikes.MonitorStatus(cyc);
      }

      public function LoadHealthMeter(id:int, cyc:int, displayX:int, displayY:int):void
      {
         this._context.match.LoadHealthMeter(id, cyc, displayX, displayY);
      }

      public function UpdateHealthMeter(id:int, cyc:int):void
      {
         this._context.match.UpdateHealthMeter(id, cyc);
      }

      public function DisplayMeters():void
      {
         this._context.match.DisplayMeters();
      }

      public function BlockViable(cyc:int, v:int):int
      {
         return this._context.physics.BlockViable(cyc, v);
      }

      public function PlayerBlocks(cyc:int):void
      {
         this._context.physics.PlayerBlocks(cyc);
      }

      public function Facing(cyc:int, tX:Number, tZ:Number, range:Number):int
      {
         return this._context.strikes.Facing(cyc, tX, tZ, range);
      }

      public function Advance(cyc:int, angle:Number, distance:Number):void
      {
         this._context.physics.Advance(cyc, angle, distance);
      }

      public function LimbX(cyc:int, limb:int):Number
      {
         return this._context.render.LimbX(cyc, limb);
      }

      public function LimbY(cyc:int, limb:int):Number
      {
         return this._context.render.LimbY(cyc, limb);
      }

      public function LimbZ(cyc:int, limb:int):Number
      {
         return this._context.render.LimbZ(cyc, limb);
      }

      public function ScreenX(entity:Pivot3D):Number
      {
         return this._context.render.ScreenX(entity);
      }

      public function ScreenY(entity:Pivot3D):Number
      {
         return this._context.render.ScreenY(entity);
      }

      public function RiskHeadDamage(cyc:int, risk:int):void
      {
         this._context.strikes.RiskHeadDamage(cyc, risk);
      }

      public function RiskInjury(cyc:int, bodyPart:int, risk:int):void
      {
         this._context.strikes.RiskInjury(cyc, bodyPart, risk);
      }

      public function RemovePlayer(cyc:int):void
      {
         this._context.anim.RemovePlayer(cyc);
      }

      public function LoadAnimations():void
      {
         this._context.anim.LoadAnimations();
      }

      public function TranslateAnimFileID(fileNumber:int):int
      {
         return this._context.anim.TranslateAnimFileID(fileNumber);
      }

      public function LoadTauntData():void
      {
         this._context.anim.LoadTauntData();
      }

      public function ManageAnimations(cyc:int):void
      {
         this._context.anim.ManageAnimations(cyc);
      }

      public function ChangeAnim(cyc:int, anim:int):void
      {
         this._context.anim.ChangeAnim(cyc, anim);
      }

      public function TranslateTransition(transition:int):int
      {
         return this._context.anim.TranslateTransition(transition);
      }

      public function TurnViable(cyc:int):int
      {
         return this._context.anim.TurnViable(cyc);
      }

      public function TauntViable(cyc:int):int
      {
         return this._context.anim.TauntViable(cyc);
      }

      public function TriggerTaunt(cyc:int, requestAnim:int):void
      {
         this._context.anim.TriggerTaunt(cyc, requestAnim);
      }

      public function ApplyTauntToLimb(cyc:int, limb:int, anim:int, transition:int):void
      {
         this._context.anim.ApplyTauntToLimb(cyc, limb, anim, transition);
      }

      public function GetTaunt(array:Array):int
      {
         return this._context.anim.GetTaunt(array);
      }

      public function CorrectPosture(cyc:int, stance:int):int
      {
         return this._context.anim.CorrectPosture(cyc, stance);
      }

      public function GetWalk(cyc:int):void
      {
         this._context.anim.GetWalk(cyc);
      }

      public function ChangeMeetingPosture(cyc:int):void
      {
         this._context.anim.ChangeMeetingPosture(cyc);
      }

      public function ChangeSittingPosture(cyc:int):void
      {
         this._context.anim.ChangeSittingPosture(cyc);
      }

      public function ClimbingAnims(cyc:int):void
      {
         this._context.anim.ClimbingAnims(cyc);
      }

      public function EntryBlock(cyc:int):int
      {
         return this._context.physics.EntryBlock(cyc);
      }

      public function ExitBlock(cyc:int):int
      {
         return this._context.physics.ExitBlock(cyc);
      }

      public function ShadowTransition(cyc:int, startTim:int, transition:int):void
      {
         this._context.anim.ShadowTransition(cyc, startTim, transition);
      }

      public function FindCornerClimbing(cyc:int):void
      {
         this._context.anim.FindCornerClimbing(cyc);
      }

      public function FindCornerDismounts(cyc:int):void
      {
         this._context.anim.FindCornerDismounts(cyc);
      }

      public function DismountToRightApron(cyc:int, corner:int):void
      {
         this._context.anim.DismountToRightApron(cyc, corner);
      }

      public function DismountToLeftApron(cyc:int, corner:int):void
      {
         this._context.anim.DismountToLeftApron(cyc, corner);
      }

      public function FindRollOuts(cyc:int):void
      {
         this._context.anim.FindRollOuts(cyc);
      }

      public function CreateSpace(cyc:int, plat:int, travelA:Number, range:Number):void
      {
         this._context.anim.CreateSpace(cyc, plat, travelA, range);
      }

      public function KnockOffPlatform(cyc:int, plat:int):void
      {
         this._context.anim.KnockOffPlatform(cyc, plat);
      }

      public function FallAnims(cyc:int):void
      {
         this._context.anim.FallAnims(cyc);
      }

      public function LandingAnims(cyc:int):void
      {
         this._context.anim.LandingAnims(cyc);
      }

      public function LyingStates(cyc:int):void
      {
         this._context.anim.LyingStates(cyc);
      }

      public function CollapseViable(cyc:int):int
      {
         return this._context.anim.CollapseViable(cyc);
      }

      public function TriggerFall(cyc:int):void
      {
         this._context.anim.TriggerFall(cyc);
      }

      public function SellBackFall(cyc:int):void
      {
         this._context.anim.SellBackFall(cyc);
      }

      public function SellFrontFall(cyc:int):void
      {
         this._context.anim.SellFrontFall(cyc);
      }

      public function SellBackLanding(seller:int):int
      {
         return this._context.anim.SellBackLanding(seller);
      }

      public function ChangePose(cyc:int, anim:int):void
      {
         this._context.anim.ChangePose(cyc, anim);
      }

      public function SellViable(cyc:int, side:int):int
      {
         return this._context.anim.SellViable(cyc, side);
      }

      public function SellPain(cyc:int, area:int):void
      {
         this._context.anim.SellPain(cyc, area);
      }

      public function RemoveSelling(cyc:int, risk:int):void
      {
         this._context.anim.RemoveSelling(cyc, risk);
      }

      public function GetUp(cyc:int, prefer:int):void
      {
         this._context.anim.GetUp(cyc, prefer);
      }

      public function TriggerGroundTaunt(cyc:int):void
      {
         this._context.anim.TriggerGroundTaunt(cyc);
      }

      public function FindFallOuts(cyc:int, travelA:Number, startTim:int, chance:int):void
      {
         this._context.anim.FindFallOuts(cyc, travelA, startTim, chance);
      }

      public function FrontMoves(cyc:int):void
      {
         this._context.frontGrapple.FrontMoves(cyc);
      }

      public function InstantMoves(cyc:int, v:int):void
      {
         this._context.frontGrapple.InstantMoves(cyc, v);
      }

      public function TriggerMoves(cyc:int, v:int):void
      {
         this._context.frontGrapple.TriggerMoves(cyc, v);
      }

      public function ExecuteMove(cyc:int, v:int, moveAnim:int, startTim:int):void
      {
         this._context.frontGrapple.ExecuteMove(cyc, v, moveAnim, startTim);
      }

      public function SyncMove(cyc:int, v:int, projectA:Number, projectRange:Number, cycA:Number, vA:Number, transition:int):void
      {
         this._context.frontGrapple.SyncMove(cyc, v, projectA, projectRange, cycA, vA, transition);
      }

      public function CentreSync(cyc:int, v:int, range:Number, transition:int):void
      {
         this._context.frontGrapple.CentreSync(cyc, v, range, transition);
      }

      public function DirectMove(cyc:int, offsetA:Number, speed:Number):void
      {
         this._context.frontGrapple.DirectMove(cyc, offsetA, speed);
      }

      public function MoveTravel(cyc:int, v:int, angle:Number, travel:Number):void
      {
         this._context.frontGrapple.MoveTravel(cyc, v, angle, travel);
      }

      public function SizeDifference(cyc:int, v:int):Number
      {
         return this._context.frontGrapple.SizeDifference(cyc, v);
      }

      public function RiskStruggle(cyc:int, v:int, style:int, risk:int, rewind:int):void
      {
         this._context.frontGrapple.RiskStruggle(cyc, v, style, risk, rewind);
      }

      public function RiskReversal(cyc:int, v:int, risk:int):void
      {
         this._context.frontGrapple.RiskReversal(cyc, v, risk);
      }

      public function RiskCounter(cyc:int, v:int, risk:int, newAnim:int, newTim:int, newAngle:Number):void
      {
         this._context.frontGrapple.RiskCounter(cyc, v, risk, newAnim, newTim, newAngle);
      }

      public function BreakMove(cyc:int, v:int, style:int, risk:int):void
      {
         this._context.frontGrapple.BreakMove(cyc, v, style, risk);
      }

      public function BreakEffects(cyc:int):void
      {
         this._context.frontGrapple.BreakEffects(cyc);
      }

      public function ThrowOut(v:int, travelA:Number, fallA:Number, range:Number, fall:int):void
      {
         this._context.frontGrapple.ThrowOut(v, travelA, fallA, range, fall);
      }

      public function MoveImpact(cyc:int, v:int, style:int, level:int, weapon:Number):void
      {
         this._context.frontGrapple.MoveImpact(cyc, v, style, level, weapon);
      }

      public function MoveAttack(cyc:int, v:int, style:int, pain:Number, weapon:Number):void
      {
         this._context.frontGrapple.MoveAttack(cyc, v, style, pain, weapon);
      }

      public function PrematureFinisher(cyc:int):int
      {
         return this._context.frontGrapple.PrematureFinisher(cyc);
      }

      public function FrontMovesA(cyc:int):void
      {
         this._context.frontGrapple.FrontMovesA(cyc);
      }

      public function RiskPutLowCounters(cyc:int, v:int):void
      {
         this._context.frontGrapple.RiskPutLowCounters(cyc, v);
      }

      public function RiskDipLowCounters(cyc:int, v:int):void
      {
         this._context.frontGrapple.RiskDipLowCounters(cyc, v);
      }

      public function RiskBellyCounters(cyc:int, v:int):void
      {
         this._context.frontGrapple.RiskBellyCounters(cyc, v);
      }

      public function FrontMovesB(cyc:int):void
      {
         this._context.frontGrapple.FrontMovesB(cyc);
      }

      public function FrontMovesC(cyc:int):void
      {
         this._context.frontGrapple.FrontMovesC(cyc);
      }

      public function FrontMovesD(cyc:int):void
      {
         this._context.frontGrapple.FrontMovesD(cyc);
      }

      public function RiskLeapCounters(cyc:int, v:int):void
      {
         this._context.frontGrapple.RiskLeapCounters(cyc, v);
      }

      public function RiskGoOverheadCounters(cyc:int, v:int):void
      {
         this._context.frontGrapple.RiskGoOverheadCounters(cyc, v);
      }

      public function RiskPutOverheadCounters(cyc:int, v:int):void
      {
         this._context.frontGrapple.RiskPutOverheadCounters(cyc, v);
      }

      public function RiskHighHugCounters(cyc:int, v:int):void
      {
         this._context.frontGrapple.RiskHighHugCounters(cyc, v);
      }

      public function TeamMoves(cyc:int):void
      {
         this._context.frontGrapple.TeamMoves(cyc);
      }

      public function TeamSync(cyc:int, v:int, projectA:Number, projectRange:Number, angle:Number, transition:int):void
      {
         this._context.frontGrapple.TeamSync(cyc, v, projectA, projectRange, angle, transition);
      }

      public function GetTeamMove(cyc:int, a:int):int
      {
         return this._context.frontGrapple.GetTeamMove(cyc, a);
      }

      public function BackMoves(cyc:int):void
      {
         this._context.backGroundMma.BackMoves(cyc);
      }

      public function TriggerBackMoves(cyc:int, v:int):void
      {
         this._context.backGroundMma.TriggerBackMoves(cyc, v);
      }

      public function RiskCountersToRear(cyc:int, v:int):void
      {
         this._context.backGroundMma.RiskCountersToRear(cyc, v);
      }

      public function RiskCountersFromRear(cyc:int, v:int):void
      {
         this._context.backGroundMma.RiskCountersFromRear(cyc, v);
      }

      public function GroundMoves(cyc:int):void
      {
         this._context.backGroundMma.GroundMoves(cyc);
      }

      public function TriggerGroundMoves(cyc:int, v:int, bodyPart:int):void
      {
         this._context.backGroundMma.TriggerGroundMoves(cyc, v, bodyPart);
      }

      public function SeamlessHold(cyc:int, v:int, newAnim:int, newTim:int, newAngle:Number, chance:int):void
      {
         this._context.backGroundMma.SeamlessHold(cyc, v, newAnim, newTim, newAngle, chance);
      }

      public function HoldEffects(cyc:int, v:int, dir:Number, travel:Number, sway:int, transition:int, power:int, weapon:int):void
      {
         this._context.backGroundMma.HoldEffects(cyc, v, dir, travel, sway, transition, power, weapon);
      }

      public function ReleaseHold(cyc:int, v:int, risk:int):void
      {
         this._context.backGroundMma.ReleaseHold(cyc, v, risk);
      }

      public function ReleaseHoldEffects(cyc:int, v:int, abort:int):void
      {
         this._context.backGroundMma.ReleaseHoldEffects(cyc, v, abort);
      }

      public function ApplyMovePin(cyc:int, v:int, guaranteed:int):void
      {
         this._context.backGroundMma.ApplyMovePin(cyc, v, guaranteed);
      }

      public function ReleasePin(cyc:int, v:int):int
      {
         return this._context.backGroundMma.ReleasePin(cyc, v);
      }

      public function NearestPinSide(cyc:int, v:int):int
      {
         return this._context.backGroundMma.NearestPinSide(cyc, v);
      }

      public function SyncPin(cyc:int, v:int, projectA:Number, projectRange:Number, cycA:Number, transition:int):void
      {
         this._context.backGroundMma.SyncPin(cyc, v, projectA, projectRange, cycA, transition);
      }

      public function MMAMoves(cyc:int):void
      {
         this._context.backGroundMma.MMAMoves(cyc);
      }

      public function MMAMove(anim:int):int
      {
         return this._context.backGroundMma.MMAMove(anim);
      }

      public function MMAStrikeHold(anim:int):int
      {
         return this._context.backGroundMma.MMAStrikeHold(anim);
      }

      public function NearestGrapplePoint(cyc:int, v:int, directions:int):int
      {
         return this._context.backGroundMma.NearestGrapplePoint(cyc, v, directions);
      }

      public function DirectHold(activeA:Number, anchorA:Number, directions:int):int
      {
         return this._context.backGroundMma.DirectHold(activeA, anchorA, directions);
      }

      public function HoldPoint(activeA:Number, anchorA:Number):int
      {
         return this._context.backGroundMma.HoldPoint(activeA, anchorA);
      }

      public function FindHoldExits(cyc:int, v:int):int
      {
         return this._context.backGroundMma.FindHoldExits(cyc, v);
      }

      public function GetHoldInput(cyc:int):int
      {
         return this._context.backGroundMma.GetHoldInput(cyc);
      }

      public function FindHoldStrikes(cyc:int, v:int):int
      {
         return this._context.backGroundMma.FindHoldStrikes(cyc, v);
      }

      public function AnimateHoldStrikes(cyc:int, v:int):void
      {
         this._context.backGroundMma.AnimateHoldStrikes(cyc, v);
      }

      public function TransitionEffects(cyc:int, v:int, tumble:int):void
      {
         this._context.backGroundMma.TransitionEffects(cyc, v, tumble);
      }

      public function AttackAnims(cyc:int):void
      {
         this._context.strikes.AttackAnims(cyc);
      }

      public function AttackViable(cyc:int):int
      {
         return this._context.strikes.AttackViable(cyc);
      }

      public function GrabViable(cyc:int):int
      {
         return this._context.strikes.GrabViable(cyc);
      }

      public function MidAttack(cyc:int):int
      {
         return this._context.strikes.MidAttack(cyc);
      }

      public function AimLevel(cyc:int, v:int):int
      {
         return this._context.strikes.AimLevel(cyc, v);
      }

      public function SelectAttack(cyc:int, v:int, level:int):int
      {
         return this._context.strikes.SelectAttack(cyc, v, level);
      }

      public function GetAttackRange(anim:int):int
      {
         return this._context.strikes.GetAttackRange(anim);
      }

      public function GetAttackSpeed(stat:int):int
      {
         return this._context.strikes.GetAttackSpeed(stat);
      }

      public function CockAttack(cyc:int, minTim:int, travel:Number):void
      {
         this._context.strikes.CockAttack(cyc, minTim, travel);
      }

      public function FindImpacts(cyc:int, sweetSpot:int, range:Number, impactY:Number, pain:Number, weapon:Number):void
      {
         this._context.physics.FindImpacts(cyc, sweetSpot, range, impactY, pain, weapon);
      }

      public function ImpactChecks(cyc:int, v:int):void
      {
         this._context.physics.ImpactChecks(cyc, v);
      }

      public function HitReaction(cyc:int, contact:int):void
      {
         this._context.strikes.HitReaction(cyc, contact);
      }

      public function GetSellSequence(cyc:int, anim:int):void
      {
         this._context.strikes.GetSellSequence(cyc, anim);
      }

      public function DoubleImpact(cyc:int, v:int):void
      {
         this._context.strikes.DoubleImpact(cyc, v);
      }

      public function RiskParry(cyc:int, v:int):void
      {
         this._context.strikes.RiskParry(cyc, v);
      }

      public function TriggerAttackMoves(cyc:int, v:int):void
      {
         this._context.strikes.TriggerAttackMoves(cyc, v);
      }

      public function GetDT(cyc:int, pain:int):int
      {
         return this._context.strikes.GetDT(cyc, pain);
      }

      public function AddDT(pain:int):int
      {
         return this._context.strikes.AddDT(pain);
      }

      public function CrushAnims(cyc:int):void
      {
         this._context.strikes.CrushAnims(cyc);
      }

      public function RisingImmunity(cyc:int):int
      {
         return this._context.strikes.RisingImmunity(cyc);
      }

      public function FindGroundImpacts(cyc:int, range:Number, spread:Number, impactY:Number, pain:Number, weapon:Number):void
      {
         this._context.physics.FindGroundImpacts(cyc, range, spread, impactY, pain, weapon);
      }

      public function LyingContact(cyc:int, checkX:Number, checkZ:Number, range:Number):int
      {
         return this._context.physics.LyingContact(cyc, checkX, checkZ, range);
      }

      public function LyingOrientation(cyc:int):int
      {
         return this._context.physics.LyingOrientation(cyc);
      }

      public function GroundReaction(cyc:int, contact:int):void
      {
         this._context.strikes.GroundReaction(cyc, contact);
      }

      public function AttackFall(cyc:int, vol:Number, dir:int):void
      {
         this._context.strikes.AttackFall(cyc, vol, dir);
      }

      public function SellSentonLanding(cyc:int, flatten:int = 0):void
      {
         this._context.strikes.SellSentonLanding(cyc, flatten);
      }

      public function FlyingAnims(cyc:int):void
      {
         this._context.strikes.FlyingAnims(cyc);
      }

      public function FlyViable(cyc:int):int
      {
         return this._context.strikes.FlyViable(cyc);
      }

      public function PerchedMovement(cyc:int):void
      {
         this._context.strikes.PerchedMovement(cyc);
      }

      public function ResetStings(cyc:int):void
      {
         this._context.strikes.ResetStings(cyc);
      }

      public function CheckLanding(cyc:int):void
      {
         this._context.physics.CheckLanding(cyc);
      }

      public function ClearLanding(cyc:int, checkX:Number, checkZ:Number, offset:Number):int
      {
         return this._context.physics.ClearLanding(cyc, checkX, checkZ, offset);
      }

      public function RedirectFlight(cyc:int):void
      {
         this._context.physics.RedirectFlight(cyc);
      }

      public function FlightPhysics(cyc:int):void
      {
         this._context.physics.FlightPhysics(cyc);
      }

      public function FindFlyingImpacts(cyc:int, range:Number, impactY:Number, pain:Number, weapon:Number):void
      {
         this._context.physics.FindFlyingImpacts(cyc, range, impactY, pain, weapon);
      }

      public function RideVictim(cyc:int, v:int, elevation:Number):void
      {
         this._context.strikes.RideVictim(cyc, v, elevation);
      }

      public function FindMeetings():void
      {
         this._context.meetings.FindMeetings();
      }

      public function FindOfficeMeetings():void
      {
         this._context.meetings.FindOfficeMeetings();
      }

      public function FindWrestlerMeetings():void
      {
         this._context.meetings.FindWrestlerMeetings();
      }

      public function FindMatchMeetings():void
      {
         this._context.meetings.FindMatchMeetings();
      }

      public function PrepareTopic():void
      {
         this._context.meetings.PrepareTopic();
      }

      public function GetMeetingCostume(cyc:int):void
      {
         this._context.charGen.GetMeetingCostume(cyc);
      }

      public function PrepareMeeting():void
      {
         this._context.meetings.PrepareMeeting();
      }

      public function MeetingScripts():void
      {
         this._context.meetings.MeetingScripts();
      }

      public function NextStage(newStage:int):void
      {
         this._context.meetings.NextStage(newStage);
      }

      public function ChangeAttitude(char:int, attitude:int, happiness:int):void
      {
         this._context.meetings.ChangeAttitude(char, attitude, happiness);
      }

      public function FindBoardMeetings():void
      {
         this._context.meetings.FindBoardMeetings();
      }

      public function FindStaffMeetings():void
      {
         this._context.meetings.FindStaffMeetings();
      }

      public function FindBookedMatchMeetings():void
      {
         this._context.meetings.FindBookedMatchMeetings();
      }

      public function PrepareBookingTopic():void
      {
         this._context.meetings.PrepareBookingTopic();
      }

      public function BookingMeetingScripts():void
      {
         this._context.meetings.BookingMeetingScripts();
      }

      public function RecruitmentMeetings():void
      {
         this._context.meetings.RecruitmentMeetings();
      }

      public function GetManagerVerdict():void
      {
         this._context.meetings.GetManagerVerdict();
      }

      public function GetPartnerVerdict():void
      {
         this._context.meetings.GetPartnerVerdict();
      }

      public function GetManagerCut(char:int):int
      {
         return this._context.meetings.GetManagerCut(char);
      }

      public function BookStable():void
      {
         this._context.meetings.BookStable();
      }

      public function ResetRelationship(char:int, v:int):void
      {
         this._context.career.ResetRelationship(char, v);
      }

      public function FormTeam(char:int, v:int):void
      {
         this._context.career.FormTeam(char, v);
      }

      public function BecomeFriends(char:int, v:int, real:int):void
      {
         this._context.career.BecomeFriends(char, v, real);
      }

      public function BecomeEnemies(char:int, v:int, real:int):void
      {
         this._context.career.BecomeEnemies(char, v, real);
      }

      public function ConsistentRelationships(char:int, real:int):void
      {
         this._context.career.ConsistentRelationships(char, real);
      }

      public function FindFriendship(char:int, v:int, real:int):int
      {
         return this._context.career.FindFriendship(char, v, real);
      }

      public function FindRivalry(char:int, v:int, real:int):int
      {
         return this._context.career.FindRivalry(char, v, real);
      }

      public function FindCorruption(ref:int, cyc:int, v:int):int
      {
         return this._context.career.FindCorruption(ref, cyc, v);
      }

      public function ArrangeMatchScripts():void
      {
         this._context.meetings.ArrangeMatchScripts();
      }

      public function DisplayContractVariable(id:int, clip:TextField, offsetY:Number):void
      {
         this._context.screens.DisplayContractVariable(id, clip, offsetY);
      }

      public function GimmickCompatible(gimmick:int, fed:int):int
      {
         return this._context.career.GimmickCompatible(gimmick, fed);
      }

      public function GetMatchVerdict():void
      {
         this._context.meetings.GetMatchVerdict();
      }

      public function CareerMissions():void
      {
         this._context.career.CareerMissions();
      }

      public function BookingMissions():void
      {
         this._context.career.BookingMissions();
      }

      public function FindContractOffers():void
      {
         this._context.career.FindContractOffers();
      }

      public function ContractContext():void
      {
         this._context.career.ContractContext();
      }

      public function PrepareContract():void
      {
         this._context.career.PrepareContract();
      }

      public function ContractScripts():void
      {
         this._context.career.ContractScripts();
      }

      public function StatAverage(char:int, bias:int):int
      {
         return this._context.career.StatAverage(char, bias);
      }

      public function PhysicalAverage(char:int):int
      {
         return this._context.career.PhysicalAverage(char);
      }

      public function CalculateWorth(char:int):int
      {
         return this._context.career.CalculateWorth(char);
      }

      public function ContractFilter(sum:int, contractLength:int, promotion:int):int
      {
         return this._context.career.ContractFilter(sum, contractLength, promotion);
      }

      public function ClauseEntitled(char:int, clause:int, promotion:int):int
      {
         return this._context.career.ClauseEntitled(char, clause, promotion);
      }

      public function ClauseFilter(char:int, sum:int, clauseA:int, clauseB:int, clauseC:int, promotion:int):int
      {
         return this._context.career.ClauseFilter(char, sum, clauseA, clauseB, clauseC, promotion);
      }

      public function GetContractVerdict(char:int):void
      {
         this._context.career.GetContractVerdict(char);
      }

      public function PushLuck(decrement:int):void
      {
         this._context.career.PushLuck(decrement);
      }

      public function DealChanged():int
      {
         return this._context.career.DealChanged();
      }

      public function GenerateContract(char:int):void
      {
         this._context.career.GenerateContract(char);
      }

      public function FindContractMeetings():void
      {
         this._context.career.FindContractMeetings();
      }

      public function BookingContractContext():void
      {
         this._context.career.BookingContractContext();
      }

      public function PrepareBookingContract():void
      {
         this._context.career.PrepareBookingContract();
      }

      public function BookingContractScripts():void
      {
         this._context.career.BookingContractScripts();
      }

      public function SaleMeeting():void
      {
         this._context.career.SaleMeeting();
      }

      public function GetBookingContractVerdict(char:int):void
      {
         this._context.career.GetBookingContractVerdict(char);
      }

      public function AdvanceDate():void
      {
         this._context.career.AdvanceDate();
      }

      public function FindWeeklyNews():void
      {
         this._context.career.FindWeeklyNews();
      }

      public function FindMatchNews():void
      {
         this._context.career.FindMatchNews();
      }

      public function AddEvent(char:int, newsEvent:int):void
      {
         this._context.career.AddEvent(char, newsEvent);
      }

      public function UnreportEvent(char:int):void
      {
         this._context.career.UnreportEvent(char);
      }

      public function NewsCycle():void
      {
         this._context.career.NewsCycle();
      }

      public function UpdateArticle():void
      {
         this._context.career.UpdateArticle();
      }

      public function ResetOldStats(char:int):void
      {
         this._context.career.ResetOldStats(char);
      }

      public function ResetNewStats(char:int):void
      {
         this._context.career.ResetNewStats(char);
      }

      public function CheckStatLimits(char:int):void
      {
         this._context.career.CheckStatLimits(char);
      }

      public function PursueInt(currentValue:int, targetValue:int, transition:int, min:int):int
      {
         return MathUtils.PursueInt(currentValue, targetValue, transition, min);
      }

      public function PursueStat(current:int, target:int, limit:int):int
      {
         return StatMath.PursueStat(current, target, limit);
      }

      public function ApplyInjury(char:int, limb:int, degree:int):*
      {
         return this._context.career.ApplyInjury(char, limb, degree);
      }

      public function FindUnderdog(cyc:int, v:int):int
      {
         return this._context.career.FindUnderdog(cyc, v);
      }

      public function FindSquash():int
      {
         return this._context.career.FindSquash();
      }

      public function WinEffects(char:int, win:int):void
      {
         this._context.career.WinEffects(char, win);
      }

      public function TradeReactions(char:int):void
      {
         this._context.career.TradeReactions(char);
      }

      public function LoaderScreen(event:Event):*
      {
         return this._context.screens.LoaderScreen(event);
      }

      public function TitleScreen(event:Event):void
      {
         this._context.screens.TitleScreen(event);
      }

      public function UpdatePurchaseDisplay():void
      {
         this._context.platform.UpdatePurchaseDisplay();
      }

      public function OptionsScreen(event:Event):void
      {
         this._context.screens.OptionsScreen(event);
      }

      public function DisplayScreen(event:Event):void
      {
         this._context.screens.DisplayScreen(event);
      }

      public function PurchaseScreen(event:Event):void
      {
         this._context.screens.PurchaseScreen(event);
      }

      public function CrossoverScreen(event:Event):void
      {
         this._context.screens.CrossoverScreen(event);
      }

      public function CardSelectScreen(event:Event):void
      {
         this._context.screens.CardSelectScreen(event);
      }

      public function CardScreen(event:Event):void
      {
         this._context.screens.CardScreen(event);
      }

      public function AddRow(size:int):void
      {
         this._context.screens.AddRow(size);
      }

      public function RosterSelectScreen(event:Event):void
      {
         this._context.screens.RosterSelectScreen(event);
      }

      public function SelectFed(cyc:int):void
      {
         this._context.screens.SelectFed(cyc);
      }

      public function CharSelectScreen(event:Event):void
      {
         this._context.screens.CharSelectScreen(event);
      }

      public function BindChampIcons(char:int, displayX:int, displayY:int):*
      {
         return this._context.screens.BindChampIcons(char, displayX, displayY);
      }

      public function SelectCharacter(char:int):void
      {
         this._context.screens.SelectCharacter(char);
      }

      public function MatchSetupScreen(event:Event):void
      {
         this._context.screens.MatchSetupScreen(event);
      }

      public function ChangeTab(newPage:int):void
      {
         this._context.screens.ChangeTab(newPage);
      }

      public function UpdateTabs():void
      {
         this._context.screens.UpdateTabs();
      }

      public function DrawMatchText():void
      {
         this._context.screens.DrawMatchText();
      }

      public function SearchScreen(event:Event):void
      {
         this._context.screens.SearchScreen(event);
      }

      public function UpdateSearchResults():void
      {
         this._context.screens.UpdateSearchResults();
      }

      public function NewDateScreen(event:Event):void
      {
         this._context.screens.NewDateScreen(event);
      }

      public function NewsScreen(event:Event):void
      {
         this._context.screens.NewsScreen(event);
      }

      public function CalendarScreen(event:Event):void
      {
         this._context.screens.CalendarScreen(event);
      }

      public function ReviewScreen(event:Event):void
      {
         this._context.screens.ReviewScreen(event);
      }

      public function FinanceScreen(event:Event):void
      {
         this._context.screens.FinanceScreen(event);
      }

      public function CalculateFinances():void
      {
         this._context.career.CalculateFinances();
      }

      public function UpdateFinances():void
      {
         this._context.career.UpdateFinances();
      }

      public function ChartsScreen(event:Event):void
      {
         this._context.screens.ChartsScreen(event);
      }

      public function GameScreen(event:Event):void
      {
         this._context.screens.GameScreen(event);
      }

      public function EditScreen(event:Event):void
      {
         this._context.screens.EditScreen(event);
      }

      public function TrainingScreen(event:Event):void
      {
         this._context.screens.TrainingScreen(event);
      }

      public function MeetingScreen(event:Event):void
      {
         this._context.screens.MeetingScreen(event);
      }

      public function ContractScreen(event:Event):void
      {
         this._context.screens.ContractScreen(event);
      }

      public function ArrangeMatchScreen(event:Event):void
      {
         this._context.screens.ArrangeMatchScreen(event);
      }

      public function FramerScreen(event:Event):void
      {
         this._context.screens.FramerScreen(event);
      }

      public function DelayScreen(event:Event):void
      {
         this._context.screens.DelayScreen(event);
      }

      public function FrontMovesE(cyc:int):void
      {
         this._context.frontGrapple.FrontMovesE(cyc);
      }

      public function FrontMovesF(cyc:int):void
      {
         this._context.frontGrapple.FrontMovesF(cyc);
      }

      public function frame3():*
      {
         return this._context.boot.frame3();
      }

      public function frame4():*
      {
         return this._context.boot.frame4();
      }

      public function frame5():*
      {
         return this._context.boot.frame5();
      }

      public function frame6():*
      {
         return this._context.boot.frame6();
      }

      public function frame7():*
      {
         return this._context.boot.frame7();
      }

      public function frame8():*
      {
         return this._context.boot.frame8();
      }

      public function frame9():*
      {
         return this._context.boot.frame9();
      }

      public function frame10():*
      {
         return this._context.boot.frame10();
      }

      public function frame11():*
      {
         return this._context.boot.frame11();
      }

      public function frame12():*
      {
         return this._context.boot.frame12();
      }

      public function frame13():*
      {
         return this._context.boot.frame13();
      }

      public function frame14():*
      {
         return this._context.boot.frame14();
      }

      public function frame15():*
      {
         return this._context.boot.frame15();
      }

      public function frame16():*
      {
         return this._context.boot.frame16();
      }

      public function frame17():*
      {
         return this._context.boot.frame17();
      }

      public function frame18():*
      {
         return this._context.boot.frame18();
      }

      public function frame19():*
      {
         return this._context.boot.frame19();
      }

      public function frame20():*
      {
         return this._context.boot.frame20();
      }

      public function frame21():*
      {
         return this._context.boot.frame21();
      }

      public function frame22():*
      {
         return this._context.boot.frame22();
      }

      public function frame23():*
      {
         return this._context.boot.frame23();
      }

      public function frame24():*
      {
         return this._context.boot.frame24();
      }

      public function frame25():*
      {
         return this._context.boot.frame25();
      }

      public function frame26():*
      {
         return this._context.boot.frame26();
      }

      public function frame27():*
      {
         return this._context.boot.frame27();
      }

      public function frame1():*
      {
         return this._context.boot.frame1();
      }

      public function frame2():*
      {
         return this._context.boot.frame2();
      }

      public function GetNoArena():int
      {
         return this._context.arena.GetNoArena();
      }

      public function GetArenaType():int
      {
         return this._context.arena.GetArenaType();
      }

      public function GetArenaCompany():int
      {
         return this._context.arena.GetArenaCompany();
      }

      public function GetNoNameplate():int
      {
         return this._context.arena.GetNoNameplate();
      }

      public function LoadXMLData():void
      {
         this._context.boot.LoadXMLData();
      }

      public function onXMLLoadComplete(event:Event):void
      {
         this._context.boot.onXMLLoadComplete(event);
      }

      public function GetEntranceGearCount(gearType:String):int
      {
         return this._context.charGen.GetEntranceGearCount(gearType);
      }
   }
}
