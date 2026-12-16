package wr3d.persistence
{
   import flash.events.Event;
   import flash.filesystem.File;
   import flash.net.SharedObject;
   import flash.net.URLRequest;

   /**
    * Concrete persistence, SharedObject storage, and default file I/O subsystem for WR3D.
    *
    * Delegates host state access through an injected host reference so
    * MainTimeline remains thin while preserving exact save/load behavior.
    */
   public class SaveManager implements ISaveManager
   {
      private var _host:Object;

      public function SaveManager(host:Object)
      {
         this._host = host;
      }

      public function LoadSystem():void
      {
         trace("Loading system");
         var saveFile:SharedObject = SharedObject.getLocal("System");
         if (saveFile.data.gamVersion != null)
         {
            this._host.gamOldVersion = saveFile.data.gamVersion;
         }
         saveFile.data.gamVersion = this._host.gamVersion;
         if (saveFile.data.gamBootCount == null)
         {
            this._host.gamBootCount = 1;
         }
         else
         {
            this._host.gamBootCount = saveFile.data.gamBootCount;
            this._host.gamBootCount += 1;
         }
         saveFile.data.gamBootCount = this._host.gamBootCount;
         saveFile.flush();
         if (saveFile.data.gamPaid == null)
         {
            saveFile.data.gamPaid = new Array();
         }
         if (saveFile.data.gamPaid[1] > this._host.gamPaid[1])
         {
            this._host.gamPaid[1] = saveFile.data.gamPaid[1];
         }
         if (saveFile.data.gamPaid[2] > this._host.gamPaid[2])
         {
            this._host.gamPaid[2] = saveFile.data.gamPaid[2];
         }
         if (saveFile.data.gamCrossoverOffered != null)
         {
            this._host.gamCrossoverOffered = saveFile.data.gamCrossoverOffered;
         }
         if (saveFile.data.gamWrestler != null)
         {
            this._host.gamWrestler = saveFile.data.gamWrestler;
            trace("Restoring wrestling career " + this._host.gamWrestler);
         }
         if (saveFile.data.gamBooker != null)
         {
            this._host.gamBooker = saveFile.data.gamBooker;
            trace("Restoring wrestling career " + this._host.gamBooker);
         }
      }

      public function SaveSystem():void
      {
         var saveFile:SharedObject = null;
         if (this._host.optRestore > 0)
         {
            trace("Saving system");
            saveFile = SharedObject.getLocal("System");
            saveFile.data.gamPaid[1] = this._host.gamPaid[1];
            saveFile.data.gamPaid[2] = this._host.gamPaid[2];
            saveFile.data.gamCrossoverOffered = this._host.gamCrossoverOffered;
            saveFile.data.gamWrestler = this._host.gamWrestler;
            trace("Saving wrestling career " + this._host.gamWrestler);
            saveFile.data.gamBooker = this._host.gamBooker;
            trace("Saving booking career " + this._host.gamBooker);
            saveFile.flush();
         }
      }

      public function LoadOptions():void
      {
         trace("Loading options");
         var saveFile:SharedObject = SharedObject.getLocal("Options");
         if (saveFile.data.optControl != null)
         {
            this._host.optControl = saveFile.data.optControl;
         }
         if (saveFile.data.optLevel != null)
         {
            this._host.optLevel = saveFile.data.optLevel;
         }
         if (saveFile.data.optLength != null)
         {
            this._host.optLength = saveFile.data.optLength;
         }
         if (saveFile.data.optFrameRate != null)
         {
            this._host.optFrameRate = saveFile.data.optFrameRate;
         }
         if (saveFile.data.optReferees != null)
         {
            this._host.optReferees = saveFile.data.optReferees;
         }
         if (saveFile.data.optManagers != null)
         {
            this._host.optManagers = saveFile.data.optManagers;
         }
         if (saveFile.data.optIntruders != null)
         {
            this._host.optIntruders = saveFile.data.optIntruders;
         }
         if (saveFile.data.optEntrances != null)
         {
            this._host.optEntrances = saveFile.data.optEntrances;
         }
         if (saveFile.data.optTagControl != null)
         {
            this._host.optTagControl = saveFile.data.optTagControl;
         }
         if (saveFile.data.optMusicVol != null)
         {
            this._host.optMusicVol = saveFile.data.optMusicVol;
         }
         if (saveFile.data.optTraining != null)
         {
            this._host.optTraining = saveFile.data.optTraining;
         }
         if (saveFile.data.optCastLimit != null)
         {
            this._host.optCastLimit = saveFile.data.optCastLimit;
         }
         if (saveFile.data.optModels != null)
         {
            this._host.optModels = saveFile.data.optModels;
         }
         if (saveFile.data.optShadows != null)
         {
            this._host.optShadows = saveFile.data.optShadows;
         }
         if (saveFile.data.optCameraShake != null)
         {
            this._host.optCameraShake = saveFile.data.optCameraShake;
         }
         if (saveFile.data.optItemLimit != null)
         {
            this._host.optItemLimit = saveFile.data.optItemLimit;
         }
         if (saveFile.data.optRopes != null)
         {
            this._host.optRopes = saveFile.data.optRopes;
         }
         if (saveFile.data.optCrowd != null)
         {
            this._host.optCrowd = saveFile.data.optCrowd;
         }
         if (saveFile.data.optLabels != null)
         {
            this._host.optLabels = saveFile.data.optLabels;
         }
         if (saveFile.data.optMeters != null)
         {
            this._host.optMeters = saveFile.data.optMeters;
         }
         if (saveFile.data.optButtonSize != null)
         {
            this._host.optButtonSize = saveFile.data.optButtonSize;
         }
         if (saveFile.data.optKeyPrompts != null)
         {
            this._host.optKeyPrompts = saveFile.data.optKeyPrompts;
         }
         if (saveFile.data.optLight != null)
         {
            this._host.optLight = saveFile.data.optLight;
         }
         if (saveFile.data.gamTutorialProgress != null)
         {
            this._host.gamTutorialProgress = saveFile.data.gamTutorialProgress;
         }
         if (this._host.optDevice == 2 || this._host.optDevice == 4)
         {
            if (saveFile.data.optVideosOK != null && saveFile.data.optVideosOK != 0)
            {
               this._host.optVideosOK = saveFile.data.optVideosOK;
            }
         }
         if (saveFile.data.camDefaultFoc != null)
         {
            this._host.camDefaultFoc = saveFile.data.camDefaultFoc;
         }
         if (saveFile.data.camDefaultType != null)
         {
            this._host.camDefaultType = saveFile.data.camDefaultType;
         }
         if (saveFile.data.camMagnify != null)
         {
            this._host.camMagnify = saveFile.data.camMagnify;
         }
         if (saveFile.data.camLevel != null)
         {
            this._host.camLevel = saveFile.data.camLevel;
         }
         if (saveFile.data.camCageLogic != null)
         {
            this._host.camCageLogic = saveFile.data.camCageLogic;
         }
         if (this._host.optControl == 1)
         {
            if (this._host.optDevice == 5 || this._host.padType[this._host.cyc] == 4)
            {
               this._host.optControl = 2;
            }
         }
      }

      public function SaveOptions():void
      {
         trace("Saving options");
         var saveFile:SharedObject = SharedObject.getLocal("Options");
         saveFile.data.optControl = this._host.optControl;
         saveFile.data.optTagControl = this._host.optTagControl;
         saveFile.data.optLevel = this._host.optLevel;
         saveFile.data.optLength = this._host.optLength;
         saveFile.data.optFrameRate = this._host.optFrameRate;
         saveFile.data.optReferees = this._host.optReferees;
         saveFile.data.optManagers = this._host.optManagers;
         saveFile.data.optIntruders = this._host.optIntruders;
         saveFile.data.optEntrances = this._host.optEntrances;
         saveFile.data.optMusicVol = this._host.optMusicVol;
         saveFile.data.optTraining = this._host.optTraining;
         saveFile.data.optCastLimit = this._host.optCastLimit;
         saveFile.data.optModels = this._host.optModels;
         saveFile.data.optShadows = this._host.optShadows;
         saveFile.data.optCameraShake = this._host.optCameraShake;
         saveFile.data.optItemLimit = this._host.optItemLimit;
         saveFile.data.optRopes = this._host.optRopes;
         saveFile.data.optCrowd = this._host.optCrowd;
         saveFile.data.optLabels = this._host.optLabels;
         saveFile.data.optMeters = this._host.optMeters;
         saveFile.data.optButtonSize = this._host.optButtonSize;
         saveFile.data.optKeyPrompts = this._host.optKeyPrompts;
         saveFile.data.optLight = this._host.optLight;
         saveFile.data.gamTutorialProgress = this._host.gamTutorialProgress;
         if ((this._host.optDevice == 2 || this._host.optDevice == 4) && this._host.optVideosOK != 0)
         {
            saveFile.data.optVideosOK = this._host.optVideosOK;
         }
         saveFile.data.camDefaultFoc = this._host.camDefaultFoc;
         saveFile.data.camDefaultType = this._host.camDefaultType;
         saveFile.data.camMagnify = this._host.camMagnify;
         saveFile.data.camLevel = this._host.camLevel;
         saveFile.data.camCageLogic = this._host.camCageLogic;
         saveFile.flush();
      }

      public function LoadProgress():void
      {
         var saveFile:SharedObject = null;
         var cyc:int = 0;
         trace("Loading progress");
         if (this._host.gamMode == 2)
         {
            saveFile = SharedObject.getLocal("Booking");
         }
         else
         {
            saveFile = SharedObject.getLocal("Career");
         }
         if (saveFile.data.gamBank != null)
         {
            this._host.gamBank = saveFile.data.gamBank;
         }
         if (saveFile.data.gamBankMilestone != null)
         {
            this._host.gamBankMilestone = saveFile.data.gamBankMilestone;
         }
         if (saveFile.data.gamManagerCut != null)
         {
            this._host.gamManagerCut = saveFile.data.gamManagerCut;
         }
         if (saveFile.data.gamCostumeChanges != null)
         {
            this._host.gamCostumeChanges = saveFile.data.gamCostumeChanges;
         }
         if (saveFile.data.eFatality != null)
         {
            this._host.eFatality = saveFile.data.eFatality;
         }
         if (saveFile.data.gamDate != null)
         {
            this._host.gamDate = saveFile.data.gamDate;
         }
         if (saveFile.data.gamYear != null)
         {
            this._host.gamYear = saveFile.data.gamYear;
         }
         if (saveFile.data.gamStartYear != null)
         {
            this._host.gamStartYear = saveFile.data.gamStartYear;
         }
         if (saveFile.data.gamSchedule == null)
         {
            saveFile.data.gamSchedule = new Array();
         }
         if (saveFile.data.gamMatch == null)
         {
            saveFile.data.gamMatch = new Array();
         }
         if (saveFile.data.gamMatchSize == null)
         {
            saveFile.data.gamMatchSize = new Array();
         }
         if (saveFile.data.gamGimmick == null)
         {
            saveFile.data.gamGimmick = new Array();
         }
         if (saveFile.data.gamPromo == null)
         {
            saveFile.data.gamPromo = new Array();
         }
         if (saveFile.data.gamPromoPerspective == null)
         {
            saveFile.data.gamPromoPerspective = new Array();
         }
         if (saveFile.data.gamPromoVariable == null)
         {
            saveFile.data.gamPromoVariable = new Array();
         }
         if (saveFile.data.gamOpponent == null)
         {
            saveFile.data.gamOpponent = new Array();
         }
         if (saveFile.data.gamResult == null)
         {
            saveFile.data.gamResult = new Array();
         }
         if (this._host.gamMode == 2)
         {
            if (saveFile.data.gamDraw == null)
            {
               saveFile.data.gamDraw = new Array();
            }
            if (saveFile.data.gamCity == null)
            {
               saveFile.data.gamCity = new Array();
            }
            if (saveFile.data.gamBestMatchScore == null)
            {
               saveFile.data.gamBestMatchScore = new Array();
            }
            if (saveFile.data.gamBestMatchChar == null)
            {
               saveFile.data.gamBestMatchChar = new Array();
            }
            if (saveFile.data.gamBestMatchDescribe == null)
            {
               saveFile.data.gamBestMatchDescribe = new Array();
            }
         }
         for (this._host.date = 1; this._host.date <= 48; ++this._host.date)
         {
            if (saveFile.data.gamSchedule[this._host.date] != null)
            {
               this._host.gamSchedule[this._host.date] = saveFile.data.gamSchedule[this._host.date];
            }
            if (saveFile.data.gamMatch[this._host.date] != null)
            {
               this._host.gamMatch[this._host.date] = saveFile.data.gamMatch[this._host.date];
            }
            if (saveFile.data.gamMatchSize[this._host.date] != null)
            {
               this._host.gamMatchSize[this._host.date] = saveFile.data.gamMatchSize[this._host.date];
            }
            if (saveFile.data.gamGimmick[this._host.date] != null)
            {
               this._host.gamGimmick[this._host.date] = saveFile.data.gamGimmick[this._host.date];
            }
            if (saveFile.data.gamPromo[this._host.date] != null)
            {
               this._host.gamPromo[this._host.date] = saveFile.data.gamPromo[this._host.date];
            }
            if (saveFile.data.gamPromoPerspective[this._host.date] != null)
            {
               this._host.gamPromoPerspective[this._host.date] = saveFile.data.gamPromoPerspective[this._host.date];
            }
            if (saveFile.data.gamPromoVariable[this._host.date] != null)
            {
               this._host.gamPromoVariable[this._host.date] = saveFile.data.gamPromoVariable[this._host.date];
            }
            if (saveFile.data.gamOpponent[this._host.date] != null)
            {
               this._host.gamOpponent[this._host.date] = saveFile.data.gamOpponent[this._host.date];
            }
            if (saveFile.data.gamResult[this._host.date] != null)
            {
               this._host.gamResult[this._host.date] = saveFile.data.gamResult[this._host.date];
            }
            if (this._host.gamMode == 2)
            {
               if (saveFile.data.gamDraw[this._host.date] != null)
               {
                  this._host.gamDraw[this._host.date] = saveFile.data.gamDraw[this._host.date];
               }
               if (saveFile.data.gamCity[this._host.date] != null)
               {
                  this._host.gamCity[this._host.date] = saveFile.data.gamCity[this._host.date];
               }
               if (saveFile.data.gamBestMatchScore[this._host.date] != null)
               {
                  this._host.gamBestMatchScore[this._host.date] = saveFile.data.gamBestMatchScore[this._host.date];
               }
               if (saveFile.data.gamBestMatchChar[this._host.date] != null)
               {
                  this._host.gamBestMatchChar[this._host.date] = saveFile.data.gamBestMatchChar[this._host.date];
               }
               if (saveFile.data.gamBestMatchDescribe[this._host.date] != null)
               {
                  this._host.gamBestMatchDescribe[this._host.date] = saveFile.data.gamBestMatchDescribe[this._host.date];
               }
            }
         }
         if (saveFile.data.gamMission != null)
         {
            this._host.gamMission = saveFile.data.gamMission;
         }
         if (saveFile.data.gamTarget != null)
         {
            this._host.gamTarget = saveFile.data.gamTarget;
         }
         if (saveFile.data.gamDeadline != null)
         {
            this._host.gamDeadline = saveFile.data.gamDeadline;
         }
         if (saveFile.data.gamAttendance != null)
         {
            this._host.gamAttendance = saveFile.data.gamAttendance;
         }
         if (saveFile.data.gamTicket != null)
         {
            this._host.gamTicket = saveFile.data.gamTicket;
         }
         if (saveFile.data.gamArena == null)
         {
            saveFile.data.gamArena = new Array();
         }
         if (this._host.gamMode == 2 && saveFile.data.gamOldArena == null)
         {
            saveFile.data.gamOldArena = new Array();
         }
         for (this._host.count = 0; this._host.count <= this._host.arenaParts; ++this._host.count)
         {
            if (saveFile.data.gamArena[this._host.count] != null)
            {
               this._host.gamArena[this._host.count] = saveFile.data.gamArena[this._host.count];
            }
            if (this._host.gamMode == 2 && saveFile.data.gamOldArena[this._host.count] != null)
            {
               this._host.gamOldArena[this._host.count] = saveFile.data.gamOldArena[this._host.count];
            }
         }
         if (saveFile.data.gamBlackOut != null)
         {
            this._host.gamBlackOut = saveFile.data.gamBlackOut;
         }
         if (saveFile.data.gamProduction != null)
         {
            this._host.gamProduction = saveFile.data.gamProduction;
         }
         if (saveFile.data.gamRights == null)
         {
            saveFile.data.gamRights = new Array();
         }
         for (this._host.count = 1; this._host.count <= this._host.no_rights; ++this._host.count)
         {
            this._host.gamRights[this._host.count] = 0;
            if (saveFile.data.gamRights[this._host.count] != null)
            {
               this._host.gamRights[this._host.count] = saveFile.data.gamRights[this._host.count];
            }
         }
         if (this._host.gamMode == 2)
         {
            if (saveFile.data.segScore == null)
            {
               saveFile.data.segScore = new Array();
            }
            if (saveFile.data.segHardcore == null)
            {
               saveFile.data.segHardcore = new Array();
            }
            if (saveFile.data.segChar == null)
            {
               saveFile.data.segChar = new Array();
            }
            if (saveFile.data.segTime == null)
            {
               saveFile.data.segTime = new Array();
            }
            if (saveFile.data.segDescription == null)
            {
               saveFile.data.segDescription = new Array();
            }
            if (saveFile.data.segCardText == null)
            {
               saveFile.data.segCardText = new Array();
            }
            if (saveFile.data.segCardHighlight == null)
            {
               saveFile.data.segCardHighlight = new Array();
            }
            for (cyc = 1; cyc <= 10; cyc++)
            {
               if (saveFile.data.segScore[cyc] != null)
               {
                  this._host.segScore[cyc] = saveFile.data.segScore[cyc];
               }
               if (saveFile.data.segHardcore[cyc] != null)
               {
                  this._host.segHardcore[cyc] = saveFile.data.segHardcore[cyc];
               }
               if (saveFile.data.segChar[cyc] != null)
               {
                  this._host.segChar[cyc] = saveFile.data.segChar[cyc];
               }
               if (saveFile.data.segTime[cyc] != null)
               {
                  this._host.segTime[cyc] = saveFile.data.segTime[cyc];
               }
               if (saveFile.data.segDescription[cyc] != null)
               {
                  this._host.segDescription[cyc] = saveFile.data.segDescription[cyc];
               }
               if (saveFile.data.segCardText[cyc] == null)
               {
                  saveFile.data.segCardText[cyc] = new Array();
               }
               for (this._host.count = 1; this._host.count <= 5; ++this._host.count)
               {
                  if (saveFile.data.segCardText[cyc][this._host.count] != null)
                  {
                     this._host.segCardText[cyc][this._host.count] = saveFile.data.segCardText[cyc][this._host.count];
                  }
               }
               if (saveFile.data.segCardHighlight[cyc] != null)
               {
                  this._host.segCardHighlight[cyc] = saveFile.data.segCardHighlight[cyc];
               }
            }
            if (saveFile.data.showName == null)
            {
               saveFile.data.showName = new Array();
            }
            if (saveFile.data.showPop == null)
            {
               saveFile.data.showPop = new Array();
            }
            if (saveFile.data.showRanked == null)
            {
               saveFile.data.showRanked = new Array();
            }
            for (this._host.count = 1; this._host.count <= this._host.no_shows; ++this._host.count)
            {
               if (saveFile.data.showName[this._host.count] != null)
               {
                  this._host.showName[this._host.count] = saveFile.data.showName[this._host.count];
               }
               if (saveFile.data.showPop[this._host.count] != null)
               {
                  this._host.showPop[this._host.count] = saveFile.data.showPop[this._host.count];
               }
               if (saveFile.data.showRanked[this._host.count] != null)
               {
                  this._host.showRanked[this._host.count] = saveFile.data.showRanked[this._host.count];
               }
            }
         }
         trace("Loaded career progress");
      }

      public function SaveProgress():void
      {
         var saveFile:SharedObject = null;
         trace("Saving progress");
         if (this._host.gamMode == 2)
         {
            saveFile = SharedObject.getLocal("Booking");
         }
         else
         {
            saveFile = SharedObject.getLocal("Career");
         }
         saveFile.data.gamBank = this._host.gamBank;
         saveFile.data.gamBankMilestone = this._host.gamBankMilestone;
         saveFile.data.gamManagerCut = this._host.gamManagerCut;
         saveFile.data.gamCostumeChanges = this._host.gamCostumeChanges;
         saveFile.data.eFatality = this._host.eFatality;
         saveFile.data.gamDate = this._host.gamDate;
         saveFile.data.gamYear = this._host.gamYear;
         saveFile.data.gamStartYear = this._host.gamStartYear;
         for (this._host.date = 1; this._host.date <= 48; ++this._host.date)
         {
            saveFile.data.gamSchedule[this._host.date] = this._host.gamSchedule[this._host.date];
            saveFile.data.gamMatch[this._host.date] = this._host.gamMatch[this._host.date];
            saveFile.data.gamMatchSize[this._host.date] = this._host.gamMatchSize[this._host.date];
            saveFile.data.gamGimmick[this._host.date] = this._host.gamGimmick[this._host.date];
            saveFile.data.gamPromo[this._host.date] = this._host.gamPromo[this._host.date];
            saveFile.data.gamOpponent[this._host.date] = this._host.gamOpponent[this._host.date];
            saveFile.data.gamResult[this._host.date] = this._host.gamResult[this._host.date];
            if (this._host.gamMode == 2)
            {
               saveFile.data.gamDraw[this._host.date] = this._host.gamDraw[this._host.date];
               saveFile.data.gamCity[this._host.date] = this._host.gamCity[this._host.date];
               saveFile.data.gamBestMatchScore[this._host.date] = this._host.gamBestMatchScore[this._host.date];
               saveFile.data.gamBestMatchChar[this._host.date] = this._host.gamBestMatchChar[this._host.date];
               saveFile.data.gamBestMatchDescribe[this._host.date] = this._host.gamBestMatchDescribe[this._host.date];
            }
         }
         saveFile.data.gamMission = this._host.gamMission;
         saveFile.data.gamTarget = this._host.gamTarget;
         saveFile.data.gamDeadline = this._host.gamDeadline;
         saveFile.data.gamAttendance = this._host.gamAttendance;
         saveFile.data.gamTicket = this._host.gamTicket;
         for (this._host.count = 0; this._host.count <= this._host.arenaParts; ++this._host.count)
         {
            saveFile.data.gamArena[this._host.count] = this._host.gamArena[this._host.count];
            if (this._host.gamMode == 2)
            {
               saveFile.data.gamOldArena[this._host.count] = this._host.gamOldArena[this._host.count];
            }
         }
         saveFile.data.gamBlackOut = this._host.gamBlackOut;
         saveFile.data.gamProduction = this._host.gamProduction;
         for (this._host.count = 1; this._host.count <= this._host.no_rights; ++this._host.count)
         {
            saveFile.data.gamRights[this._host.count] = this._host.gamRights[this._host.count];
         }
         saveFile.flush();
         if (this._host.gamMode == 2)
         {
            this.SaveCharts();
            this.SaveCard();
         }
      }

      public function SaveArena():void
      {
         trace("Arena shape at time of saving = " + this._host.arenaShape);
         this._host.gamArena[0] = this._host.arenaDecor;
         this._host.gamArena[1] = this._host.arenaShape;
         this._host.gamArena[2] = this._host.arenaBarriers;
         this._host.gamArena[3] = this._host.ringShape;
         this._host.gamArena[4] = this._host.ringSize;
         this._host.gamArena[5] = this._host.arenaRopes;
         this._host.gamArena[6] = this._host.arenaPosts;
         this._host.gamArena[7] = this._host.arenaPads;
         this._host.gamArena[8] = this._host.arenaApron;
         this._host.gamArena[9] = 0;
         this._host.gamArena[10] = this._host.arenaTrim;
         this._host.gamArena[11] = this._host.arenaCanvas;
         this._host.gamArena[12] = this._host.arenaMat;
      }

      public function RestoreArena():void
      {
         trace("Restoring arena");
         this._host.arenaDecor = this._host.gamArena[0];
         this._host.arenaShape = this._host.gamArena[1];
         this._host.arenaBarriers = this._host.gamArena[2];
         this._host.ringShape = this._host.gamArena[3];
         this._host.ringSize = this._host.gamArena[4];
         this._host.arenaRopes = this._host.gamArena[5];
         this._host.arenaPosts = this._host.gamArena[6];
         this._host.arenaPads = this._host.gamArena[7];
         this._host.arenaApron = this._host.gamArena[8];
         this._host.arenaTrim = this._host.gamArena[10];
         this._host.arenaCanvas = this._host.gamArena[11];
         this._host.arenaMat = this._host.gamArena[12];
      }

      public function BackupArena():void
      {
         this._host.count = 0;
         while (this._host.count <= this._host.arenaParts)
         {
            this._host.gamOldArena[this._host.count] = this._host.gamArena[this._host.count];
            trace("Backing up arena part " + this._host.count + " as " + this._host.gamOldArena[this._host.count]);
            ++this._host.count;
         }
      }

      public function SaveCard():void
      {
         var saveFile:SharedObject = null;
         var cyc:int = 0;
         trace("Saving card");
         saveFile = SharedObject.getLocal("Booking");
         for (cyc = 1; cyc <= 10; cyc++)
         {
            saveFile.data.segScore[cyc] = this._host.segScore[cyc];
            saveFile.data.segHardcore[cyc] = this._host.segHardcore[cyc];
            saveFile.data.segChar[cyc] = this._host.segChar[cyc];
            saveFile.data.segTime[cyc] = this._host.segTime[cyc];
            saveFile.data.segDescription[cyc] = this._host.segDescription[cyc];
            for (this._host.count = 1; this._host.count <= 5; saveFile.data.segCardText[cyc][this._host.count] = this._host.segCardText[cyc][this._host.count], ++this._host.count)
            {
            }
            saveFile.data.segCardHighlight[cyc] = this._host.segCardHighlight[cyc];
         }
         saveFile.flush();
      }

      public function SaveCharts():void
      {
         var saveFile:SharedObject = null;
         trace("Saving charts");
         saveFile = SharedObject.getLocal("Booking");
         for (this._host.count = 1; this._host.count <= this._host.no_shows; ++this._host.count)
         {
            saveFile.data.showName[this._host.count] = this._host.showName[this._host.count];
            saveFile.data.showPop[this._host.count] = this._host.showPop[this._host.count];
            saveFile.data.showRanked[this._host.count] = this._host.showRanked[this._host.count];
         }
         saveFile.flush();
      }

      public function SaveDefaultChars():void
      {
         if (this._host.optLoad != 1)
         {
            this._host.file = File.applicationDirectory.resolvePath("Characters.txt");
            this._host.fileString = "";
            this._host.fileString += this._host.no_chars + "|";
            for (this._host.char = 1; this._host.char <= this._host.no_chars; ++this._host.char)
            {
               this._host.fileString += this._host.charName[this._host.char] + "|";
               this._host.fileString += this._host.charTeamName[this._host.char] + "|";
               this._host.fileString += this._host.charGender[this._host.char] + "|";
               this._host.fileString += this._host.charAge[this._host.char] + "|";
               this._host.fileString += this._host.charRole[this._host.char] + "|";
               this._host.fileString += this._host.charHeel[this._host.char] + "|";
               this._host.fileString += this._host.charTheme[this._host.char] + "|";
               this._host.fileString += this._host.charLight[this._host.char] + "|";
               this._host.fileString += this._host.charTitan[this._host.char] + "|";
               this._host.fileString += this._host.charPyro[this._host.char] + "|";
               this._host.fileString += this._host.charGear[this._host.char] + "|";
               this._host.fileString += this._host.charProp[this._host.char] + "|";
               for (this._host.count = 1; this._host.count <= 6; this._host.fileString += this._host.charRelationship[this._host.char][this._host.count] + "|", ++this._host.count)
               {
               }
               for (this._host.count = 1; this._host.count <= 8; this._host.fileString += this._host.charStat[this._host.char][this._host.count] + "|", ++this._host.count)
               {
               }
               this._host.fileString += this._host.charBuild[this._host.char] + "|";
               this._host.fileString += this._host.charHeight[this._host.char] + "|";
               this._host.fileString += this._host.charEyes[this._host.char] + "|";
               this._host.fileString += this._host.charBrows[this._host.char] + "|";
               this._host.fileString += this._host.charBeard[this._host.char] + "|";
               this._host.fileString += this._host.charShave[this._host.char] + "|";
               this._host.fileString += this._host.charHairStyle[this._host.char] + "|";
               this._host.fileString += this._host.charHairLength[this._host.char] + "|";
               for (this._host.coz = 1; this._host.coz <= 3; ++this._host.coz)
               {
                  for (this._host.limb = 1; this._host.limb <= this._host.no_limbs; ++this._host.limb)
                  {
                     if (this._host.limb != 6 && this._host.limb != 7 && this._host.limb != 15 && this._host.limb != 16 && this._host.limb != 17 && this._host.limb != 19)
                     {
                        this._host.fileString += this._host.charLimb[this._host.char][this._host.coz][this._host.limb] + "|";
                        this._host.fileString += this._host.DecimalPlace(this._host.charR[this._host.char][this._host.coz][this._host.limb], 100) + "|";
                        this._host.fileString += this._host.DecimalPlace(this._host.charG[this._host.char][this._host.coz][this._host.limb], 100) + "|";
                        this._host.fileString += this._host.DecimalPlace(this._host.charB[this._host.char][this._host.coz][this._host.limb], 100) + "|";
                        if (this._host.limb == 2 || this._host.limb >= 4 && this._host.limb <= 5 || this._host.limb >= 8 && this._host.limb <= 14 || this._host.limb == 20)
                        {
                           this._host.fileString += this._host.charFlesh[this._host.char][this._host.coz][this._host.limb] + "|";
                        }
                        if (this._host.limb == 4 || this._host.limb == 8 || this._host.limb == 11)
                        {
                           this._host.fileString += this._host.charPads[this._host.char][this._host.coz][this._host.limb] + "|";
                        }
                        if (this._host.limb == 2 || this._host.limb == 4 || this._host.limb == 5 || this._host.limb == 9 || this._host.limb == 12)
                        {
                           this._host.fileString += this._host.charBaggy[this._host.char][this._host.coz][this._host.limb] + "|";
                        }
                     }
                  }
               }
               this._host.fileString += this._host.charStance[this._host.char] + "|";
               this._host.fileString += this._host.charWalk[this._host.char] + "|";
               for (this._host.count = 1; this._host.count <= 4; this._host.fileString += this._host.charTaunt[this._host.char][this._host.count] + "|", ++this._host.count)
               {
               }
               for (this._host.count = 1; this._host.count <= 8; this._host.fileString += this._host.charAttack[this._host.char][this._host.count] + "|", ++this._host.count)
               {
               }
               for (this._host.count = 1; this._host.count <= 8; this._host.fileString += this._host.charCrush[this._host.char][this._host.count] + "|", ++this._host.count)
               {
               }
               for (this._host.count = 1; this._host.count <= 20; this._host.fileString += this._host.charMove[this._host.char][this._host.count] + "|", ++this._host.count)
               {
               }
               for (this._host.count = 1; this._host.count <= 7; this._host.fileString += this._host.charBackMove[this._host.char][this._host.count] + "|", ++this._host.count)
               {
               }
               for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
               {
                  this._host.fileString += this._host.charGroundMove[this._host.char][1][this._host.count] + "|";
                  this._host.fileString += this._host.charGroundMove[this._host.char][2][this._host.count] + "|";
               }
            }
            this._host.file.save(this._host.fileString);
         }
      }

      public function LoadDefaultChars():void
      {
         trace("Loading characters.");
         this._host.loadedDefaultChars = 0;
         this._host.loadedDefaultRosters = 0;
         if (this._host.optLoad == 1)
         {
            this._host.fileDir = new URLRequest("Characters.txt");
            this._host.file.load(this._host.fileDir);
            this._host.file.addEventListener(Event.COMPLETE, this.LoadedDefaultChars);
         }
         else
         {
            this._host.file = File.applicationDirectory.resolvePath("Characters.txt");
            this._host.file.addEventListener(Event.COMPLETE, this.LoadedDefaultChars);
            this._host.file.load();
         }
      }

      public function LoadedDefaultChars(event:Event):void
      {
         var new_no_chars:int = 0;
         this._host.fileString = this._host.file.data;
         this._host.fileContents = this._host.fileString.split("|");
         this._host.fileCount = 0;
         this._host.no_saved = int(this._host.fileContents[this._host.fileCount]);
         this._host.fileCount += 1;
         for (this._host.char = 1; this._host.char <= this._host.no_saved; ++this._host.char)
         {
            this._host.charName[this._host.char] = this._host.fileContents[this._host.fileCount];
            this._host.fileCount += 1;
            this._host.charTeamName[this._host.char] = this._host.fileContents[this._host.fileCount];
            this._host.fileCount += 1;
            if (this._host.FirstWord(this._host.charTeamName[this._host.char]) == "Team")
            {
               this._host.charTeamName[this._host.char] = "Team " + this._host.ShortName(this._host.charName[this._host.char], 1);
            }
            this._host.charGender[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charAge[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charRole[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charHeel[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charTheme[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            if (this._host.charTheme[this._host.char] > this._host.no_themes)
            {
               this._host.charTheme[this._host.char] = this._host.Rnd(1, this._host.no_themes);
            }
            this._host.charDeviceTheme[this._host.char] = "";
            this._host.charThemeStart[this._host.char] = 0;
            this._host.charThemeName[this._host.char] = "None";
            this._host.charLight[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charTitan[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charPyro[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charGear[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charProp[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charRelationship[this._host.char] = new Array();
            this._host.count = 1;
            while (this._host.count <= 6)
            {
               this._host.charRelationship[this._host.char][this._host.count] = int(this._host.fileContents[this._host.fileCount]);
               this._host.fileCount += 1;
               ++this._host.count;
            }
            this._host.charStat[this._host.char] = new Array();
            this._host.charOldStat[this._host.char] = new Array();
            this._host.charNewStat[this._host.char] = new Array();
            this._host.count = 1;
            while (this._host.count <= 8)
            {
               this._host.charStat[this._host.char][this._host.count] = int(this._host.fileContents[this._host.fileCount]);
               this._host.fileCount += 1;
               ++this._host.count;
            }
            this._host.charPeaked[this._host.char] = 0;
            this._host.charBuild[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charHeight[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charEyes[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charBrows[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charBeard[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charShave[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charHairStyle[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charHairLength[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charLimb[this._host.char] = new Array();
            this._host.charR[this._host.char] = new Array();
            this._host.charG[this._host.char] = new Array();
            this._host.charB[this._host.char] = new Array();
            this._host.charFlesh[this._host.char] = new Array();
            this._host.charPads[this._host.char] = new Array();
            this._host.charBaggy[this._host.char] = new Array();
            for (this._host.coz = 1; this._host.coz <= 3; ++this._host.coz)
            {
               this._host.charLimb[this._host.char][this._host.coz] = new Array();
               this._host.charR[this._host.char][this._host.coz] = new Array();
               this._host.charG[this._host.char][this._host.coz] = new Array();
               this._host.charB[this._host.char][this._host.coz] = new Array();
               this._host.charFlesh[this._host.char][this._host.coz] = new Array();
               this._host.charPads[this._host.char][this._host.coz] = new Array();
               this._host.charBaggy[this._host.char][this._host.coz] = new Array();
               for (this._host.limb = 1; this._host.limb <= this._host.no_limbs; ++this._host.limb)
               {
                  if (this._host.limb != 6 && this._host.limb != 7 && this._host.limb != 15 && this._host.limb != 16 && this._host.limb != 17 && this._host.limb != 19)
                  {
                     this._host.charLimb[this._host.char][this._host.coz][this._host.limb] = int(this._host.fileContents[this._host.fileCount]);
                     this._host.fileCount += 1;
                     this._host.charR[this._host.char][this._host.coz][this._host.limb] = Number(this._host.fileContents[this._host.fileCount]);
                     this._host.fileCount += 1;
                     this._host.charG[this._host.char][this._host.coz][this._host.limb] = Number(this._host.fileContents[this._host.fileCount]);
                     this._host.fileCount += 1;
                     this._host.charB[this._host.char][this._host.coz][this._host.limb] = Number(this._host.fileContents[this._host.fileCount]);
                     this._host.fileCount += 1;
                     if (this._host.limb == 2 || this._host.limb >= 4 && this._host.limb <= 5 || this._host.limb >= 8 && this._host.limb <= 14 || this._host.limb == 20)
                     {
                        this._host.charFlesh[this._host.char][this._host.coz][this._host.limb] = int(this._host.fileContents[this._host.fileCount]);
                        this._host.fileCount += 1;
                     }
                     if (this._host.limb == 4 || this._host.limb == 8 || this._host.limb == 11)
                     {
                        this._host.charPads[this._host.char][this._host.coz][this._host.limb] = int(this._host.fileContents[this._host.fileCount]);
                        this._host.fileCount += 1;
                     }
                     if (this._host.limb == 2 || this._host.limb == 4 || this._host.limb == 5 || this._host.limb == 9 || this._host.limb == 12)
                     {
                        this._host.charBaggy[this._host.char][this._host.coz][this._host.limb] = int(this._host.fileContents[this._host.fileCount]);
                        this._host.fileCount += 1;
                     }
                  }
                  this._host.CheckCostumeLimits(this._host.char, this._host.coz, this._host.limb);
               }
            }
            this._host.charStance[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charWalk[this._host.char] = int(this._host.fileContents[this._host.fileCount]);
            this._host.fileCount += 1;
            this._host.charTaunt[this._host.char] = new Array();
            this._host.count = 1;
            while (this._host.count <= 4)
            {
               this._host.charTaunt[this._host.char][this._host.count] = int(this._host.fileContents[this._host.fileCount]);
               this._host.fileCount += 1;
               ++this._host.count;
            }
            this._host.charAttack[this._host.char] = new Array();
            this._host.charCrush[this._host.char] = new Array();
            this._host.count = 1;
            while (this._host.count <= 8)
            {
               this._host.charAttack[this._host.char][this._host.count] = int(this._host.fileContents[this._host.fileCount]);
               this._host.fileCount += 1;
               ++this._host.count;
            }
            this._host.count = 1;
            while (this._host.count <= 8)
            {
               this._host.charCrush[this._host.char][this._host.count] = int(this._host.fileContents[this._host.fileCount]);
               this._host.fileCount += 1;
               ++this._host.count;
            }
            this._host.charMove[this._host.char] = new Array();
            this._host.count = 1;
            while (this._host.count <= 20)
            {
               this._host.charMove[this._host.char][this._host.count] = int(this._host.fileContents[this._host.fileCount]);
               this._host.fileCount += 1;
               ++this._host.count;
            }
            this._host.charBackMove[this._host.char] = new Array();
            this._host.count = 1;
            while (this._host.count <= 7)
            {
               this._host.charBackMove[this._host.char][this._host.count] = int(this._host.fileContents[this._host.fileCount]);
               this._host.fileCount += 1;
               ++this._host.count;
            }
            this._host.charGroundMove[this._host.char] = new Array();
            this._host.charGroundMove[this._host.char][1] = new Array();
            this._host.charGroundMove[this._host.char][2] = new Array();
            for (this._host.count = 1; this._host.count <= 3; ++this._host.count)
            {
               this._host.charGroundMove[this._host.char][1][this._host.count] = int(this._host.fileContents[this._host.fileCount]);
               this._host.fileCount += 1;
               this._host.charGroundMove[this._host.char][2][this._host.count] = int(this._host.fileContents[this._host.fileCount]);
               this._host.fileCount += 1;
            }
            this._host.charFed[this._host.char] = -1;
            this._host.charContract[this._host.char] = 0;
            this._host.charSalary[this._host.char] = 0;
            this._host.charClause[this._host.char] = new Array();
            for (this._host.count = 1; this._host.count <= 3; this._host.charClause[this._host.char][this._host.count] = 0, ++this._host.count)
            {
            }
            this._host.charVacant[this._host.char] = 0;
            this._host.charInjured[this._host.char] = 0;
            this._host.charInjuryTime[this._host.char] = 0;
            this._host.charHealth[this._host.char] = 100;
            this._host.charTraining[this._host.char] = 0;
            this._host.charArrived[this._host.char] = 2;
            this._host.charWorked[this._host.char] = 0;
            this._host.gamNegotiated[this._host.char] = 0;
            this._host.ResetOldStats(this._host.char);
         }
         this._host.file.removeEventListener(Event.COMPLETE, this.LoadedDefaultChars);
         trace("Loaded " + this._host.no_saved + " characters.");
         this._host.loadedDefaultChars = 1;
         if (this._host.no_chars > this._host.no_saved)
         {
            new_no_chars = this._host.no_chars;
            this._host.no_chars = this._host.no_saved;
            this._host.char = this._host.no_saved + 1;
            while (this._host.char <= new_no_chars)
            {
               this._host.GenerateCharacter(this._host.char);
               this._host.charFed[this._host.char] = -1;
               ++this._host.char;
            }
            this._host.no_chars = new_no_chars;
         }
         this.LoadDefaultRosters();
      }

      public function LoadDeviceChars():void
      {
         var saveFile:SharedObject = null;
         var char:int = 0;
         trace("Loading characters from device (" + this._host.screenAgenda + ")");
         if (this._host.screenAgenda == -3)
         {
            this._host.namer = "BackupChars";
         }
         else if (this._host.optDevice <= 1)
         {
            this._host.namer = "Characters";
         }
         else
         {
            this._host.namer = "NewCharacters";
         }
         saveFile = SharedObject.getLocal(this._host.namer);
         char = 1;
         while (char <= this._host.no_chars)
         {
            if (char == 100 || this._host.optRestore == 1)
            {
               if (saveFile.data.charName == null)
               {
                  saveFile.data.charName = new Array();
               }
               if (saveFile.data.charName[char] != null)
               {
                  this._host.charName[char] = saveFile.data.charName[char];
               }
               if (saveFile.data.charTeamName == null)
               {
                  saveFile.data.charTeamName = new Array();
               }
               if (saveFile.data.charTeamName[char] != null)
               {
                  this._host.charTeamName[char] = saveFile.data.charTeamName[char];
               }
               if (saveFile.data.charGender == null)
               {
                  saveFile.data.charGender = new Array();
               }
               if (saveFile.data.charGender[char] != null)
               {
                  this._host.charGender[char] = saveFile.data.charGender[char];
               }
               if (saveFile.data.charAge == null)
               {
                  saveFile.data.charAge = new Array();
               }
               if (saveFile.data.charAge[char] != null)
               {
                  this._host.charAge[char] = saveFile.data.charAge[char];
               }
               if (saveFile.data.charRole == null)
               {
                  saveFile.data.charRole = new Array();
               }
               if (saveFile.data.charRole[char] != null)
               {
                  this._host.charRole[char] = saveFile.data.charRole[char];
               }
               if (saveFile.data.charHeel == null)
               {
                  saveFile.data.charHeel = new Array();
               }
               if (saveFile.data.charHeel[char] != null)
               {
                  this._host.charHeel[char] = saveFile.data.charHeel[char];
               }
               if (saveFile.data.charProp == null)
               {
                  saveFile.data.charProp = new Array();
               }
               if (saveFile.data.charProp[char] != null)
               {
                  this._host.charProp[char] = saveFile.data.charProp[char];
               }
               if (saveFile.data.charTheme == null)
               {
                  saveFile.data.charTheme = new Array();
               }
               if (saveFile.data.charTheme[char] != null)
               {
                  this._host.charTheme[char] = saveFile.data.charTheme[char];
               }
               if (this._host.charTheme[char] > this._host.no_themes)
               {
                  this._host.charTheme[char] = this._host.Rnd(1, this._host.no_themes);
               }
               if (saveFile.data.charDeviceTheme == null)
               {
                  saveFile.data.charDeviceTheme = new Array();
               }
               if (saveFile.data.charDeviceTheme[char] != null)
               {
                  this._host.charDeviceTheme[char] = saveFile.data.charDeviceTheme[char];
               }
               if (saveFile.data.charThemeName == null)
               {
                  saveFile.data.charThemeName = new Array();
               }
               if (saveFile.data.charThemeName[char] != null)
               {
                  this._host.charThemeName[char] = saveFile.data.charThemeName[char];
               }
               if (saveFile.data.charThemeStart == null)
               {
                  saveFile.data.charThemeStart = new Array();
               }
               if (saveFile.data.charThemeStart[char] != null)
               {
                  this._host.charThemeStart[char] = saveFile.data.charThemeStart[char];
               }
               if (saveFile.data.charLight == null)
               {
                  saveFile.data.charLight = new Array();
               }
               if (saveFile.data.charLight[char] != null)
               {
                  this._host.charLight[char] = saveFile.data.charLight[char];
               }
               if (saveFile.data.charTitan == null)
               {
                  saveFile.data.charTitan = new Array();
               }
               if (saveFile.data.charTitan[char] != null)
               {
                  this._host.charTitan[char] = saveFile.data.charTitan[char];
               }
               if (saveFile.data.charPyro == null)
               {
                  saveFile.data.charPyro = new Array();
               }
               if (saveFile.data.charPyro[char] != null)
               {
                  this._host.charPyro[char] = saveFile.data.charPyro[char];
               }
               if (saveFile.data.charGear == null)
               {
                  saveFile.data.charGear = new Array();
               }
               if (saveFile.data.charGear[char] != null)
               {
                  this._host.charGear[char] = saveFile.data.charGear[char];
               }
               if (saveFile.data.charRelationship == null)
               {
                  saveFile.data.charRelationship = new Array();
               }
               if (saveFile.data.charRelationship[char] == null)
               {
                  saveFile.data.charRelationship[char] = new Array();
               }
               this._host.count = 1;
               while (this._host.count <= 6)
               {
                  if (saveFile.data.charRelationship[char][this._host.count] != null)
                  {
                     this._host.charRelationship[char][this._host.count] = saveFile.data.charRelationship[char][this._host.count];
                  }
                  ++this._host.count;
               }
               if (saveFile.data.charStat == null)
               {
                  saveFile.data.charStat = new Array();
               }
               if (saveFile.data.charStat[char] == null)
               {
                  saveFile.data.charStat[char] = new Array();
               }
               if (saveFile.data.charOldStat == null)
               {
                  saveFile.data.charOldStat = new Array();
               }
               if (saveFile.data.charOldStat[char] == null)
               {
                  saveFile.data.charOldStat[char] = new Array();
               }
               this._host.count = 1;
               while (this._host.count <= 8)
               {
                  if (saveFile.data.charStat[char][this._host.count] != null)
                  {
                     this._host.charStat[char][this._host.count] = saveFile.data.charStat[char][this._host.count];
                  }
                  if (saveFile.data.charOldStat[char][this._host.count] != null)
                  {
                     this._host.charOldStat[char][this._host.count] = saveFile.data.charOldStat[char][this._host.count];
                  }
                  ++this._host.count;
               }
               if (saveFile.data.charPeaked == null)
               {
                  saveFile.data.charPeaked = new Array();
               }
               if (saveFile.data.charPeaked[char] != null)
               {
                  this._host.charPeaked[char] = saveFile.data.charPeaked[char];
               }
               if (saveFile.data.charBuild == null)
               {
                  saveFile.data.charBuild = new Array();
               }
               if (saveFile.data.charBuild[char] != null)
               {
                  this._host.charBuild[char] = saveFile.data.charBuild[char];
               }
               if (saveFile.data.charHeight == null)
               {
                  saveFile.data.charHeight = new Array();
               }
               if (saveFile.data.charHeight[char] != null)
               {
                  this._host.charHeight[char] = saveFile.data.charHeight[char];
               }
               if (saveFile.data.charEyes == null)
               {
                  saveFile.data.charEyes = new Array();
               }
               if (saveFile.data.charEyes[char] != null)
               {
                  this._host.charEyes[char] = saveFile.data.charEyes[char];
               }
               if (saveFile.data.charBrows == null)
               {
                  saveFile.data.charBrows = new Array();
               }
               if (saveFile.data.charBrows[char] != null)
               {
                  this._host.charBrows[char] = saveFile.data.charBrows[char];
               }
               if (saveFile.data.charBeard == null)
               {
                  saveFile.data.charBeard = new Array();
               }
               if (saveFile.data.charBeard[char] != null)
               {
                  this._host.charBeard[char] = saveFile.data.charBeard[char];
               }
               if (saveFile.data.charShave == null)
               {
                  saveFile.data.charShave = new Array();
               }
               if (saveFile.data.charShave[char] != null)
               {
                  this._host.charShave[char] = saveFile.data.charShave[char];
               }
               if (saveFile.data.charHairStyle == null)
               {
                  saveFile.data.charHairStyle = new Array();
               }
               if (saveFile.data.charHairStyle[char] != null)
               {
                  this._host.charHairStyle[char] = saveFile.data.charHairStyle[char];
               }
               if (saveFile.data.charHairLength == null)
               {
                  saveFile.data.charHairLength = new Array();
               }
               if (saveFile.data.charHairLength[char] != null)
               {
                  this._host.charHairLength[char] = saveFile.data.charHairLength[char];
               }
               if (saveFile.data.charLimb == null)
               {
                  saveFile.data.charLimb = new Array();
               }
               if (saveFile.data.charLimb[char] == null)
               {
                  saveFile.data.charLimb[char] = new Array();
               }
               if (saveFile.data.charR == null)
               {
                  saveFile.data.charR = new Array();
               }
               if (saveFile.data.charR[char] == null)
               {
                  saveFile.data.charR[char] = new Array();
               }
               if (saveFile.data.charG == null)
               {
                  saveFile.data.charG = new Array();
               }
               if (saveFile.data.charG[char] == null)
               {
                  saveFile.data.charG[char] = new Array();
               }
               if (saveFile.data.charB == null)
               {
                  saveFile.data.charB = new Array();
               }
               if (saveFile.data.charB[char] == null)
               {
                  saveFile.data.charB[char] = new Array();
               }
               if (saveFile.data.charFlesh == null)
               {
                  saveFile.data.charFlesh = new Array();
               }
               if (saveFile.data.charFlesh[char] == null)
               {
                  saveFile.data.charFlesh[char] = new Array();
               }
               if (saveFile.data.charPads == null)
               {
                  saveFile.data.charPads = new Array();
               }
               if (saveFile.data.charPads[char] == null)
               {
                  saveFile.data.charPads[char] = new Array();
               }
               if (saveFile.data.charBaggy == null)
               {
                  saveFile.data.charBaggy = new Array();
               }
               if (saveFile.data.charBaggy[char] == null)
               {
                  saveFile.data.charBaggy[char] = new Array();
               }
               this._host.coz = 1;
               while (this._host.coz <= 3)
               {
                  if (saveFile.data.charLimb[char][this._host.coz] == null)
                  {
                     saveFile.data.charLimb[char][this._host.coz] = new Array();
                  }
                  if (saveFile.data.charR[char][this._host.coz] == null)
                  {
                     saveFile.data.charR[char][this._host.coz] = new Array();
                  }
                  if (saveFile.data.charG[char][this._host.coz] == null)
                  {
                     saveFile.data.charG[char][this._host.coz] = new Array();
                  }
                  if (saveFile.data.charB[char][this._host.coz] == null)
                  {
                     saveFile.data.charB[char][this._host.coz] = new Array();
                  }
                  if (saveFile.data.charFlesh[char][this._host.coz] == null)
                  {
                     saveFile.data.charFlesh[char][this._host.coz] = new Array();
                  }
                  if (saveFile.data.charPads[char][this._host.coz] == null)
                  {
                     saveFile.data.charPads[char][this._host.coz] = new Array();
                  }
                  if (saveFile.data.charBaggy[char][this._host.coz] == null)
                  {
                     saveFile.data.charBaggy[char][this._host.coz] = new Array();
                  }
                  this._host.limb = 1;
                  while (this._host.limb <= this._host.no_limbs)
                  {
                     if (saveFile.data.charLimb[char][this._host.coz][this._host.limb] != null)
                     {
                        this._host.charLimb[char][this._host.coz][this._host.limb] = saveFile.data.charLimb[char][this._host.coz][this._host.limb];
                     }
                     if (saveFile.data.charR[char][this._host.coz][this._host.limb] != null)
                     {
                        this._host.charR[char][this._host.coz][this._host.limb] = saveFile.data.charR[char][this._host.coz][this._host.limb];
                     }
                     if (saveFile.data.charG[char][this._host.coz][this._host.limb] != null)
                     {
                        this._host.charG[char][this._host.coz][this._host.limb] = saveFile.data.charG[char][this._host.coz][this._host.limb];
                     }
                     if (saveFile.data.charB[char][this._host.coz][this._host.limb] != null)
                     {
                        this._host.charB[char][this._host.coz][this._host.limb] = saveFile.data.charB[char][this._host.coz][this._host.limb];
                     }
                     if (saveFile.data.charFlesh[char][this._host.coz][this._host.limb] != null)
                     {
                        this._host.charFlesh[char][this._host.coz][this._host.limb] = saveFile.data.charFlesh[char][this._host.coz][this._host.limb];
                     }
                     if (saveFile.data.charPads[char][this._host.coz][this._host.limb] != null)
                     {
                        this._host.charPads[char][this._host.coz][this._host.limb] = saveFile.data.charPads[char][this._host.coz][this._host.limb];
                     }
                     if (saveFile.data.charBaggy[char][this._host.coz][this._host.limb] != null)
                     {
                        this._host.charBaggy[char][this._host.coz][this._host.limb] = saveFile.data.charBaggy[char][this._host.coz][this._host.limb];
                     }
                     ++this._host.limb;
                  }
                  ++this._host.coz;
               }
               if (saveFile.data.charStance == null)
               {
                  saveFile.data.charStance = new Array();
               }
               if (saveFile.data.charStance[char] != null)
               {
                  this._host.charStance[char] = saveFile.data.charStance[char];
               }
               if (saveFile.data.charWalk == null)
               {
                  saveFile.data.charWalk = new Array();
               }
               if (saveFile.data.charWalk[char] != null)
               {
                  this._host.charWalk[char] = saveFile.data.charWalk[char];
               }
               if (saveFile.data.charTaunt == null)
               {
                  saveFile.data.charTaunt = new Array();
               }
               if (saveFile.data.charTaunt[char] == null)
               {
                  saveFile.data.charTaunt[char] = new Array();
               }
               this._host.count = 1;
               while (this._host.count <= 4)
               {
                  if (saveFile.data.charTaunt[char][this._host.count] != null)
                  {
                     this._host.charTaunt[char][this._host.count] = saveFile.data.charTaunt[char][this._host.count];
                  }
                  ++this._host.count;
               }
               if (saveFile.data.charAttack == null)
               {
                  saveFile.data.charAttack = new Array();
               }
               if (saveFile.data.charAttack[char] == null)
               {
                  saveFile.data.charAttack[char] = new Array();
               }
               this._host.count = 1;
               while (this._host.count <= 8)
               {
                  if (saveFile.data.charAttack[char][this._host.count] != null)
                  {
                     this._host.charAttack[char][this._host.count] = saveFile.data.charAttack[char][this._host.count];
                  }
                  ++this._host.count;
               }
               if (saveFile.data.charCrush == null)
               {
                  saveFile.data.charCrush = new Array();
               }
               if (saveFile.data.charCrush[char] == null)
               {
                  saveFile.data.charCrush[char] = new Array();
               }
               this._host.count = 1;
               while (this._host.count <= 8)
               {
                  if (saveFile.data.charCrush[char][this._host.count] != null)
                  {
                     this._host.charCrush[char][this._host.count] = saveFile.data.charCrush[char][this._host.count];
                  }
                  ++this._host.count;
               }
               if (saveFile.data.charMove == null)
               {
                  saveFile.data.charMove = new Array();
               }
               if (saveFile.data.charMove[char] == null)
               {
                  saveFile.data.charMove[char] = new Array();
               }
               this._host.count = 1;
               while (this._host.count <= 20)
               {
                  if (saveFile.data.charMove[char][this._host.count] != null)
                  {
                     this._host.charMove[char][this._host.count] = saveFile.data.charMove[char][this._host.count];
                  }
                  ++this._host.count;
               }
               if (saveFile.data.charBackMove == null)
               {
                  saveFile.data.charBackMove = new Array();
               }
               if (saveFile.data.charBackMove[char] == null)
               {
                  saveFile.data.charBackMove[char] = new Array();
               }
               this._host.count = 1;
               while (this._host.count <= 7)
               {
                  if (saveFile.data.charBackMove[char][this._host.count] != null)
                  {
                     this._host.charBackMove[char][this._host.count] = saveFile.data.charBackMove[char][this._host.count];
                  }
                  ++this._host.count;
               }
               if (saveFile.data.charGroundMove == null)
               {
                  saveFile.data.charGroundMove = new Array();
               }
               if (saveFile.data.charGroundMove[char] == null)
               {
                  saveFile.data.charGroundMove[char] = new Array();
               }
               if (saveFile.data.charGroundMove[char][1] == null)
               {
                  saveFile.data.charGroundMove[char][1] = new Array();
               }
               if (saveFile.data.charGroundMove[char][2] == null)
               {
                  saveFile.data.charGroundMove[char][2] = new Array();
               }
               this._host.count = 1;
               while (this._host.count <= 3)
               {
                  if (saveFile.data.charGroundMove[char][1][this._host.count] != null)
                  {
                     this._host.charGroundMove[char][1][this._host.count] = saveFile.data.charGroundMove[char][1][this._host.count];
                  }
                  if (saveFile.data.charGroundMove[char][2][this._host.count] != null)
                  {
                     this._host.charGroundMove[char][2][this._host.count] = saveFile.data.charGroundMove[char][2][this._host.count];
                  }
                  ++this._host.count;
               }
               if (saveFile.data.charWorth == null)
               {
                  saveFile.data.charWorth = new Array();
               }
               if (saveFile.data.charWorth[char] != null)
               {
                  this._host.charWorth[char] = saveFile.data.charWorth[char];
               }
               if (saveFile.data.charWorth[char] == null)
               {
                  this._host.charWorth[char] = this._host.CalculateWorth(char);
               }
               if (saveFile.data.charContract == null)
               {
                  saveFile.data.charContract = new Array();
               }
               if (saveFile.data.charContract[char] != null)
               {
                  this._host.charContract[char] = saveFile.data.charContract[char];
               }
               if (saveFile.data.charSalary == null)
               {
                  saveFile.data.charSalary = new Array();
               }
               if (saveFile.data.charSalary[char] != null)
               {
                  this._host.charSalary[char] = saveFile.data.charSalary[char];
               }
               if (saveFile.data.charClause == null)
               {
                  saveFile.data.charClause = new Array();
               }
               if (saveFile.data.charClause[char] == null)
               {
                  saveFile.data.charClause[char] = new Array();
               }
               this._host.count = 1;
               while (this._host.count <= 3)
               {
                  if (saveFile.data.charClause[char][this._host.count] != null)
                  {
                     this._host.charClause[char][this._host.count] = saveFile.data.charClause[char][this._host.count];
                  }
                  ++this._host.count;
               }
               if (saveFile.data.charVacant == null)
               {
                  saveFile.data.charVacant = new Array();
               }
               if (saveFile.data.charVacant[char] != null)
               {
                  this._host.charVacant[char] = saveFile.data.charVacant[char];
               }
               if (saveFile.data.charInjured == null)
               {
                  saveFile.data.charInjured = new Array();
               }
               if (saveFile.data.charInjured[char] != null)
               {
                  this._host.charInjured[char] = saveFile.data.charInjured[char];
               }
               if (saveFile.data.charInjuryTime == null)
               {
                  saveFile.data.charInjuryTime = new Array();
               }
               if (saveFile.data.charInjuryTime[char] != null)
               {
                  this._host.charInjuryTime[char] = saveFile.data.charInjuryTime[char];
               }
               if (saveFile.data.charHealth == null)
               {
                  saveFile.data.charHealth = new Array();
               }
               if (saveFile.data.charHealth[char] != null)
               {
                  this._host.charHealth[char] = saveFile.data.charHealth[char];
               }
               if (saveFile.data.charTraining == null)
               {
                  saveFile.data.charTraining = new Array();
               }
               if (saveFile.data.charTraining[char] != null)
               {
                  this._host.charTraining[char] = saveFile.data.charTraining[char];
               }
               if (saveFile.data.charOldFed == null)
               {
                  saveFile.data.charOldFed = new Array();
               }
               if (saveFile.data.charOldFed[char] != null)
               {
                  this._host.charOldFed[char] = saveFile.data.charOldFed[char];
               }
               if (saveFile.data.charArrived == null)
               {
                  saveFile.data.charArrived = new Array();
               }
               if (saveFile.data.charArrived[char] != null)
               {
                  this._host.charArrived[char] = saveFile.data.charArrived[char];
               }
               if (saveFile.data.charWorked == null)
               {
                  saveFile.data.charWorked = new Array();
               }
               if (saveFile.data.charWorked[char] != null)
               {
                  this._host.charWorked[char] = saveFile.data.charWorked[char];
               }
               if (saveFile.data.gamNegotiated == null)
               {
                  saveFile.data.gamNegotiated = new Array();
               }
               if (saveFile.data.gamNegotiated[char] != null)
               {
                  this._host.gamNegotiated[char] = saveFile.data.gamNegotiated[char];
               }
               if (saveFile.data.charEditBlock == null)
               {
                  saveFile.data.charEditBlock = new Array();
               }
               if (saveFile.data.charEditBlock[char] != null)
               {
                  this._host.charEditBlock[char] = saveFile.data.charEditBlock[char];
               }
            }
            char++;
         }
         this._host.loadedDeviceChars = 1;
         if (this._host.optRestore == 1)
         {
            this.LoadDeviceRosters();
         }
      }

      public function SaveDeviceChars(char:int):void
      {
         var count:int = 0;
         trace("Saving characters to device (" + this._host.screenAgenda + ")");
         if (this._host.screenAgenda == -4)
         {
            this._host.namer = "BackupChars";
         }
         else if (this._host.optDevice <= 1)
         {
            this._host.namer = "Characters";
         }
         else
         {
            this._host.namer = "NewCharacters";
         }
         this._host.saveFile = SharedObject.getLocal(this._host.namer);
         if (char > 0)
         {
            this.SaveDeviceChar(char);
         }
         else if (this._host.optRestore == 2)
         {
            this.SaveDeviceChar(100);
         }
         else
         {
            for (count = 1; count <= this._host.no_chars; this.SaveDeviceChar(count), count++)
            {
            }
         }
         this._host.saveFile.flush();
      }

      public function SaveDeviceChar(char:int):void
      {
         if (this._host.saveFile.data.charName == null)
         {
            this._host.saveFile.data.charName = new Array();
         }
         this._host.saveFile.data.charName[char] = this._host.charName[char];
         if (this._host.saveFile.data.charTeamName == null)
         {
            this._host.saveFile.data.charTeamName = new Array();
         }
         this._host.saveFile.data.charTeamName[char] = this._host.charTeamName[char];
         if (this._host.saveFile.data.charGender == null)
         {
            this._host.saveFile.data.charGender = new Array();
         }
         this._host.saveFile.data.charGender[char] = this._host.charGender[char];
         if (this._host.saveFile.data.charAge == null)
         {
            this._host.saveFile.data.charAge = new Array();
         }
         this._host.saveFile.data.charAge[char] = this._host.charAge[char];
         if (this._host.saveFile.data.charRole == null)
         {
            this._host.saveFile.data.charRole = new Array();
         }
         this._host.saveFile.data.charRole[char] = this._host.charRole[char];
         if (this._host.saveFile.data.charHeel == null)
         {
            this._host.saveFile.data.charHeel = new Array();
         }
         this._host.saveFile.data.charHeel[char] = this._host.charHeel[char];
         if (this._host.saveFile.data.charTheme == null)
         {
            this._host.saveFile.data.charTheme = new Array();
         }
         this._host.saveFile.data.charTheme[char] = this._host.charTheme[char];
         if (this._host.saveFile.data.charDeviceTheme == null)
         {
            this._host.saveFile.data.charDeviceTheme = new Array();
         }
         this._host.saveFile.data.charDeviceTheme[char] = this._host.charDeviceTheme[char];
         if (this._host.saveFile.data.charThemeName == null)
         {
            this._host.saveFile.data.charThemeName = new Array();
         }
         this._host.saveFile.data.charThemeName[char] = this._host.charThemeName[char];
         if (this._host.saveFile.data.charThemeStart == null)
         {
            this._host.saveFile.data.charThemeStart = new Array();
         }
         this._host.saveFile.data.charThemeStart[char] = this._host.charThemeStart[char];
         if (this._host.saveFile.data.charLight == null)
         {
            this._host.saveFile.data.charLight = new Array();
         }
         this._host.saveFile.data.charLight[char] = this._host.charLight[char];
         if (this._host.saveFile.data.charTitan == null)
         {
            this._host.saveFile.data.charTitan = new Array();
         }
         this._host.saveFile.data.charTitan[char] = this._host.charTitan[char];
         if (this._host.saveFile.data.charPyro == null)
         {
            this._host.saveFile.data.charPyro = new Array();
         }
         this._host.saveFile.data.charPyro[char] = this._host.charPyro[char];
         if (this._host.saveFile.data.charGear == null)
         {
            this._host.saveFile.data.charGear = new Array();
         }
         this._host.saveFile.data.charGear[char] = this._host.charGear[char];
         if (this._host.saveFile.data.charProp == null)
         {
            this._host.saveFile.data.charProp = new Array();
         }
         this._host.saveFile.data.charProp[char] = this._host.charProp[char];
         if (this._host.saveFile.data.charRelationship == null)
         {
            this._host.saveFile.data.charRelationship = new Array();
         }
         this._host.count = 1;
         while (this._host.count <= 6)
         {
            if (this._host.saveFile.data.charRelationship[char] == null)
            {
               this._host.saveFile.data.charRelationship[char] = new Array();
            }
            this._host.saveFile.data.charRelationship[char][this._host.count] = this._host.charRelationship[char][this._host.count];
            ++this._host.count;
         }
         if (this._host.saveFile.data.charStat == null)
         {
            this._host.saveFile.data.charStat = new Array();
         }
         if (this._host.saveFile.data.charOldStat == null)
         {
            this._host.saveFile.data.charOldStat = new Array();
         }
         this._host.count = 1;
         while (this._host.count <= 8)
         {
            if (this._host.saveFile.data.charStat[char] == null)
            {
               this._host.saveFile.data.charStat[char] = new Array();
            }
            this._host.saveFile.data.charStat[char][this._host.count] = this._host.charStat[char][this._host.count];
            if (this._host.saveFile.data.charOldStat[char] == null)
            {
               this._host.saveFile.data.charOldStat[char] = new Array();
            }
            this._host.saveFile.data.charOldStat[char][this._host.count] = this._host.charStat[char][this._host.count];
            ++this._host.count;
         }
         if (this._host.saveFile.data.charPeaked == null)
         {
            this._host.saveFile.data.charPeaked = new Array();
         }
         this._host.saveFile.data.charPeaked[char] = this._host.charPeaked[char];
         if (this._host.saveFile.data.charBuild == null)
         {
            this._host.saveFile.data.charBuild = new Array();
         }
         this._host.saveFile.data.charBuild[char] = this._host.charBuild[char];
         if (this._host.saveFile.data.charHeight == null)
         {
            this._host.saveFile.data.charHeight = new Array();
         }
         this._host.saveFile.data.charHeight[char] = this._host.charHeight[char];
         if (this._host.saveFile.data.charEyes == null)
         {
            this._host.saveFile.data.charEyes = new Array();
         }
         this._host.saveFile.data.charEyes[char] = this._host.charEyes[char];
         if (this._host.saveFile.data.charBrows == null)
         {
            this._host.saveFile.data.charBrows = new Array();
         }
         this._host.saveFile.data.charBrows[char] = this._host.charBrows[char];
         if (this._host.saveFile.data.charBeard == null)
         {
            this._host.saveFile.data.charBeard = new Array();
         }
         this._host.saveFile.data.charBeard[char] = this._host.charBeard[char];
         if (this._host.saveFile.data.charShave == null)
         {
            this._host.saveFile.data.charShave = new Array();
         }
         this._host.saveFile.data.charShave[char] = this._host.charShave[char];
         if (this._host.saveFile.data.charHairStyle == null)
         {
            this._host.saveFile.data.charHairStyle = new Array();
         }
         this._host.saveFile.data.charHairStyle[char] = this._host.charHairStyle[char];
         if (this._host.saveFile.data.charHairLength == null)
         {
            this._host.saveFile.data.charHairLength = new Array();
         }
         this._host.saveFile.data.charHairLength[char] = this._host.charHairLength[char];
         if (this._host.saveFile.data.charLimb == null)
         {
            this._host.saveFile.data.charLimb = new Array();
         }
         if (this._host.saveFile.data.charLimb[char] == null)
         {
            this._host.saveFile.data.charLimb[char] = new Array();
         }
         if (this._host.saveFile.data.charR == null)
         {
            this._host.saveFile.data.charR = new Array();
         }
         if (this._host.saveFile.data.charR[char] == null)
         {
            this._host.saveFile.data.charR[char] = new Array();
         }
         if (this._host.saveFile.data.charG == null)
         {
            this._host.saveFile.data.charG = new Array();
         }
         if (this._host.saveFile.data.charG[char] == null)
         {
            this._host.saveFile.data.charG[char] = new Array();
         }
         if (this._host.saveFile.data.charB == null)
         {
            this._host.saveFile.data.charB = new Array();
         }
         if (this._host.saveFile.data.charB[char] == null)
         {
            this._host.saveFile.data.charB[char] = new Array();
         }
         if (this._host.saveFile.data.charFlesh == null)
         {
            this._host.saveFile.data.charFlesh = new Array();
         }
         if (this._host.saveFile.data.charFlesh[char] == null)
         {
            this._host.saveFile.data.charFlesh[char] = new Array();
         }
         if (this._host.saveFile.data.charPads == null)
         {
            this._host.saveFile.data.charPads = new Array();
         }
         if (this._host.saveFile.data.charPads[char] == null)
         {
            this._host.saveFile.data.charPads[char] = new Array();
         }
         if (this._host.saveFile.data.charBaggy == null)
         {
            this._host.saveFile.data.charBaggy = new Array();
         }
         if (this._host.saveFile.data.charBaggy[char] == null)
         {
            this._host.saveFile.data.charBaggy[char] = new Array();
         }
         this._host.coz = 1;
         while (this._host.coz <= 3)
         {
            if (this._host.saveFile.data.charLimb[char][this._host.coz] == null)
            {
               this._host.saveFile.data.charLimb[char][this._host.coz] = new Array();
            }
            if (this._host.saveFile.data.charR[char][this._host.coz] == null)
            {
               this._host.saveFile.data.charR[char][this._host.coz] = new Array();
            }
            if (this._host.saveFile.data.charG[char][this._host.coz] == null)
            {
               this._host.saveFile.data.charG[char][this._host.coz] = new Array();
            }
            if (this._host.saveFile.data.charB[char][this._host.coz] == null)
            {
               this._host.saveFile.data.charB[char][this._host.coz] = new Array();
            }
            if (this._host.saveFile.data.charFlesh[char][this._host.coz] == null)
            {
               this._host.saveFile.data.charFlesh[char][this._host.coz] = new Array();
            }
            if (this._host.saveFile.data.charPads[char][this._host.coz] == null)
            {
               this._host.saveFile.data.charPads[char][this._host.coz] = new Array();
            }
            if (this._host.saveFile.data.charBaggy[char][this._host.coz] == null)
            {
               this._host.saveFile.data.charBaggy[char][this._host.coz] = new Array();
            }
            this._host.limb = 1;
            while (this._host.limb <= this._host.no_limbs)
            {
               if (this._host.limb != 6 && this._host.limb != 7 && this._host.limb != 15 && this._host.limb != 16 && this._host.limb != 17 && this._host.limb != 19)
               {
                  this._host.saveFile.data.charLimb[char][this._host.coz][this._host.limb] = this._host.charLimb[char][this._host.coz][this._host.limb];
                  this._host.saveFile.data.charR[char][this._host.coz][this._host.limb] = this._host.charR[char][this._host.coz][this._host.limb];
                  this._host.saveFile.data.charG[char][this._host.coz][this._host.limb] = this._host.charG[char][this._host.coz][this._host.limb];
                  this._host.saveFile.data.charB[char][this._host.coz][this._host.limb] = this._host.charB[char][this._host.coz][this._host.limb];
                  if (this._host.limb == 2 || this._host.limb >= 4 && this._host.limb <= 5 || this._host.limb >= 8 && this._host.limb <= 14 || this._host.limb == 20)
                  {
                     this._host.saveFile.data.charFlesh[char][this._host.coz][this._host.limb] = this._host.charFlesh[char][this._host.coz][this._host.limb];
                  }
                  if (this._host.limb == 4 || this._host.limb == 8 || this._host.limb == 11)
                  {
                     this._host.saveFile.data.charPads[char][this._host.coz][this._host.limb] = this._host.charPads[char][this._host.coz][this._host.limb];
                  }
                  if (this._host.limb == 2 || this._host.limb == 4 || this._host.limb == 5 || this._host.limb == 9 || this._host.limb == 12)
                  {
                     this._host.saveFile.data.charBaggy[char][this._host.coz][this._host.limb] = this._host.charBaggy[char][this._host.coz][this._host.limb];
                  }
               }
               ++this._host.limb;
            }
            ++this._host.coz;
         }
         if (this._host.saveFile.data.charStance == null)
         {
            this._host.saveFile.data.charStance = new Array();
         }
         this._host.saveFile.data.charStance[char] = this._host.charStance[char];
         if (this._host.saveFile.data.charWalk == null)
         {
            this._host.saveFile.data.charWalk = new Array();
         }
         this._host.saveFile.data.charWalk[char] = this._host.charWalk[char];
         if (this._host.saveFile.data.charTaunt == null)
         {
            this._host.saveFile.data.charTaunt = new Array();
         }
         if (this._host.saveFile.data.charTaunt[char] == null)
         {
            this._host.saveFile.data.charTaunt[char] = new Array();
         }
         this._host.count = 1;
         while (this._host.count <= 4)
         {
            this._host.saveFile.data.charTaunt[char][this._host.count] = this._host.charTaunt[char][this._host.count];
            ++this._host.count;
         }
         if (this._host.saveFile.data.charAttack == null)
         {
            this._host.saveFile.data.charAttack = new Array();
         }
         if (this._host.saveFile.data.charAttack[char] == null)
         {
            this._host.saveFile.data.charAttack[char] = new Array();
         }
         if (this._host.saveFile.data.charCrush == null)
         {
            this._host.saveFile.data.charCrush = new Array();
         }
         if (this._host.saveFile.data.charCrush[char] == null)
         {
            this._host.saveFile.data.charCrush[char] = new Array();
         }
         this._host.count = 1;
         while (this._host.count <= 8)
         {
            this._host.saveFile.data.charAttack[char][this._host.count] = this._host.charAttack[char][this._host.count];
            ++this._host.count;
         }
         this._host.count = 1;
         while (this._host.count <= 8)
         {
            this._host.saveFile.data.charCrush[char][this._host.count] = this._host.charCrush[char][this._host.count];
            ++this._host.count;
         }
         if (this._host.saveFile.data.charMove == null)
         {
            this._host.saveFile.data.charMove = new Array();
         }
         if (this._host.saveFile.data.charMove[char] == null)
         {
            this._host.saveFile.data.charMove[char] = new Array();
         }
         this._host.count = 1;
         while (this._host.count <= 20)
         {
            this._host.saveFile.data.charMove[char][this._host.count] = this._host.charMove[char][this._host.count];
            ++this._host.count;
         }
         if (this._host.saveFile.data.charBackMove == null)
         {
            this._host.saveFile.data.charBackMove = new Array();
         }
         if (this._host.saveFile.data.charBackMove[char] == null)
         {
            this._host.saveFile.data.charBackMove[char] = new Array();
         }
         this._host.count = 1;
         while (this._host.count <= 7)
         {
            this._host.saveFile.data.charBackMove[char][this._host.count] = this._host.charBackMove[char][this._host.count];
            ++this._host.count;
         }
         if (this._host.saveFile.data.charGroundMove == null)
         {
            this._host.saveFile.data.charGroundMove = new Array();
         }
         if (this._host.saveFile.data.charGroundMove[char] == null)
         {
            this._host.saveFile.data.charGroundMove[char] = new Array();
         }
         if (this._host.saveFile.data.charGroundMove[char][1] == null)
         {
            this._host.saveFile.data.charGroundMove[char][1] = new Array();
         }
         if (this._host.saveFile.data.charGroundMove[char][2] == null)
         {
            this._host.saveFile.data.charGroundMove[char][2] = new Array();
         }
         this._host.count = 1;
         while (this._host.count <= 3)
         {
            this._host.saveFile.data.charGroundMove[char][1][this._host.count] = this._host.charGroundMove[char][1][this._host.count];
            this._host.saveFile.data.charGroundMove[char][2][this._host.count] = this._host.charGroundMove[char][2][this._host.count];
            ++this._host.count;
         }
         if (this._host.saveFile.data.charWorth == null)
         {
            this._host.saveFile.data.charWorth = new Array();
         }
         this._host.saveFile.data.charWorth[char] = this._host.charWorth[char];
         if (this._host.saveFile.data.charContract == null)
         {
            this._host.saveFile.data.charContract = new Array();
         }
         this._host.saveFile.data.charContract[char] = this._host.charContract[char];
         if (this._host.saveFile.data.charSalary == null)
         {
            this._host.saveFile.data.charSalary = new Array();
         }
         this._host.saveFile.data.charSalary[char] = this._host.charSalary[char];
         if (this._host.saveFile.data.charClause == null)
         {
            this._host.saveFile.data.charClause = new Array();
         }
         if (this._host.saveFile.data.charClause[char] == null)
         {
            this._host.saveFile.data.charClause[char] = new Array();
         }
         this._host.count = 1;
         while (this._host.count <= 3)
         {
            this._host.saveFile.data.charClause[char][this._host.count] = this._host.charClause[char][this._host.count];
            ++this._host.count;
         }
         if (this._host.saveFile.data.charVacant == null)
         {
            this._host.saveFile.data.charVacant = new Array();
         }
         this._host.saveFile.data.charVacant[char] = this._host.charVacant[char];
         if (this._host.saveFile.data.charInjured == null)
         {
            this._host.saveFile.data.charInjured = new Array();
         }
         this._host.saveFile.data.charInjured[char] = this._host.charInjured[char];
         if (this._host.saveFile.data.charInjuryTime == null)
         {
            this._host.saveFile.data.charInjuryTime = new Array();
         }
         this._host.saveFile.data.charInjuryTime[char] = this._host.charInjuryTime[char];
         if (this._host.saveFile.data.charHealth == null)
         {
            this._host.saveFile.data.charHealth = new Array();
         }
         this._host.saveFile.data.charHealth[char] = this._host.charHealth[char];
         if (this._host.saveFile.data.charTraining == null)
         {
            this._host.saveFile.data.charTraining = new Array();
         }
         this._host.saveFile.data.charTraining[char] = this._host.charTraining[char];
         if (this._host.saveFile.data.charOldFed == null)
         {
            this._host.saveFile.data.charOldFed = new Array();
         }
         this._host.saveFile.data.charOldFed[char] = this._host.charOldFed[char];
         if (this._host.saveFile.data.charArrived == null)
         {
            this._host.saveFile.data.charArrived = new Array();
         }
         this._host.saveFile.data.charArrived[char] = this._host.charArrived[char];
         if (this._host.saveFile.data.charWorked == null)
         {
            this._host.saveFile.data.charWorked = new Array();
         }
         this._host.saveFile.data.charWorked[char] = this._host.charWorked[char];
         if (this._host.saveFile.data.gamNegotiated == null)
         {
            this._host.saveFile.data.gamNegotiated = new Array();
         }
         this._host.saveFile.data.gamNegotiated[char] = this._host.gamNegotiated[char];
         if (this._host.saveFile.data.charEditBlock == null)
         {
            this._host.saveFile.data.charEditBlock = new Array();
         }
         this._host.saveFile.data.charEditBlock[char] = this._host.charEditBlock[char];
      }

      public function SaveDefaultRosters():void
      {
         if (this._host.optLoad != 1)
         {
            trace("Saving default rosters");
            this._host.file = File.applicationDirectory.resolvePath("Rosters.txt");
            this._host.fileString = "";
            for (this._host.cyc = 1; this._host.cyc <= this._host.no_feds; ++this._host.cyc)
            {
               this._host.fileString += this._host.fedName[this._host.cyc] + "|";
               this._host.fileString += this._host.fedShortName[this._host.cyc] + "|";
               this._host.fileString += this._host.fedPop[this._host.cyc] + "|";
               this._host.fileString += this._host.fedRep[this._host.cyc] + "|";
               this._host.fileString += this._host.fedBank[this._host.cyc] + "|";
               this._host.fileString += this._host.fedSize[this._host.cyc] + "|";
               for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.cyc]; this._host.fileString += this._host.fedRoster[this._host.cyc][this._host.count] + "|", ++this._host.count)
               {
               }
               this._host.fileString += this._host.fedBooker[this._host.cyc] + "|";
               for (this._host.count = 1; this._host.count <= 5; this._host.fileString += this._host.fedChamp[this._host.cyc][this._host.count] + "|", ++this._host.count)
               {
               }
               for (this._host.count = 1; this._host.count <= 2; this._host.fileString += this._host.fedBeltName[this._host.cyc][this._host.count] + "|", ++this._host.count)
               {
               }
            }
            this._host.file.save(this._host.fileString);
         }
      }

      public function LoadDefaultRosters():void
      {
         trace("Loading rosters.");
         if (this._host.optLoad == 1)
         {
            this._host.fileDir = new URLRequest("Rosters.txt");
            this._host.file.load(this._host.fileDir);
            this._host.file.addEventListener(Event.COMPLETE, this.LoadedDefaultRosters);
         }
         else
         {
            this._host.file = File.applicationDirectory.resolvePath("Rosters.txt");
            this._host.file.addEventListener(Event.COMPLETE, this.LoadedDefaultRosters);
            this._host.file.load();
         }
      }

      public function LoadedDefaultRosters(event:Event):void
      {
         this._host.fileString = this._host.file.data;
         this._host.fileContents = this._host.fileString.split("|");
         this._host.fileCount = 0;
         for (this._host.cyc = 1; this._host.cyc <= this._host.no_feds; ++this._host.cyc)
         {
            this._host.fedName[this._host.cyc] = this._host.fileContents[this._host.fileCount];
            this._host.fileCount += 1;
            this._host.fedShortName[this._host.cyc] = this._host.fileContents[this._host.fileCount];
            this._host.fileCount += 1;
            this._host.fedPop[this._host.cyc] = this._host.fileContents[this._host.fileCount];
            this._host.fileCount += 1;
            this._host.fedRep[this._host.cyc] = this._host.fileContents[this._host.fileCount];
            this._host.fileCount += 1;
            this._host.fedOldPop[this._host.cyc] = this._host.fedPop[this._host.cyc];
            this._host.fedOldRep[this._host.cyc] = this._host.fedRep[this._host.cyc];
            this._host.fedBank[this._host.cyc] = this._host.fileContents[this._host.fileCount];
            this._host.fileCount += 1;
            this._host.fedSize[this._host.cyc] = this._host.fileContents[this._host.fileCount];
            this._host.fileCount += 1;
            for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.cyc]; ++this._host.count)
            {
               this._host.fedRoster[this._host.cyc][this._host.count] = this._host.fileContents[this._host.fileCount];
               this._host.fileCount += 1;
               this._host.charFed[this._host.fedRoster[this._host.cyc][this._host.count]] = this._host.cyc;
            }
            this._host.fedBooker[this._host.cyc] = this._host.fileContents[this._host.fileCount];
            this._host.fileCount += 1;
            this._host.fedOwner[this._host.cyc] = this._host.fedBooker[this._host.cyc];
            for (this._host.count = 1; this._host.count <= 5; ++this._host.count)
            {
               this._host.fedChamp[this._host.cyc][this._host.count] = this._host.fileContents[this._host.fileCount];
               this._host.fileCount += 1;
               if (this._host.cyc == 7 || this._host.cyc == 8)
               {
                  this._host.fedChamp[this._host.cyc][this._host.count] = 0;
               }
               if (this._host.cyc == 10 && this._host.count >= 3 && this._host.count <= 4)
               {
                  this._host.fedChamp[this._host.cyc][this._host.count] = 0;
               }
            }
            this._host.count = 1;
            while (this._host.count <= 2)
            {
               this._host.fedBeltName[this._host.cyc][this._host.count] = this._host.fileContents[this._host.fileCount];
               this._host.fileCount += 1;
               ++this._host.count;
            }
         }
         this._host.file.removeEventListener(Event.COMPLETE, this.LoadedDefaultRosters);
         trace("Loaded rosters.");
         this._host.loadedDefaultRosters = 1;
         for (this._host.char = 1; this._host.char <= this._host.no_chars; ++this._host.char)
         {
            if (this._host.charFed[this._host.char] < 0)
            {
               trace("Assigning lost character " + this._host.char + " to new roster.");
               if (this._host.Rnd(0, 2) == 0)
               {
                  this._host.charFed[this._host.char] = this._host.Rnd(7, 8);
               }
               else
               {
                  this._host.charFed[this._host.char] = this._host.Rnd(1, this._host.no_feds);
               }
               this._host.fedSize[this._host.charFed[this._host.char]] = int(this._host.fedSize[this._host.charFed[this._host.char]]) + 1;
               this._host.fedRoster[this._host.charFed[this._host.char]][this._host.fedSize[this._host.charFed[this._host.char]]] = this._host.char;
            }
            this._host.charOldFed[this._host.char] = this._host.charFed[this._host.char];
            this._host.charArrived[this._host.char] = 1;
            this._host.GenerateContract(this._host.char);
            if (this._host.charContract[this._host.char] > 0)
            {
               this._host.charContract[this._host.char] = this._host.Rnd(0, 48);
            }
            this._host.charWorth[this._host.char] = this._host.CalculateWorth(this._host.char);
            if (this._host.charRelationship[this._host.char][1] > 0 && this._host.charFed[this._host.char] != this._host.charFed[this._host.charRelationship[this._host.char][1]])
            {
               this._host.charRelationship[this._host.char][1] = 0;
            }
            if (this._host.charRelationship[this._host.char][2] > 0 && this._host.charFed[this._host.char] != this._host.charFed[this._host.charRelationship[this._host.char][2]])
            {
               this._host.charRelationship[this._host.char][2] = 0;
            }
         }
         this._host.GenerateCharacter(0);
         this._host.charFed[0] = 0;
         this._host.GenerateCharacter(this._host.no_chars + 1);
         this._host.charFed[this._host.no_chars + 1] = 0;
         if (this._host.optRestore > 0 && this._host.loadedDeviceChars == 0)
         {
            this.LoadDeviceChars();
         }
      }

      public function LoadDeviceRosters():void
      {
         var saveFile:SharedObject = null;
         trace("Loading rosters from device (" + this._host.screenAgenda + ")");
         if (this._host.screenAgenda == -3)
         {
            this._host.namer = "BackupRosters";
         }
         else if (this._host.optDevice <= 1)
         {
            this._host.namer = "Rosters";
         }
         else
         {
            this._host.namer = "NewRosters";
         }
         saveFile = SharedObject.getLocal(this._host.namer);
         if (saveFile.data.fedLeader != null)
         {
            for (this._host.char = 1; this._host.char <= this._host.no_chars; this._host.charFed[this._host.char] = -1, ++this._host.char)
            {
            }
         }
         if (saveFile.data.fedLeader != null)
         {
            this._host.fedLeader = saveFile.data.fedLeader;
         }
         if (saveFile.data.fedLoser != null)
         {
            this._host.fedLoser = saveFile.data.fedLoser;
         }
         for (this._host.cyc = 0; this._host.cyc <= this._host.no_feds; ++this._host.cyc)
         {
            if (saveFile.data.fedName == null)
            {
               saveFile.data.fedName = new Array();
            }
            if (saveFile.data.fedName[this._host.cyc] != null)
            {
               this._host.fedName[this._host.cyc] = saveFile.data.fedName[this._host.cyc];
            }
            if (saveFile.data.fedShortName == null)
            {
               saveFile.data.fedShortName = new Array();
            }
            if (saveFile.data.fedShortName[this._host.cyc] != null)
            {
               this._host.fedShortName[this._host.cyc] = saveFile.data.fedShortName[this._host.cyc];
            }
            if (saveFile.data.fedPop == null)
            {
               saveFile.data.fedPop = new Array();
            }
            if (saveFile.data.fedPop[this._host.cyc] != null)
            {
               this._host.fedPop[this._host.cyc] = saveFile.data.fedPop[this._host.cyc];
            }
            if (saveFile.data.fedOldPop == null)
            {
               saveFile.data.fedOldPop = new Array();
            }
            if (saveFile.data.fedOldPop[this._host.cyc] != null)
            {
               this._host.fedOldPop[this._host.cyc] = saveFile.data.fedOldPop[this._host.cyc];
            }
            if (saveFile.data.fedRep == null)
            {
               saveFile.data.fedRep = new Array();
            }
            if (saveFile.data.fedRep[this._host.cyc] != null)
            {
               this._host.fedRep[this._host.cyc] = saveFile.data.fedRep[this._host.cyc];
            }
            if (saveFile.data.fedOldRep == null)
            {
               saveFile.data.fedOldRep = new Array();
            }
            if (saveFile.data.fedOldRep[this._host.cyc] != null)
            {
               this._host.fedOldRep[this._host.cyc] = saveFile.data.fedOldRep[this._host.cyc];
            }
            if (saveFile.data.fedBank == null)
            {
               saveFile.data.fedBank = new Array();
            }
            if (saveFile.data.fedBank[this._host.cyc] != null)
            {
               this._host.fedBank[this._host.cyc] = saveFile.data.fedBank[this._host.cyc];
            }
            if (saveFile.data.fedPolicy == null)
            {
               saveFile.data.fedPolicy = new Array();
            }
            if (saveFile.data.fedPolicy[this._host.cyc] != null)
            {
               this._host.fedPolicy[this._host.cyc] = saveFile.data.fedPolicy[this._host.cyc];
            }
            if (saveFile.data.fedBannedMove == null)
            {
               saveFile.data.fedBannedMove = new Array();
            }
            if (saveFile.data.fedBannedMove[this._host.cyc] != null)
            {
               this._host.fedBannedMove[this._host.cyc] = saveFile.data.fedBannedMove[this._host.cyc];
            }
            if (saveFile.data.fedSize == null)
            {
               saveFile.data.fedSize = new Array();
            }
            if (saveFile.data.fedSize[this._host.cyc] != null)
            {
               this._host.fedSize[this._host.cyc] = saveFile.data.fedSize[this._host.cyc];
            }
            if (saveFile.data.fedRoster == null)
            {
               saveFile.data.fedRoster = new Array();
            }
            if (saveFile.data.fedRoster[this._host.cyc] == null)
            {
               saveFile.data.fedRoster[this._host.cyc] = new Array();
            }
            for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.cyc]; ++this._host.count)
            {
               if (saveFile.data.fedRoster[this._host.cyc][this._host.count] != null)
               {
                  this._host.fedRoster[this._host.cyc][this._host.count] = saveFile.data.fedRoster[this._host.cyc][this._host.count];
                  this._host.charFed[this._host.fedRoster[this._host.cyc][this._host.count]] = this._host.cyc;
               }
            }
            if (saveFile.data.fedBooker == null)
            {
               saveFile.data.fedBooker = new Array();
            }
            if (saveFile.data.fedBooker[this._host.cyc] != null)
            {
               this._host.fedBooker[this._host.cyc] = saveFile.data.fedBooker[this._host.cyc];
            }
            if (saveFile.data.fedOwner == null)
            {
               saveFile.data.fedOwner = new Array();
            }
            if (saveFile.data.fedOwner[this._host.cyc] != null)
            {
               this._host.fedOwner[this._host.cyc] = saveFile.data.fedOwner[this._host.cyc];
            }
            if (saveFile.data.fedChamp == null)
            {
               saveFile.data.fedChamp = new Array();
            }
            if (saveFile.data.fedChamp[this._host.cyc] == null)
            {
               saveFile.data.fedChamp[this._host.cyc] = new Array();
            }
            for (this._host.count = 1; this._host.count <= 4; ++this._host.count)
            {
               if (saveFile.data.fedChamp[this._host.cyc][this._host.count] != null)
               {
                  this._host.fedChamp[this._host.cyc][this._host.count] = saveFile.data.fedChamp[this._host.cyc][this._host.count];
               }
            }
            if (saveFile.data.fedBeltName == null)
            {
               saveFile.data.fedBeltName = new Array();
            }
            if (saveFile.data.fedBeltName[this._host.cyc] == null)
            {
               saveFile.data.fedBeltName[this._host.cyc] = new Array();
            }
            for (this._host.count = 1; this._host.count <= 2; ++this._host.count)
            {
               if (saveFile.data.fedBeltName[this._host.cyc][this._host.count] != null)
               {
                  this._host.fedBeltName[this._host.cyc][this._host.count] = saveFile.data.fedBeltName[this._host.cyc][this._host.count];
               }
            }
         }
         this._host.loadedDeviceRosters = 1;
         for (this._host.char = 1; this._host.char <= this._host.no_chars; ++this._host.char)
         {
            if (this._host.charFed[this._host.char] < 0)
            {
               if (this._host.Rnd(0, 2) == 0)
               {
                  this._host.charFed[this._host.char] = this._host.Rnd(7, 8);
               }
               else
               {
                  this._host.charFed[this._host.char] = this._host.Rnd(1, 9);
               }
               this._host.fedSize[this._host.charFed[this._host.char]] = int(this._host.fedSize[this._host.charFed[this._host.char]]) + 1;
               this._host.fedRoster[this._host.charFed[this._host.char]][this._host.fedSize[this._host.charFed[this._host.char]]] = this._host.char;
               this._host.GenerateContract(this._host.char);
            }
            if (this._host.gamBooker == 0 || this._host.charFed[this._host.char] != this._host.charFed[this._host.gamBooker])
            {
               this._host.charArrived[this._host.char] = 1;
            }
         }
      }

      public function SaveDeviceRosters():void
      {
         var saveFile:SharedObject = null;
         if (this._host.optRestore == 1)
         {
            trace("Saving rosters to device (" + this._host.screenAgenda + ")");
            if (this._host.screenAgenda == -4)
            {
               this._host.namer = "BackupRosters";
            }
            else if (this._host.optDevice <= 1)
            {
               this._host.namer = "Rosters";
            }
            else
            {
               this._host.namer = "NewRosters";
            }
            saveFile = SharedObject.getLocal(this._host.namer);
            saveFile.data.fedLeader = this._host.fedLeader;
            saveFile.data.fedLoser = this._host.fedLoser;
            for (this._host.cyc = 0; this._host.cyc <= this._host.no_feds; ++this._host.cyc)
            {
               if (saveFile.data.fedName == null)
               {
                  saveFile.data.fedName = new Array();
               }
               saveFile.data.fedName[this._host.cyc] = this._host.fedName[this._host.cyc];
               if (saveFile.data.fedShortName == null)
               {
                  saveFile.data.fedShortName = new Array();
               }
               saveFile.data.fedShortName[this._host.cyc] = this._host.fedShortName[this._host.cyc];
               if (saveFile.data.fedPop == null)
               {
                  saveFile.data.fedPop = new Array();
               }
               saveFile.data.fedPop[this._host.cyc] = this._host.fedPop[this._host.cyc];
               if (saveFile.data.fedOldPop == null)
               {
                  saveFile.data.fedOldPop = new Array();
               }
               saveFile.data.fedOldPop[this._host.cyc] = this._host.fedOldPop[this._host.cyc];
               if (saveFile.data.fedRep == null)
               {
                  saveFile.data.fedRep = new Array();
               }
               saveFile.data.fedRep[this._host.cyc] = this._host.fedRep[this._host.cyc];
               if (saveFile.data.fedOldRep == null)
               {
                  saveFile.data.fedOldRep = new Array();
               }
               saveFile.data.fedOldRep[this._host.cyc] = this._host.fedOldRep[this._host.cyc];
               if (saveFile.data.fedBank == null)
               {
                  saveFile.data.fedBank = new Array();
               }
               saveFile.data.fedBank[this._host.cyc] = this._host.fedBank[this._host.cyc];
               if (saveFile.data.fedPolicy == null)
               {
                  saveFile.data.fedPolicy = new Array();
               }
               saveFile.data.fedPolicy[this._host.cyc] = this._host.fedPolicy[this._host.cyc];
               if (saveFile.data.fedBannedMove == null)
               {
                  saveFile.data.fedBannedMove = new Array();
               }
               saveFile.data.fedBannedMove[this._host.cyc] = this._host.fedBannedMove[this._host.cyc];
               if (saveFile.data.fedSize == null)
               {
                  saveFile.data.fedSize = new Array();
               }
               saveFile.data.fedSize[this._host.cyc] = this._host.fedSize[this._host.cyc];
               if (saveFile.data.fedRoster == null)
               {
                  saveFile.data.fedRoster = new Array();
               }
               if (saveFile.data.fedRoster[this._host.cyc] == null)
               {
                  saveFile.data.fedRoster[this._host.cyc] = new Array();
               }
               for (this._host.count = 1; this._host.count <= this._host.fedSize[this._host.cyc]; saveFile.data.fedRoster[this._host.cyc][this._host.count] = this._host.fedRoster[this._host.cyc][this._host.count], ++this._host.count)
               {
               }
               if (saveFile.data.fedBooker == null)
               {
                  saveFile.data.fedBooker = new Array();
               }
               saveFile.data.fedBooker[this._host.cyc] = this._host.fedBooker[this._host.cyc];
               if (saveFile.data.fedOwner == null)
               {
                  saveFile.data.fedOwner = new Array();
               }
               saveFile.data.fedOwner[this._host.cyc] = this._host.fedOwner[this._host.cyc];
               if (saveFile.data.fedChamp == null)
               {
                  saveFile.data.fedChamp = new Array();
               }
               if (saveFile.data.fedChamp[this._host.cyc] == null)
               {
                  saveFile.data.fedChamp[this._host.cyc] = new Array();
               }
               for (this._host.count = 1; this._host.count <= 4; saveFile.data.fedChamp[this._host.cyc][this._host.count] = this._host.fedChamp[this._host.cyc][this._host.count], ++this._host.count)
               {
               }
               if (saveFile.data.fedBeltName == null)
               {
                  saveFile.data.fedBeltName = new Array();
               }
               if (saveFile.data.fedBeltName[this._host.cyc] == null)
               {
                  saveFile.data.fedBeltName[this._host.cyc] = new Array();
               }
               for (this._host.count = 1; this._host.count <= 2; saveFile.data.fedBeltName[this._host.cyc][this._host.count] = this._host.fedBeltName[this._host.cyc][this._host.count], ++this._host.count)
               {
               }
            }
            saveFile.flush();
         }
      }
   }
}
